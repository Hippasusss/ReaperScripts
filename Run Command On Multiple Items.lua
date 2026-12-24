local COMMAND_ID = "_d48f0f8a7f10e74cbc31aa579bc48495"

local function main()
    local command = reaper.NamedCommandLookup(COMMAND_ID)
    if command == 0 then
        reaper.ShowMessageBox(
            "The configured action (" .. COMMAND_ID .. ") was not found.\nInstall the script/extension that provides it or update COMMAND_ID.",
            "Run Command On Multiple Items", 0)
        return
    end

    local count = reaper.CountSelectedMediaItems(0)
    if count < 1 then return end

    local items = {}
    for i = 0, count - 1 do
        local item = reaper.GetSelectedMediaItem(0, i)
        if item then items[#items + 1] = item end
    end
    if #items < 1 then return end

    reaper.Undo_BeginBlock()
    reaper.PreventUIRefresh(1)

    for _, item in ipairs(items) do
        if reaper.ValidatePtr(item, "MediaItem*") then
            reaper.SelectAllMediaItems(0, false)
            reaper.SetMediaItemSelected(item, true)
            reaper.Main_OnCommand(command, 1)
        end
    end

    -- Restore the original selection for items that still exist.
    reaper.SelectAllMediaItems(0, false)
    for _, item in ipairs(items) do
        if reaper.ValidatePtr(item, "MediaItem*") then
            reaper.SetMediaItemSelected(item, true)
        end
    end

    reaper.PreventUIRefresh(-1)
    reaper.Undo_EndBlock("Run Command On Multiple Items", 0)
    reaper.UpdateArrange()
end

main()
