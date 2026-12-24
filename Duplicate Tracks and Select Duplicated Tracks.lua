local function main()
    if reaper.CountSelectedTracks(0) == 0 then return end

    -- Record existing track GUIDs so the newly created duplicates can be found
    -- regardless of where REAPER inserts them.
    local existingTracks = {}
    for i = 0, reaper.CountTracks(0) - 1 do
        existingTracks[reaper.GetTrackGUID(reaper.GetTrack(0, i))] = true
    end

    reaper.Undo_BeginBlock()
    reaper.PreventUIRefresh(1)

    reaper.Main_OnCommand(40062, 1) -- Track: Duplicate tracks

    local duplicates = {}
    for i = 0, reaper.CountTracks(0) - 1 do
        local track = reaper.GetTrack(0, i)
        if not existingTracks[reaper.GetTrackGUID(track)] then
            duplicates[#duplicates + 1] = track
        end
    end

    if #duplicates > 0 then
        for i = 0, reaper.CountTracks(0) - 1 do
            reaper.SetTrackSelected(reaper.GetTrack(0, i), false)
        end
        for _, track in ipairs(duplicates) do
            reaper.SetTrackSelected(track, true)
        end
    end

    reaper.PreventUIRefresh(-1)
    reaper.Undo_EndBlock("Duplicate Tracks and Select Duplicated Tracks", 0)
    reaper.UpdateArrange()
end

main()
