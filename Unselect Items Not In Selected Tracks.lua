local function main()
    -- Snapshot before changing selection so deselection cannot shift indices mid-loop.
    local selectedItems = {}
    for i = 0, reaper.CountSelectedMediaItems(0) - 1 do
        local item = reaper.GetSelectedMediaItem(0, i)
        if item then selectedItems[#selectedItems + 1] = item end
    end

    local changed = false
    for _, item in ipairs(selectedItems) do
        if reaper.ValidatePtr(item, "MediaItem*") then
            local track = reaper.GetMediaItem_Track(item)
            if track and reaper.GetMediaTrackInfo_Value(track, "I_SELECTED") == 0 then
                reaper.SetMediaItemSelected(item, false)
                changed = true
            end
        end
    end

    if changed then
        reaper.UpdateArrange()
    end
end

main()
