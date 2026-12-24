local M = {}

function M.GetStartAndEndOfItem(item)
    local itemStart = reaper.GetMediaItemInfo_Value(item, "D_POSITION")
    local itemLength = reaper.GetMediaItemInfo_Value(item, "D_LENGTH")
    return itemStart, itemStart + itemLength
end

function M.AisCloserToPointThanB(a, b, point)
    return math.abs(point - a) < math.abs(point - b)
end

local function distanceToItem(item, point)
    local itemStart, itemEnd = M.GetStartAndEndOfItem(item)
    if point < itemStart then return itemStart - point end
    if point > itemEnd then return point - itemEnd end
    return 0
end

function M.GetClosestItemToPointInTrack(point, track)
    if not track or point == nil then return nil end
    local numberOfTrackItems = reaper.CountTrackMediaItems(track)
    local closestItem = nil
    local closestDistance = math.huge
    for i = 0, numberOfTrackItems - 1 do
        local item = reaper.GetTrackMediaItem(track, i)
        if item then
            local distance = distanceToItem(item, point)
            if distance < closestDistance then
                closestDistance = distance
                closestItem = item
            end
        end
    end
    return closestItem
end

function M.CallBackOnClosestEdge(callback)
    if not callback then return end
    if not (reaper.BR_ItemAtMouseCursor and reaper.BR_TrackAtMouseCursor) then return end

    local item, mousePosition = reaper.BR_ItemAtMouseCursor()
    if item == nil then
        local track, context, position = reaper.BR_TrackAtMouseCursor()
        if track == nil or context ~= 2 or position == nil then return end
        mousePosition = position
        item = M.GetClosestItemToPointInTrack(mousePosition, track)
    end

    if item ~= nil and mousePosition ~= nil then
        callback(item, mousePosition)
    end
end

local function getItemTrimData(item, position)
    if item == nil or position == nil then return nil end
    local itemStart, itemEnd = M.GetStartAndEndOfItem(item)
    local itemLength = itemEnd - itemStart
    local itemCenter = itemStart + (itemLength / 2)
    local actionStart = position < itemCenter
    return itemStart, itemEnd, actionStart
end

function M.Fade(item, position)
    local itemStart, itemEnd, fadeStart = getItemTrimData(item, position)
    if itemStart == nil then return end
    local itemLength = itemEnd - itemStart
    if itemLength <= 0 then return end

    if fadeStart then
        local fadeLength = math.max(0, math.min(position - itemStart, itemLength))
        reaper.SetMediaItemInfo_Value(item, "D_FADEINLEN", fadeLength)
    else
        local fadeLength = math.max(0, math.min(itemEnd - position, itemLength))
        reaper.SetMediaItemInfo_Value(item, "D_FADEOUTLEN", fadeLength)
    end
end

function M.Trim(item, position)
    local itemStart, itemEnd, trimStart = getItemTrimData(item, position)
    if itemStart == nil then return end
    if not reaper.BR_SetItemEdges then return end

    local minimumLength = 1e-9
    if trimStart then
        if position < itemEnd - minimumLength then
            reaper.BR_SetItemEdges(item, position, itemEnd)
        end
    else
        if position > itemStart + minimumLength then
            reaper.BR_SetItemEdges(item, itemStart, position)
        end
    end
end

return M
