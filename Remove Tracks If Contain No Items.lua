local function main()
    local amountOfSelectedTracks = reaper.CountSelectedTracks(0)
    if amountOfSelectedTracks < 1 then return end

    local tracksToDelete = {}
    for i = 0, amountOfSelectedTracks - 1 do
        local track = reaper.GetSelectedTrack(0, i)
        if track and reaper.GetTrackNumMediaItems(track) == 0 then
            tracksToDelete[#tracksToDelete + 1] = track
        end
    end

    if #tracksToDelete == 0 then return end

    reaper.Undo_BeginBlock()
    reaper.PreventUIRefresh(1)
    for i = #tracksToDelete, 1, -1 do
        if reaper.ValidatePtr(tracksToDelete[i], "MediaTrack*") then
            reaper.DeleteTrack(tracksToDelete[i])
        end
    end
    reaper.PreventUIRefresh(-1)
    reaper.Undo_EndBlock("Remove Tracks If Contain No Items", 0)
    reaper.UpdateArrange()
end

main()
