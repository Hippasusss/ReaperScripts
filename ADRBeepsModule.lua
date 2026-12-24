local M = {}

local DEFAULTS = {
    numBeeps = 3,
    sepTime = 1.0,
    freqHz = 440,
    beepLength = 0.2,
}

local NEW_TRACK_NAME = "ADR Sync"
local UPPER_VOLUME = 850 -- upper bound used by envelope points in REAPER 6+
local LOWER_VOLUME = 0
local CLIP_EPSILON = 0.0001

local activeTracks = {}

local function showError(message)
    reaper.ShowMessageBox(tostring(message), "ADR Beeps", 0)
end

local function splitFields(text)
    local fields = {}
    local start = 1
    while true do
        local comma = text:find(",", start, true)
        if not comma then
            fields[#fields + 1] = text:sub(start)
            break
        end
        fields[#fields + 1] = text:sub(start, comma - 1)
        start = comma + 1
    end
    return fields
end

local function readNumber(fields, index, label, minValue, maxValue, integerOnly)
    local raw = fields[index]
    if raw == nil or raw:match("^%s*$") then
        return nil, label .. " is required."
    end
    local value = tonumber(raw)
    if value == nil then
        return nil, label .. " must be a number."
    end
    if integerOnly and value ~= math.floor(value) then
        return nil, label .. " must be a whole number."
    end
    if minValue ~= nil and value < minValue then
        return nil, string.format("%s must be at least %s.", label, tostring(minValue))
    end
    if maxValue ~= nil and value > maxValue then
        return nil, string.format("%s must be at most %s.", label, tostring(maxValue))
    end
    return value
end

function M.GetBeepConfigFromUser()
    local retval, retvals = reaper.GetUserInputs("beepConfig", 4,
        "Num Beeps, Sep Time, Freq(Hz), Beep Len",
        string.format("%d,%.1f,%d,%.1f", DEFAULTS.numBeeps, DEFAULTS.sepTime, DEFAULTS.freqHz, DEFAULTS.beepLength))
    if not retval then return nil end

    local fields = splitFields(retvals or "")

    local numBeeps, err = readNumber(fields, 1, "Num Beeps", 1, 100, true)
    if not numBeeps then showError(err); return nil end

    local sepTime
    sepTime, err = readNumber(fields, 2, "Sep Time", 0.05, 60, false)
    if not sepTime then showError(err); return nil end

    local freqHz
    freqHz, err = readNumber(fields, 3, "Freq(Hz)", 1, 24000, false)
    if not freqHz then showError(err); return nil end

    local beepLength
    beepLength, err = readNumber(fields, 4, "Beep Len", 0.03, 60, false)
    if not beepLength then showError(err); return nil end

    return {
        numBeeps = numBeeps,
        sepTime = sepTime,
        freqHz = freqHz,
        beepLength = beepLength,
    }
end

local function snapshotTrackSelection()
    local tracks = {}
    for i = 0, reaper.CountSelectedTracks(0) - 1 do
        local track = reaper.GetSelectedTrack(0, i)
        if track then tracks[#tracks + 1] = track end
    end
    return tracks
end

local function restoreTrackSelection(tracks)
    for i = 0, reaper.CountTracks(0) - 1 do
        reaper.SetTrackSelected(reaper.GetTrack(0, i), false)
    end
    for _, track in ipairs(tracks) do
        if reaper.ValidatePtr(track, "MediaTrack*") then
            reaper.SetTrackSelected(track, true)
        end
    end
end

local function getOrCreateVolumeEnvelope(track)
    local envelope = reaper.GetTrackEnvelopeByChunkName(track, "<VOLENV2")
    if envelope then return envelope end
    reaper.SetOnlyTrackSelected(track)
    reaper.Main_OnCommand(40406, 0) -- Track: Toggle track volume envelope visible
    return reaper.GetTrackEnvelopeByChunkName(track, "<VOLENV2")
end

local function modifyEnvelope(envelope, activate, visible)
    if not envelope then return end
    local retval, rppxml = reaper.GetEnvelopeStateChunk(envelope, "", true)
    if not retval or not rppxml then return end

    local function setFlag(key, value)
        rppxml = rppxml:gsub("(\n" .. key .. " )0", function(prefix)
            return prefix .. value
        end)
    end

    if activate then setFlag("ACT", "1") end
    if visible then
        setFlag("VIS", "1")
        setFlag("ARM", "1")
    end
    reaper.SetEnvelopeStateChunk(envelope, rppxml, true)
end

function M.SetUpTracksForBeeps(config)
    if not config then return nil, nil end
    if not reaper.APIExists or not reaper.APIExists("BR_SetItemEdges") then
        showError("This script requires the SWS extension (BR_SetItemEdges was not found).")
        return nil, nil
    end

    activeTracks.savedSelectedTracks = snapshotTrackSelection()
    activeTracks.savedTimeStart, activeTracks.savedTimeEnd = reaper.GetSet_LoopTimeRange(false, false, 0, 0, false)
    activeTracks.config = config
    activeTracks.undoStarted = true
    reaper.Undo_BeginBlock()

    local numberOfTracks = reaper.CountTracks(0)
    local ADRRenderTrack = nil

    -- Reuse the existing ADR Sync track if it is already there.
    for i = 0, numberOfTracks - 1 do
        local track = reaper.GetTrack(0, i)
        local _, trackName = reaper.GetSetMediaTrackInfo_String(track, "P_NAME", "", false)
        if NEW_TRACK_NAME == trackName then
            ADRRenderTrack = track
            break
        end
    end

    if not ADRRenderTrack then
        reaper.Main_OnCommand(40001, 1) -- New Track
        ADRRenderTrack = reaper.GetSelectedTrack(0, 0)
        if not ADRRenderTrack then
            M.CleanupTracks()
            showError("Could not create the ADR Sync track.")
            return nil, nil
        end
        reaper.GetSetMediaTrackInfo_String(ADRRenderTrack, "P_NAME", NEW_TRACK_NAME, true)
    end

    -- Create the temporary tone generator track.
    reaper.Main_OnCommand(40001, 1) -- New Track
    local ADRTrack = reaper.GetSelectedTrack(0, 0)
    if not ADRTrack then
        M.CleanupTracks()
        showError("Could not create the temporary beep track.")
        return nil, nil
    end
    activeTracks.ADRTrack = ADRTrack

    local fxIndex = reaper.TrackFX_AddByName(ADRTrack, "tonegenerator", false, 1)
    if not fxIndex or fxIndex < 0 then
        M.CleanupTracks()
        showError("Could not add the Tone Generator FX to the temporary beep track.")
        return nil, nil
    end
    reaper.TrackFX_SetParam(ADRTrack, fxIndex, 2, config.freqHz)

    return ADRTrack, ADRRenderTrack
end

local function findNewTrack(tracksBefore)
    for i = 0, reaper.CountTracks(0) - 1 do
        local track = reaper.GetTrack(0, i)
        if not tracksBefore[track] then
            return track
        end
    end
    return nil
end

local function trimOverlappingItems(renderTrack, newStart, newEnd)
    for i = reaper.CountTrackMediaItems(renderTrack) - 1, 0, -1 do
        local existingItem = reaper.GetTrackMediaItem(renderTrack, i)
        if existingItem then
            local existingStart = reaper.GetMediaItemInfo_Value(existingItem, "D_POSITION")
            local existingEnd = existingStart + reaper.GetMediaItemInfo_Value(existingItem, "D_LENGTH")
            if existingEnd > existingStart + CLIP_EPSILON then
                local overlapStart = math.max(newStart, existingStart)
                local overlapEnd = math.min(newEnd, existingEnd)
                if overlapEnd - overlapStart > CLIP_EPSILON then
                    local keepLeft = overlapStart - existingStart > CLIP_EPSILON
                    local keepRight = existingEnd - overlapEnd > CLIP_EPSILON
                    if not keepLeft and not keepRight then
                        -- New item completely covers the existing one.
                        reaper.DeleteTrackMediaItem(renderTrack, existingItem)
                    elseif keepLeft and not keepRight then
                        reaper.BR_SetItemEdges(existingItem, existingStart, overlapStart)
                    elseif not keepLeft and keepRight then
                        reaper.BR_SetItemEdges(existingItem, overlapEnd, existingEnd)
                    else
                        -- New item sits inside the existing item: keep both outer pieces.
                        local rightItem = reaper.SplitMediaItem(existingItem, overlapEnd)
                        if rightItem then
                            reaper.BR_SetItemEdges(existingItem, existingStart, overlapStart)
                        end
                    end
                end
            end
        end
    end
end

function M.AddBeepsAtPosition(position, ADRTrack, ADRRenderTrack)
    local config = activeTracks.config
    if not config then return false, "Beep setup has not been completed." end
    if not ADRTrack or not ADRRenderTrack then return false, "Beep tracks are missing." end
    if not reaper.ValidatePtr(ADRTrack, "MediaTrack*") or not reaper.ValidatePtr(ADRRenderTrack, "MediaTrack*") then
        return false, "Beep tracks are no longer valid."
    end

    position = position or reaper.GetCursorPosition()
    activeTracks.ADRTrack = ADRTrack

    reaper.SetEditCurPos(position, false, false)
    reaper.SetOnlyTrackSelected(ADRTrack)

    local volumeEnvelope = getOrCreateVolumeEnvelope(ADRTrack)
    if not volumeEnvelope then
        return false, "Could not create a volume envelope on the temporary beep track."
    end

    modifyEnvelope(volumeEnvelope, true, true)
    reaper.SetCursorContext(2, volumeEnvelope)
    reaper.SetMediaTrackInfo_Value(ADRTrack, "B_MUTE", 1) -- Mute while building envelope to avoid pops.

    local halfEdge = 0.01
    local numberOfBeeps = config.numBeeps
    local sepTime = config.sepTime
    local beepLength = config.beepLength
    local endPoint = position

    for _ = 1, numberOfBeeps do
        -- Bottom left point
        reaper.MoveEditCursor(-sepTime, false)
        reaper.InsertEnvelopePoint(volumeEnvelope, reaper.GetCursorPosition(), LOWER_VOLUME, 0, 0, false)

        -- Top left point
        reaper.MoveEditCursor(halfEdge, false)
        reaper.InsertEnvelopePoint(volumeEnvelope, reaper.GetCursorPosition(), UPPER_VOLUME, 0, 0, false)

        -- Top right point
        reaper.MoveEditCursor(beepLength - (2 * halfEdge), false)
        reaper.InsertEnvelopePoint(volumeEnvelope, reaper.GetCursorPosition(), UPPER_VOLUME, 0, 0, false)

        -- Bottom right point
        reaper.MoveEditCursor(halfEdge, false)
        reaper.InsertEnvelopePoint(volumeEnvelope, reaper.GetCursorPosition(), LOWER_VOLUME, 0, 0, false)

        reaper.MoveEditCursor(-beepLength, false)
    end
    reaper.MoveEditCursor(-sepTime, false)
    local startPoint = reaper.GetCursorPosition()
    reaper.Envelope_SortPoints(volumeEnvelope)
    reaper.SetMediaTrackInfo_Value(ADRTrack, "B_MUTE", 0) -- Unmute for render.
    modifyEnvelope(volumeEnvelope, true, true)

    local tracksBeforeRender = {}
    for i = 0, reaper.CountTracks(0) - 1 do
        tracksBeforeRender[reaper.GetTrack(0, i)] = true
    end

    reaper.GetSet_LoopTimeRange(true, false, startPoint, endPoint, false)
    reaper.Main_OnCommand(41718, 1) -- Render Selected Area of Selected Tracks To Mono (Post Fade)

    local currentRenderTrack = findNewTrack(tracksBeforeRender)
    if not currentRenderTrack then
        local selected = reaper.GetSelectedTrack(0, 0)
        if selected and selected ~= ADRTrack and selected ~= ADRRenderTrack and
            reaper.GetTrackNumMediaItems(selected) > 0 then
            currentRenderTrack = selected
        end
    end

    local currentBeepsMediaItem = currentRenderTrack and reaper.GetTrackMediaItem(currentRenderTrack, 0)
    if not currentBeepsMediaItem then
        if currentRenderTrack and currentRenderTrack ~= ADRTrack and currentRenderTrack ~= ADRRenderTrack then
            reaper.DeleteTrack(currentRenderTrack)
        end
        reaper.SetEditCurPos(position, false, false)
        return false, "Rendering the ADR beeps did not produce a media item."
    end

    local cbstart = reaper.GetMediaItemInfo_Value(currentBeepsMediaItem, "D_POSITION")
    local cbend = cbstart + reaper.GetMediaItemInfo_Value(currentBeepsMediaItem, "D_LENGTH")

    trimOverlappingItems(ADRRenderTrack, cbstart, cbend)

    reaper.MoveMediaItemToTrack(currentBeepsMediaItem, ADRRenderTrack)
    if currentRenderTrack ~= ADRRenderTrack and currentRenderTrack ~= ADRTrack then
        reaper.DeleteTrack(currentRenderTrack)
    end

    reaper.SetEditCurPos(position, false, false)
    return true
end

function M.CleanupTracks()
    if activeTracks.ADRTrack and reaper.ValidatePtr(activeTracks.ADRTrack, "MediaTrack*") then
        reaper.DeleteTrack(activeTracks.ADRTrack)
    end
    activeTracks.ADRTrack = nil

    if activeTracks.savedTimeStart ~= nil and activeTracks.savedTimeEnd ~= nil then
        reaper.GetSet_LoopTimeRange(true, false, activeTracks.savedTimeStart, activeTracks.savedTimeEnd, false)
        activeTracks.savedTimeStart, activeTracks.savedTimeEnd = nil, nil
    end

    if activeTracks.savedSelectedTracks then
        restoreTrackSelection(activeTracks.savedSelectedTracks)
        activeTracks.savedSelectedTracks = nil
    end

    if activeTracks.undoStarted then
        reaper.Undo_EndBlock("Added ADR Sync Beeps", 0)
        activeTracks.undoStarted = false
    end
    activeTracks.config = nil
end

return M
