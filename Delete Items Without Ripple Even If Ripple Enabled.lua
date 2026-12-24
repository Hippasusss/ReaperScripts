-- Deleting via DeleteTrackMediaItem does not apply ripple editing, so there is
-- no need to touch REAPER's ripple mode (which SetToggleCommandState cannot change anyway).
local selectedItems = {}
for i = 0, reaper.CountSelectedMediaItems(0) - 1 do
    local item = reaper.GetSelectedMediaItem(0, i)
    if item then selectedItems[#selectedItems + 1] = item end
end
if #selectedItems == 0 then return end

reaper.Undo_BeginBlock()
reaper.PreventUIRefresh(1)
for _, item in ipairs(selectedItems) do
    if reaper.ValidatePtr(item, "MediaItem*") then
        local track = reaper.GetMediaItem_Track(item)
        if track then
            reaper.DeleteTrackMediaItem(track, item)
        end
    end
end
reaper.PreventUIRefresh(-1)
reaper.Undo_EndBlock("Delete Items Without Ripple", 0)
reaper.UpdateArrange()
