# REAPER Scripts

A collection of ReaScripts for REAPER.

## Installation

- Most scripts are standalone: load them with REAPER's Actions > Show action list > New action > Load ReaScript.
- Scripts that use a module (`Create ADR Count In...`, `Fade Closest Edge...`, `Trim Closest Edge...`) look for their module next to the script first, then in `<REAPER resource>/Scripts/`. Keep `ADRBeepsModule.lua` and `EditClipsModule.lua` alongside the scripts (or copy them to the `Scripts` folder).
- The fade/trim and ADR scripts require the [SWS extension](https://www.sws-extension.org/). They show a message if the required `BR_*` API is missing.

## Notes on individual scripts

- **Create ADR Count In at Edit Cursor / Marker Locations**: the dialog controls number of beeps, spacing, frequency and beep length. Marker locations are processed in timeline order, so gaps in marker numbering are handled. The script restores the edit cursor, time selection and track selection when it finishes.
- **Fade/Trim Closest Edge To Mouse Position**: works on the item under the mouse, or the nearest item on the track under the mouse when the mouse is over a gap. Position is only used when the mouse is over the arrange view.
- **Delete Items Without Ripple Even If Ripple Enabled**: directly deletes selected items through the API, which does not apply ripple editing.
- **Space Items...**: prompts for the gap in seconds and remembers the last value.
- **Duplicate Tracks and Select Duplicated Tracks**: selects the newly created duplicate tracks by comparing track GUIDs before/after duplication.
- **Copy Time Code To System Clipboard**: uses the playback position while playing, paused or recording; otherwise the edit cursor.

## Render/upload/email pipeline

`RenderUploadAndEmailClientFiles.lua` renders all project regions, asks for the client name, then runs `Drive/driver.py` to share the rendered folder on Google Drive and create a Gmail draft.

### 1. Python dependencies

Use Python 3 and install the dependencies:

```sh
python3 -m pip install -r Drive/requirements.txt
```

`REAPER_PYTHON` can be set if REAPER needs a specific Python executable (defaults to `python3` on macOS/Linux and `python` on Windows).

### 2. Google OAuth setup

1. In Google Cloud Console, create a **Desktop app** OAuth client and enable both the **Google Drive API** and **Gmail API**.
2. Download the client JSON as `Drive/client_secrets.json` (this file is gitignored).
3. On first run a browser window opens for consent. The token is saved to `Drive/token.json` (gitignored) and shared by Drive and Gmail.

The old `Drive/settings.yaml`, `token.pickle`, `credentials.json` and PyDrive setup are no longer used. **The OAuth client secret that was previously committed in `Drive/settings.yaml` must be revoked/rotated in Google Cloud Console and purged from git history if this repository has ever been shared.**

### 3. Mapping the local export folder to Google Drive

The export folder must be inside your locally synced Google Drive folder. The script auto-detects a `My Drive` or `Google Drive` folder in the path. If your layout is different, set `GDRIVE_LOCAL_ROOT` to the local folder that corresponds to the root of your Google Drive (for example `.../My Drive`). The script fails rather than guessing if a folder is missing or ambiguous, and it will only share the final folder inside Drive (never the Drive root).

### Render settings

The script temporarily sets render bounds/sample rate/tail/file name, renders, then restores the project's previous render settings. It renames regions with empty or `.wav` default names to their region index (undoable), and verifies that rendered targets exist before uploading.
