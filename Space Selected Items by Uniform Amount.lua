local DEFAULT_GAP = 0.5

local function getGap()
    local stored = reaper.GetExtState("ReaperScriptsSpaceItems", "gap")
    local initial = tonumber(stored) or DEFAULT_GAP
    local retval, value = reaper.GetUserInputs("Space Items", 1, "Gap between items (seconds):", tostring(initial))
    if not retval then return nil end
    local gap = tonumber(value)
    if not gap or gap < 0 then
        reaper.ShowMessageBox("Gap must be a non-negative number.", "Space Items", 0)
        return nil
    end
    reaper.SetExtState("ReaperScriptsSpaceItems", "gap", tostring(gap), true)
    return gap
end

local function main()
    local gap = getGap()
    if gap == nil then return end

    local count = reaper.CountSelectedMediaItems(0)
    if count < 1 then return end

    local entries = {}
    for i = 0, count - 1 do
        local item = reaper.GetSelectedMediaItem(0, i)
        if item then
            entries[#entries + 1] = {
                item = item,
                position = reaper.GetMediaItemInfo_Value(item, "D_POSITION"),
                order = i,
            }
        end
    end
    if #entries < 1 then return end

    -- Space items in timeline order; selection order is not guaranteed to be chronological.
    table.sort(entries, function(a, b)
        if a.position == b.position then return a.order < b.order end
        return a.position < b.position
    end)

    reaper.Undo_BeginBlock()
    reaper.PreventUIRefresh(1)

    local nextPosition = entries[1].position
    for _, entry in ipairs(entries) do
        local currentItem = entry.item
        reaper.SetMediaItemPosition(currentItem, nextPosition, false)
        local actualPosition = reaper.GetMediaItemInfo_Value(currentItem, "D_POSITION")
        local itemLength = reaper.GetMediaItemInfo_Value(currentItem, "D_LENGTH")
        nextPosition = actualPosition + itemLength + gap
    end

    reaper.PreventUIRefresh(-1)
    reaper.Undo_EndBlock("Space Selected Items by Uniform Amount", 0)
    reaper.UpdateArrange()
end

main()
