local insertItemMarker = 42385
local insertTimelineMarker = 40157

local isRecording = (reaper.GetPlayState() & 4) ~= 0

if isRecording then
    reaper.Main_OnCommand(insertItemMarker, 1)
else
    reaper.Main_OnCommand(insertTimelineMarker, 1)
end
