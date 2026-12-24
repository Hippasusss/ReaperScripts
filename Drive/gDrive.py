import os

from googleapiclient.discovery import build

FOLDER_MIME_TYPE = "application/vnd.google-apps.folder"
DRIVE_ROOT_MARKERS = ("my drive", "google drive")


def buildService(credentials):
    return build("drive", "v3", credentials=credentials, cache_discovery=False)


def _driveRelativeParts(filePath, localRoot=None):
    path = os.path.abspath(os.path.expanduser(filePath))
    root = localRoot or os.environ.get("GDRIVE_LOCAL_ROOT")

    if root:
        rootPath = os.path.abspath(os.path.expanduser(root))
        try:
            relative = os.path.relpath(path, rootPath)
        except ValueError:
            relative = None
        if relative is None or relative in (os.curdir, os.pardir) or relative.startswith(os.pardir + os.sep):
            raise Exception("Export path '{}' is not inside GDRIVE_LOCAL_ROOT '{}'.".format(path, rootPath))
        parts = [part for part in relative.split(os.sep) if part]
        if not parts:
            raise Exception("Refusing to share the configured GDRIVE_LOCAL_ROOT itself: {}".format(rootPath))
        return parts

    parts = [part for part in path.split(os.sep) if part]
    lowered = [part.lower() for part in parts]
    for marker in DRIVE_ROOT_MARKERS:
        for index in range(len(parts) - 1, -1, -1):
            if lowered[index] == marker:
                relativeParts = parts[index + 1:]
                if relativeParts:
                    return relativeParts

    raise Exception(
        "Could not work out where '{}' lives inside Google Drive.\n"
        "Set the GDRIVE_LOCAL_ROOT environment variable to the local folder that is "
        "synced with Google Drive (for example the 'My Drive' folder).".format(path)
    )


def _listFoldersInParent(service, parentId):
    folders = []
    pageToken = None
    query = "'{}' in parents and trashed = false and mimeType = '{}'".format(parentId, FOLDER_MIME_TYPE)
    while True:
        params = {
            "q": query,
            "fields": "nextPageToken, files(id, name, mimeType)",
            "pageSize": 1000,
            "supportsAllDrives": True,
            "includeItemsFromAllDrives": True,
        }
        if pageToken:
            params["pageToken"] = pageToken
        response = service.files().list(**params).execute()
        folders.extend(response.get("files", []))
        pageToken = response.get("nextPageToken")
        if not pageToken:
            break
    return folders


def getFileIDFromPath(filePath, service, localRoot=None):
    print("Fetching Drive folder for: {}".format(filePath))
    parts = _driveRelativeParts(filePath, localRoot=localRoot)
    parentId = "root"
    resolved = []
    for folderName in parts:
        matches = [
            folder for folder in _listFoldersInParent(service, parentId)
            if folder.get("name") == folderName
        ]
        if not matches:
            parent = "/".join(resolved) if resolved else "My Drive root"
            raise Exception("Google Drive folder '{}' was not found below '{}'.".format(folderName, parent))
        if len(matches) > 1:
            parent = "/".join(resolved) if resolved else "My Drive root"
            raise Exception(
                "Multiple Google Drive folders named '{}' were found in '{}'. "
                "Rename or remove the duplicates so the correct folder is unambiguous.".format(folderName, parent)
            )
        parentId = matches[0]["id"]
        resolved.append(folderName)

    if parentId == "root":
        raise Exception("Refusing to share the root of Google Drive.")
    print("Export folder ID: {} ({})".format(parentId, "/".join(resolved)))
    return parentId


def getFileMetadata(fileId, service):
    return service.files().get(
        fileId=fileId,
        fields="id, name, mimeType, webViewLink",
        supportsAllDrives=True,
    ).execute()


def enableSharing(fileId, service, readWrite=False):
    role = "writer" if readWrite else "reader"
    print("Enabling link sharing (anyone with the link, role: {})...".format(role))
    service.permissions().create(
        fileId=fileId,
        body={"type": "anyone", "role": role},
        supportsAllDrives=True,
        fields="id",
    ).execute()


def getShareableLink(fileId, service, metadata=None):
    if metadata is None:
        metadata = getFileMetadata(fileId, service)
    link = metadata.get("webViewLink") or "https://drive.google.com/drive/folders/{}".format(fileId)
    print("Shareable link: {}".format(link))
    return link
