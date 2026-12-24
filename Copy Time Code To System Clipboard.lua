local playState = reaper.GetPlayState()

local playPositionSeconds
if playState ~= 0 then
    -- Playing, paused, or recording: use the latency-compensated playback position.
    playPositionSeconds = reaper.GetPlayPosition()
else
    playPositionSeconds = reaper.GetCursorPosition()
end

local timeCode = reaper.format_timestr_pos(playPositionSeconds, "", 5)

local _, rectag = reaper.GetSetProjectInfo_String(0, "RECTAG", "", false)

local clipboardText = timeCode
if rectag and rectag ~= "" then
    clipboardText = rectag .. "\n" .. timeCode
end

reaper.CF_SetClipboard(clipboardText)
