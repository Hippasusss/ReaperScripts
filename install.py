#!/usr/bin/env python3
"""Map the scripts in this repository into REAPER's Scripts folder.

Every top-level .lua file and the Drive/ folder are linked into
<REAPER resource>/Scripts. Existing files with the same names are replaced
without creating backups.

Links are created as symlinks where the OS allows it. On Windows without
symlink permission, files fall back to hardlinks (then copies) and Drive/
falls back to a junction (then a copy).
"""

from __future__ import annotations

import argparse
import os
import shutil
import stat
import subprocess
import sys
from pathlib import Path

REPO_DIR = Path(__file__).resolve().parent


def default_reaper_dir() -> Path | None:
    if sys.platform == "darwin":
        return Path.home() / "Library" / "Application Support" / "REAPER"
    if os.name == "nt":
        appdata = os.environ.get("APPDATA")
        base = Path(appdata) if appdata else Path.home() / "AppData" / "Roaming"
        return base / "REAPER"
    xdg = os.environ.get("XDG_CONFIG_HOME")
    base = Path(xdg) if xdg else Path.home() / ".config"
    return base / "REAPER"


def is_junction(path: Path) -> bool:
    fn = getattr(os.path, "isjunction", None)
    if fn is not None and fn(path):
        return True
    try:
        st = os.lstat(path)
    except OSError:
        return False
    attrs = getattr(st, "st_file_attributes", 0)
    reparse = getattr(stat, "FILE_ATTRIBUTE_REPARSE_POINT", 0)
    return bool(attrs & reparse) and path.is_dir()


def is_mapped_file(src: Path, dest: Path) -> bool:
    if dest.is_symlink():
        try:
            return dest.resolve(strict=True) == src
        except OSError:
            return False
    if dest.is_file():
        try:
            return os.path.samefile(dest, src)
        except OSError:
            return False
    return False


def create_file_link(src: Path, dest: Path, mode: str) -> None:
    tmp = dest.with_name(f".{dest.name}.install-tmp-{os.getpid()}")
    if os.path.lexists(tmp):
        tmp.unlink()
    if mode == "symlink":
        os.symlink(src, tmp)
    elif mode == "hardlink":
        os.link(src, tmp)
    elif mode == "copy":
        shutil.copy2(src, tmp)
    else:
        raise ValueError(f"unknown link mode: {mode}")
    os.replace(tmp, dest)


def install_file(src: Path, dest: Path, dry_run: bool) -> str:
    if is_mapped_file(src, dest):
        return "already"
    if dest.is_dir() and not dest.is_symlink():
        raise RuntimeError(f"{dest} is a directory, expected a file")
    if dry_run:
        return "would replace"

    errors: list[str] = []
    for mode in ("symlink", "hardlink", "copy"):
        try:
            create_file_link(src, dest, mode)
            return mode
        except OSError as exc:
            errors.append(f"{mode}: {exc}")
    raise RuntimeError(f"could not install {dest} ({'; '.join(errors)})")


def remove_dir_link(path: Path) -> None:
    if path.is_symlink():
        try:
            path.unlink()
        except OSError:
            os.rmdir(path)
    elif is_junction(path):
        os.rmdir(path)
    else:
        raise RuntimeError(f"refusing to remove non-link directory: {path}")


def install_dir_link(src: Path, dest: Path, dry_run: bool) -> str:
    if dest.is_symlink() or is_junction(dest):
        try:
            if dest.resolve(strict=True) == src:
                return "already"
        except OSError:
            pass
        if dry_run:
            return "would replace"
        remove_dir_link(dest)
    elif dest.exists():
        raise RuntimeError(f"{dest} exists and is not a link; refusing to replace a real folder")

    if dry_run:
        return "would link"

    try:
        os.symlink(src, dest, target_is_directory=True)
        return "symlink"
    except OSError:
        pass

    if os.name == "nt":
        try:
            subprocess.run(
                ["cmd", "/c", "mklink", "/J", str(dest), str(src)],
                check=True,
                capture_output=True,
                text=True,
            )
            return "junction"
        except (OSError, subprocess.CalledProcessError):
            pass

    shutil.copytree(src, dest)
    return "copy"


def resolve_paths(reaper_dir_arg: Path | None, dry_run: bool) -> tuple[Path, Path]:
    reaper_dir = reaper_dir_arg or default_reaper_dir()
    if reaper_dir is None:
        sys.exit("Could not determine the REAPER resource folder; pass --reaper-dir.")
    reaper_dir = reaper_dir.expanduser().resolve()
    if not reaper_dir.is_dir():
        sys.exit(f"REAPER resource folder not found: {reaper_dir}\nPass --reaper-dir to set it.")
    scripts_dir = reaper_dir / "Scripts"
    if not scripts_dir.is_dir():
        if dry_run:
            print(f"Would create {scripts_dir}")
        else:
            scripts_dir.mkdir()
    return reaper_dir, scripts_dir


def main() -> int:
    parser = argparse.ArgumentParser(description="Map ReaperScripts into REAPER's Scripts folder.")
    parser.add_argument(
        "--reaper-dir",
        type=Path,
        help="REAPER resource folder (the folder containing Scripts/). "
        "Defaults to the standard location on macOS, Windows and Linux.",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Show what would be linked without changing anything.",
    )
    args = parser.parse_args()

    scripts = sorted(p for p in REPO_DIR.glob("*.lua") if p.is_file())
    if not scripts:
        sys.exit(f"No .lua scripts found in {REPO_DIR}")

    reaper_dir, scripts_dir = resolve_paths(args.reaper_dir, args.dry_run)
    print(f"Repository: {REPO_DIR}")
    print(f"REAPER:     {reaper_dir}")
    print(f"Scripts:    {scripts_dir}")

    counts: dict[str, int] = {}
    warnings: list[str] = []

    try:
        for src in scripts:
            dest = scripts_dir / src.name
            status = install_file(src, dest, args.dry_run)
            counts[status] = counts.get(status, 0) + 1
            print(f"  {src.name}: {status}")

        drive = REPO_DIR / "Drive"
        if drive.is_dir():
            status = install_dir_link(drive, scripts_dir / "Drive", args.dry_run)
            counts[status] = counts.get(status, 0) + 1
            print(f"  Drive/: {status}")
    except RuntimeError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1

    summary = ", ".join(f"{count} {status}" for status, count in sorted(counts.items()))
    print(f"Done: {summary}" if not args.dry_run else f"Dry run: {summary}")

    if counts.get("hardlink") or counts.get("copy") or counts.get("junction"):
        warnings.append(
            "Some items are hardlinks/copies/junctions because symlinks are unavailable. "
            "Re-run install.py after updating the repository."
        )
    if counts.get("copy"):
        warnings.append(
            "Copied items are snapshots, not live mappings; re-run install.py after editing the repo."
        )
    for warning in warnings:
        print(f"Note: {warning}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
