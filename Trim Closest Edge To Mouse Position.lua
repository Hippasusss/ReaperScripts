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
                reaper.ShowMessageBox("Failed to load " .. path .. ":\n" .. tostring(result), "Edit Clips", 0)
                return nil
            end
            return result
        end
    end
    reaper.ShowMessageBox("Could not find " .. filename .. ".\nInstall it alongside this script or in the REAPER Scripts folder.", "Edit Clips", 0)
    return nil
end

local requiredApis = { "BR_ItemAtMouseCursor", "BR_TrackAtMouseCursor", "BR_SetItemEdges" }
for _, apiName in ipairs(requiredApis) do
    if not reaper.APIExists(apiName) then
        reaper.ShowMessageBox("This script requires the SWS extension (" .. apiName .. " was not found).", "Edit Clips", 0)
        return
    end
end

local editClip = loadModule("EditClipsModule.lua")
if not editClip then return end

reaper.Undo_BeginBlock()
reaper.PreventUIRefresh(1)
editClip.CallBackOnClosestEdge(editClip.Trim)
reaper.PreventUIRefresh(-1)
reaper.Undo_EndBlock("Trim Closest Edge To Mouse Position", 0)
reaper.UpdateArrange()
