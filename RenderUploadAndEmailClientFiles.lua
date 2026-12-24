local PYTHON_DRIVER_ARGS_MARKER = "--args-file"

local function log(message)
    reaper.ShowConsoleMsg(tostring(message) .. "\n")
end

local function showError(message)
    reaper.ShowMessageBox(tostring(message), "Render Upload Email", 0)
end

local function scriptDirectory()
    local source = debug.getinfo(1, "S").source
    if source:sub(1, 1) == "@" then source = source:sub(2) end
    return source:match("^(.*)[/\\][^/\\]*$") or "."
end

local function findDriverPath()
    local dir = scriptDirectory()
    local candidates = {
        dir .. "/Drive/driver.py",
        dir .. "/driver.py",
        reaper.GetResourcePath() .. "/Scripts/Drive/driver.py",
    }
    for _, path in ipairs(candidates) do
        if reaper.file_exists(path) then return path end
    end
    return nil
end

local function isWindows()
    return package.config:sub(1, 1) == "\\"
end

local function shellQuote(value)
    if isWindows() then
        return '"' .. tostring(value):gsub('"', '\\"') .. '"'
    end
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

local function trim(value)
    if not value then return "" end
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function splitSemicolonList(value)
    local result = {}
    if not value then return result end
    for part in value:gmatch("[^;]+") do
        local trimmed = trim(part)
        if trimmed ~= "" then result[#result + 1] = trimmed end
    end
    return result
end

local function getExportPath()
    local _, projectPath = reaper.EnumProjects(-1)
    if not projectPath or projectPath == "" then
        return nil, "Save the project before rendering so the export folder can be determined."
    end
    local projectDir = projectPath:match("^(.*)[/\\][^/\\]*$")
    if not projectDir then
        return nil, "Could not determine the project folder from:\n" .. tostring(projectPath)
    end

    local _, exportDirectoryName = reaper.GetSetProjectInfo_String(0, "RENDER_FILE", "", false)
    exportDirectoryName = trim(exportDirectoryName)
    if exportDirectoryName == "" then
        return projectDir
    end

    local isAbsolute = exportDirectoryName:match("^[/\\]") ~= nil or exportDirectoryName:match("^[A-Za-z]:[/\\]") ~= nil
    if isAbsolute then
        return (exportDirectoryName:gsub("[/\\]+$", ""))
    end
    local separator = isWindows() and "\\" or "/"
    local relativeName = exportDirectoryName:gsub("^[/\\]+", ""):gsub("[/\\]+$", "")
    return (projectDir:gsub("[/\\]+$", "") .. separator .. relativeName)
end

local RENDER_SETTING_KEYS = {
    "RENDER_BOUNDSFLAG",
    "RENDER_SRATE",
    "RENDER_TAILFLAG",
    "RENDER_TAILMS",
    "RENDER_ADDTOPROJ",
    "RENDER_SETTINGS",
}

local function snapshotRenderSettings()
    local snapshot = { numeric = {}, renderFile = "" }
    for _, key in ipairs(RENDER_SETTING_KEYS) do
        snapshot.numeric[key] = reaper.GetSetProjectInfo(0, key, 0, false)
    end
    local _, renderFile = reaper.GetSetProjectInfo_String(0, "RENDER_FILE", "", false)
    snapshot.renderFile = renderFile or ""
    return snapshot
end

local function restoreRenderSettings(snapshot)
    if not snapshot then return end
    for _, key in ipairs(RENDER_SETTING_KEYS) do
        if snapshot.numeric[key] ~= nil then
            reaper.GetSetProjectInfo(0, key, snapshot.numeric[key], true)
        end
    end
    reaper.GetSetProjectInfo_String(0, "RENDER_FILE", snapshot.renderFile, true)
end

local function setRenderSettings()
    local today = os.date("%d%m%y")

    reaper.GetSetProjectInfo(0, "RENDER_BOUNDSFLAG", 3, true) -- All project regions
    reaper.GetSetProjectInfo(0, "RENDER_SRATE", 48000, true)
    reaper.GetSetProjectInfo(0, "RENDER_TAILFLAG", 8, true) -- Apply tail to all project regions
    reaper.GetSetProjectInfo(0, "RENDER_TAILMS", 1000, true)
    reaper.GetSetProjectInfo(0, "RENDER_ADDTOPROJ", 0, true)
    reaper.GetSetProjectInfo(0, "RENDER_SETTINGS", 16, true)

    reaper.GetSetProjectInfo_String(0, "RENDER_FILE", "Export" .. today, true)
    -- Region/file naming pattern is left to the project's render settings.
end

-- Renames regions to their index number when they have a default (.wav) name or no name.
local function renameRegions()
    local numRegMark = reaper.CountProjectMarkers(0)
    local changed = false
    for index = 0, numRegMark - 1 do
        local retval, isRegion, startPosition, endPosition, name, indexNumber = reaper.EnumProjectMarkers(index)
        if retval ~= 0 and isRegion and indexNumber then
            local regionName = name or ""
            local defaultName = regionName == "" or regionName:lower():match("%.wav$") ~= nil
            if defaultName then
                reaper.SetProjectMarker(indexNumber, true, startPosition, endPosition, tostring(indexNumber))
                changed = true
            end
        end
    end
    return changed
end

local function renderProject()
    reaper.Main_OnCommand(41824, 0)
end

local function targetExists(target, exportPath)
    if reaper.file_exists(target) then return true end
    local baseName = target:match("([^/\\]+)$")
    if baseName then
        local separator = isWindows() and "\\" or "/"
        if reaper.file_exists(exportPath .. separator .. baseName) then return true end
    end
    return false
end

local function verifyRenderedFiles(exportPath, targets)
    if #targets > 0 then
        local missing = {}
        for _, target in ipairs(targets) do
            if not targetExists(target, exportPath) then
                missing[#missing + 1] = target
            end
        end
        if #missing > 0 then
            return false, "These rendered files were not found:\n" .. table.concat(missing, "\n")
        end
        return true
    end
    local firstFile = reaper.EnumerateFiles(exportPath, -1)
    if not firstFile then
        return false, "No rendered files were found in:\n" .. exportPath
    end
    return true
end

local function writeArgsFile(exportPath, clientName)
    local tempDir = os.getenv("TEMP") or os.getenv("TMP") or os.getenv("TMPDIR") or "/tmp"
    tempDir = tempDir:gsub("[/\\]+$", "")
    local separator = isWindows() and "\\" or "/"
    local argsPath = tempDir .. separator .. "reaper_render_upload_" .. tostring(os.time()) ..
        "_" .. tostring(math.random(100000, 999999)) .. ".txt"
    local file, err = io.open(argsPath, "w")
    if not file then
        return nil, "Could not create temporary arguments file:\n" .. tostring(err)
    end
    file:write(exportPath, "\n", clientName, "\n")
    file:close()
    return argsPath
end

local function runUploadDriver(driverPath, exportPath, clientName)
    local argsPath, argsErr = writeArgsFile(exportPath, clientName)
    if not argsPath then return false, argsErr end

    local pythonCommand = os.getenv("REAPER_PYTHON")
    if not pythonCommand or pythonCommand == "" then
        pythonCommand = isWindows() and "python" or "python3"
    end
    local command = shellQuote(pythonCommand) .. " " .. shellQuote(driverPath) ..
        " " .. PYTHON_DRIVER_ARGS_MARKER .. " " .. shellQuote(argsPath)
    log("Running: " .. command)

    local result = reaper.ExecProcess(command, 0)
    os.remove(argsPath)
    if not result then
        return false, "Could not launch Python. Make sure Python 3 and the packages in Drive/requirements.txt are installed."
    end

    log(result)
    local exitLine = result:match("^([^\r\n]*)") or ""
    local success = exitLine == "0" or exitLine == ""
    if not success then
        return false, "The upload/email script failed:\n" .. result
    end
    return true, result
end

local function main()
    -- Ask for the client name before rendering or changing project settings.
    local worked, clientName = reaper.GetUserInputs("Client Name", 1, "Client Name:", "")
    if not worked then return end
    clientName = trim(clientName)
    if clientName == "" then
        showError("A client name is required.")
        return
    end
    if clientName:find("[\r\n]") then
        showError("The client name must be a single line.")
        return
    end

    local driverPath = findDriverPath()
    if not driverPath then
        showError("Could not find Drive/driver.py next to this script.")
        return
    end

    local renderSnapshot = snapshotRenderSettings()
    setRenderSettings()

    local exportPath, pathErr = getExportPath()
    if not exportPath then
        restoreRenderSettings(renderSnapshot)
        showError(pathErr)
        return
    end

    reaper.RecursiveCreateDirectory(exportPath, 0)

    reaper.Undo_BeginBlock()
    local renameOk, renameResult = xpcall(renameRegions, debug.traceback)
    reaper.Undo_EndBlock("Rename render regions to index numbers", 0)
    if not renameOk then
        restoreRenderSettings(renderSnapshot)
        showError("Renaming regions failed:\n" .. tostring(renameResult))
        return
    end

    local _, targetsString = reaper.GetSetProjectInfo_String(0, "RENDER_TARGETS", "", false)
    local targets = splitSemicolonList(targetsString)

    local renderOk, renderErr = xpcall(renderProject, debug.traceback)
    restoreRenderSettings(renderSnapshot)

    if not renderOk then
        showError("Rendering failed:\n" .. tostring(renderErr))
        return
    end

    local filesOk, filesErr = verifyRenderedFiles(exportPath, targets)
    if not filesOk then
        showError(filesErr)
        return
    end

    local uploadOk, uploadErr = runUploadDriver(driverPath, exportPath, clientName)
    if not uploadOk then
        showError(uploadErr)
        return
    end

    log("Done. Export folder: " .. exportPath)
    reaper.UpdateArrange()
end

main()
