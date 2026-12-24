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

local startingCursorPosition = reaper.GetCursorPosition()
local _, numberOfMarkers = reaper.CountProjectMarkers(0)
if numberOfMarkers < 1 then
    reaper.ShowMessageBox("No project markers found.", "ADR Beeps", 0)
    return
end

local config = beepCreator.GetBeepConfigFromUser()
if not config then return end

local ADRTrack, ADRRenderTrack = beepCreator.SetUpTracksForBeeps(config)
if not ADRTrack or not ADRRenderTrack then return end

local ok, err = xpcall(function()
    for i = 1, numberOfMarkers do
        reaper.GoToMarker(0, i, true) -- Use timeline order so gaps in marker numbers are handled.
        local position = reaper.GetCursorPosition()
        local addOk, addErr = beepCreator.AddBeepsAtPosition(position, ADRTrack, ADRRenderTrack)
        if not addOk then
            error(addErr or "Failed to add ADR beeps.")
        end
    end
end, debug.traceback)

beepCreator.CleanupTracks()
reaper.SetEditCurPos(startingCursorPosition, false, false)

if not ok then
    reaper.ShowMessageBox("ADR beep script failed:\n" .. tostring(err), "ADR Beeps", 0)
end
reaper.UpdateArrange()
