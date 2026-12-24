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

    local countSelectedTracks = reaper.CountSelectedTracks(0)
    if countSelectedTracks < 1 then return end

    local trackItems = {}
    for i = 0, countSelectedTracks - 1 do
        local track = reaper.GetSelectedTrack(0, i)
        if track then
            local entries = {}
            for j = 0, reaper.GetTrackNumMediaItems(track) - 1 do
                local item = reaper.GetTrackMediaItem(track, j)
                if item then
                    entries[#entries + 1] = {
                        item = item,
                        position = reaper.GetMediaItemInfo_Value(item, "D_POSITION"),
                        order = j,
                    }
                end
            end
            if #entries > 0 then
                table.sort(entries, function(a, b)
                    if a.position == b.position then return a.order < b.order end
                    return a.position < b.position
                end)
                trackItems[#trackItems + 1] = entries
            end
        end
    end

    if #trackItems == 0 then return end

    reaper.Undo_BeginBlock()
    reaper.PreventUIRefresh(1)

    for _, entries in ipairs(trackItems) do
        local nextPosition = entries[1].position
        for _, entry in ipairs(entries) do
            local currentItem = entry.item
            reaper.SetMediaItemPosition(currentItem, nextPosition, false)
            local actualPosition = reaper.GetMediaItemInfo_Value(currentItem, "D_POSITION")
            local itemLength = reaper.GetMediaItemInfo_Value(currentItem, "D_LENGTH")
            nextPosition = actualPosition + itemLength + gap
        end
    end

    reaper.PreventUIRefresh(-1)
    reaper.Undo_EndBlock("Space Items on Selected Track by Uniform Amount", 0)
    reaper.UpdateArrange()
end

main()
