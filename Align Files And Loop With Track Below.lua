local function main()
    local count = reaper.CountSelectedMediaItems(0)
    if count < 1 then return end

    local items = {}
    for i = 0, count - 1 do
        local item = reaper.GetSelectedMediaItem(0, i)
        if item then items[#items + 1] = item end
    end
    if #items < 1 then return end

    -- Process in timeline order rather than relying on selection ordering.
    table.sort(items, function(a, b)
        local posA = reaper.GetMediaItemInfo_Value(a, "D_POSITION")
        local posB = reaper.GetMediaItemInfo_Value(b, "D_POSITION")
        return posA < posB
    end)

    reaper.Undo_BeginBlock()
    reaper.PreventUIRefresh(1)

    for i = 1, #items do
        local currentItem = items[i]
        local nextItem = items[i + 1]
        reaper.SetMediaItemInfo_Value(currentItem, "B_LOOPSRC", 1)
        if nextItem then
            local currentPosition = reaper.GetMediaItemInfo_Value(currentItem, "D_POSITION")
            local nextPosition = reaper.GetMediaItemInfo_Value(nextItem, "D_POSITION")
            local newLength = nextPosition - currentPosition
            if newLength > 0 then
                reaper.SetMediaItemLength(currentItem, newLength, true)
            end
        end
    end

    reaper.PreventUIRefresh(-1)
    reaper.Undo_EndBlock("Align Files And Loop With Track Below", 0)
    reaper.UpdateArrange()
end

main()
