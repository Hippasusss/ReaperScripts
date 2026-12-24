import os
import sys

import driveAuth
import gDrive
import gMail


def readArgs(argv):
    if len(argv) >= 2 and argv[0] == "--args-file":
        with open(argv[1], "r", encoding="utf-8") as argsFile:
            lines = argsFile.read().splitlines()
        if not lines or not lines[0].strip():
            raise ValueError("The export path in the arguments file is empty.")
        path = lines[0]
        name = lines[1].strip() if len(lines) > 1 else ""
    elif len(argv) >= 1:
        path = argv[0]
        name = argv[1].strip() if len(argv) >= 2 else ""
    else:
        raise SystemExit("Usage: driver.py <export folder> <client name>")

    if not name:
        raise ValueError("A client name is required.")
    return path, name


def main():
    path, name = readArgs(sys.argv[1:])
    path = os.path.abspath(path)
    if not os.path.isdir(path):
        raise FileNotFoundError("Export folder does not exist: {}".format(path))

    print("Authorising Google Drive and Gmail...")
    credentials = driveAuth.authorise()
    drive = gDrive.buildService(credentials)
    mail = gMail.buildService(credentials)

    folderId = gDrive.getFileIDFromPath(path, drive)
    metadata = gDrive.getFileMetadata(folderId, drive)
    if metadata.get("mimeType") != gDrive.FOLDER_MIME_TYPE:
        raise Exception("The Google Drive item found is not a folder: {}".format(metadata.get("name")))
    print("Folder: {}".format(metadata.get("name", folderId)))

    gDrive.enableSharing(folderId, drive)
    link = gDrive.getShareableLink(folderId, drive, metadata=metadata)

    gMail.createDraftEmail(mail, name, link)
    print("Done. Draft email created.")


if __name__ == "__main__":
    main()
