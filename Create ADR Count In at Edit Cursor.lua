local function loadModule(filename)
    local source = debug.getinfo(1, "S").source
    if source:sub(1, 1) == "@" then source = source:sub(2) end
    local scriptDir = source:match("^(.*)[/\\][^/\\]*$") or "."
    local candidates = {
        scriptDir .. "/" .. filename,
        reaper.GetResourcePath() .. "/Scripts/" .. filename,
    }
    for _, path in ipairs(candidates) do
        local file = io.open(path, "r")
        if file then
            file:close()
            local ok, result = pcall(dofile, path)
            if not ok then
                reaper.ShowMessageBox("Failed to load " .. path .. ":\n" .. tostring(result), "ADR Beeps", 0)
                return nil
            end
            return result
        end
    end
    reaper.ShowMessageBox("Could not find " .. filename .. ".\nInstall it alongside this script or in the REAPER Scripts folder.", "ADR Beeps", 0)
    return nil
end

local beepCreator = loadModule("ADRBeepsModule.lua")
if not beepCreator then return end

local config = beepCreator.GetBeepConfigFromUser()
if not config then return end

local ADRTrack, ADRRenderTrack = beepCreator.SetUpTracksForBeeps(config)
if not ADRTrack or not ADRRenderTrack then return end

local position = reaper.GetCursorPosition()
local ok, addOk, err = xpcall(function()
    return beepCreator.AddBeepsAtPosition(position, ADRTrack, ADRRenderTrack)
end, debug.traceback)

beepCreator.CleanupTracks()

local message
if not ok then
    message = tostring(addOk)
elseif not addOk then
    message = tostring(err)
end
if message then
    reaper.ShowMessageBox("ADR beep script failed:\n" .. message, "ADR Beeps", 0)
end
reaper.UpdateArrange()
