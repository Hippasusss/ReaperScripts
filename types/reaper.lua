---ReaScript API definitions for LuaLS.
---Generated from https://www.reaper.fm/sdk/reascript/reascripthelp.html
---743 reaper.* functions, plus the SWS functions used by these scripts.
---@meta

---@class AudioAccessor
local AudioAccessor = {}
---@class HWND
local HWND = {}
---@class IReaperControlSurface
local IReaperControlSurface = {}
---@class KbdSectionInfo
local KbdSectionInfo = {}
---@class MediaItem
local MediaItem = {}
---@class MediaItem_Take
local MediaItem_Take = {}
---@class MediaTrack
local MediaTrack = {}
---@class PCM_source
local PCM_source = {}
---@class ProjectMarker
local ProjectMarker = {}
---@class ReaProject
local ReaProject = {}
---@class TrackEnvelope
local TrackEnvelope = {}
---@class identifier
local identifier = {}
---@class joystick_device
local joystick_device = {}
---@class reaper.array
local reaper_array = {}

---@class reaper
reaper = {}

---@return MediaItem
---@param tr MediaTrack
function reaper.AddMediaItemToTrack(tr) end

---@return integer
---@param proj ReaProject
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param name string
---@param wantidx integer
function reaper.AddProjectMarker(proj, isrgn, pos, rgnend, name, wantidx) end

---@return integer
---@param proj ReaProject
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param name string
---@param wantidx integer
---@param color integer
function reaper.AddProjectMarker2(proj, isrgn, pos, rgnend, name, wantidx, color) end

---@return ProjectMarker
---@param proj ReaProject
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param name string
---@param wantidx integer
---@param color integer
function reaper.AddRegionOrMarker(proj, isrgn, pos, rgnend, name, wantidx, color) end

---@return integer
---@param add boolean
---@param sectionID integer
---@param scriptfn string
---@param commit boolean
function reaper.AddRemoveReaScript(add, sectionID, scriptfn, commit) end

---@return MediaItem_Take
---@param item MediaItem
function reaper.AddTakeToMediaItem(item) end

---@return boolean
---@param proj ReaProject
---@param timepos number
---@param bpm number
---@param timesig_num integer
---@param timesig_denom integer
---@param lineartempochange boolean
function reaper.AddTempoTimeSigMarker(proj, timepos, bpm, timesig_num, timesig_denom, lineartempochange) end

---@param amt number
---@param forceset integer
---@param doupd boolean
---@param centermode integer
function reaper.adjustZoom(amt, forceset, doupd, centermode) end

---@return boolean
---@param proj ReaProject
function reaper.AnyTrackSolo(proj) end

---@return boolean
---@param function_name string
function reaper.APIExists(function_name) end

function reaper.APITest() end

---@return boolean
---@param project ReaProject
---@param nudgeflag integer
---@param nudgewhat integer
---@param nudgeunits integer
---@param value number
---@param reverse boolean
---@param copies integer
function reaper.ApplyNudge(project, nudgeflag, nudgewhat, nudgeunits, value, reverse, copies) end

---@param cmd integer
---@param sectionname string
function reaper.ArmCommand(cmd, sectionname) end

function reaper.Audio_Init() end

---@return integer
function reaper.Audio_IsPreBuffer() end

---@return integer
function reaper.Audio_IsRunning() end

function reaper.Audio_Quit() end

---@return boolean
---@param accessor AudioAccessor
function reaper.AudioAccessorStateChanged(accessor) end

---@param accessor AudioAccessor
function reaper.AudioAccessorUpdate(accessor) end

---@return boolean
---@param accessor AudioAccessor
function reaper.AudioAccessorValidateState(accessor) end

---@param bypass integer
function reaper.BypassFxAllTracks(bypass) end

---@return integer
---@param mediasource PCM_source
function reaper.CalcMediaSrcLoudness(mediasource) end

---@return number
---@param source PCM_source
---@param normalizeTo integer
---@param normalizeTarget number
---@param normalizeStart number
---@param normalizeEnd number
function reaper.CalculateNormalization(source, normalizeTo, normalizeTarget, normalizeStart, normalizeEnd) end

function reaper.ClearAllRecArmed() end

function reaper.ClearConsole() end

function reaper.ClearPeakCache() end

---@return integer r
---@return integer g
---@return integer b
---@param col integer
function reaper.ColorFromNative(col) end

---@return integer
---@param r integer
---@param g integer
---@param b integer
function reaper.ColorToNative(r, g, b) end

---@return integer
---@param section KbdSectionInfo
---@param cmdID integer
function reaper.CountActionShortcuts(section, cmdID) end

---@return integer
---@param env TrackEnvelope
function reaper.CountAutomationItems(env) end

---@return integer
---@param envelope TrackEnvelope
function reaper.CountEnvelopePoints(envelope) end

---@return integer
---@param envelope TrackEnvelope
---@param autoitem_idx integer
function reaper.CountEnvelopePointsEx(envelope, autoitem_idx) end

---@return integer
---@param proj ReaProject
function reaper.CountMediaItems(proj) end

---@return integer retval
---@return integer num_markers
---@return integer num_regions
---@param proj ReaProject
function reaper.CountProjectMarkers(proj) end

---@return integer
---@param proj ReaProject
function reaper.CountSelectedMediaItems(proj) end

---@return integer
---@param proj ReaProject
function reaper.CountSelectedTracks(proj) end

---@return integer
---@param proj ReaProject
---@param wantmaster boolean
function reaper.CountSelectedTracks2(proj, wantmaster) end

---@return integer
---@param take MediaItem_Take
function reaper.CountTakeEnvelopes(take) end

---@return integer
---@param item MediaItem
function reaper.CountTakes(item) end

---@return integer
---@param project ReaProject
---@param track MediaTrack
function reaper.CountTCPFXParms(project, track) end

---@return integer
---@param proj ReaProject
function reaper.CountTempoTimeSigMarkers(proj) end

---@return integer
---@param track MediaTrack
function reaper.CountTrackEnvelopes(track) end

---@return integer
---@param track MediaTrack
function reaper.CountTrackMediaItems(track) end

---@return integer
---@param proj ReaProject
function reaper.CountTracks(proj) end

---@return MediaItem
---@param track MediaTrack
---@param starttime number
---@param endtime number
---@param qnIn? boolean
function reaper.CreateNewMIDIItemInProj(track, starttime, endtime, qnIn) end

---@return AudioAccessor
---@param take MediaItem_Take
function reaper.CreateTakeAudioAccessor(take) end

---@return AudioAccessor
---@param track MediaTrack
function reaper.CreateTrackAudioAccessor(track) end

---@return integer
---@param tr MediaTrack
---@param desttrIn MediaTrack
function reaper.CreateTrackSend(tr, desttrIn) end

---@param command integer
function reaper.CrossfadeEditor_OnCommand(command) end

---@param show boolean
function reaper.CrossfadeEditor_Show(show) end

---@param force boolean
function reaper.CSurf_FlushUndo(force) end

---@return boolean
---@param trackid MediaTrack
---@param isPan integer
function reaper.CSurf_GetTouchState(trackid, isPan) end

function reaper.CSurf_GoEnd() end

function reaper.CSurf_GoStart() end

---@return integer
---@param mcpView boolean
function reaper.CSurf_NumTracks(mcpView) end

---@param whichdir integer
---@param wantzoom boolean
function reaper.CSurf_OnArrow(whichdir, wantzoom) end

---@param seekplay integer
function reaper.CSurf_OnFwd(seekplay) end

---@return boolean
---@param trackid MediaTrack
---@param en integer
function reaper.CSurf_OnFXChange(trackid, en) end

---@return integer
---@param trackid MediaTrack
---@param monitor integer
function reaper.CSurf_OnInputMonitorChange(trackid, monitor) end

---@return integer
---@param trackid MediaTrack
---@param monitor integer
---@param allowgang boolean
function reaper.CSurf_OnInputMonitorChangeEx(trackid, monitor, allowgang) end

---@return boolean
---@param trackid MediaTrack
---@param mute integer
function reaper.CSurf_OnMuteChange(trackid, mute) end

---@return boolean
---@param trackid MediaTrack
---@param mute integer
---@param allowgang boolean
function reaper.CSurf_OnMuteChangeEx(trackid, mute, allowgang) end

---@return number
---@param trackid MediaTrack
---@param pan number
---@param relative boolean
function reaper.CSurf_OnPanChange(trackid, pan, relative) end

---@return number
---@param trackid MediaTrack
---@param pan number
---@param relative boolean
---@param allowGang boolean
function reaper.CSurf_OnPanChangeEx(trackid, pan, relative, allowGang) end

function reaper.CSurf_OnPause() end

function reaper.CSurf_OnPlay() end

---@param playrate number
function reaper.CSurf_OnPlayRateChange(playrate) end

---@return boolean
---@param trackid MediaTrack
---@param recarm integer
function reaper.CSurf_OnRecArmChange(trackid, recarm) end

---@return boolean
---@param trackid MediaTrack
---@param recarm integer
---@param allowgang boolean
function reaper.CSurf_OnRecArmChangeEx(trackid, recarm, allowgang) end

function reaper.CSurf_OnRecord() end

---@return number
---@param trackid MediaTrack
---@param recv_index integer
---@param pan number
---@param relative boolean
function reaper.CSurf_OnRecvPanChange(trackid, recv_index, pan, relative) end

---@return number
---@param trackid MediaTrack
---@param recv_index integer
---@param volume number
---@param relative boolean
function reaper.CSurf_OnRecvVolumeChange(trackid, recv_index, volume, relative) end

---@param seekplay integer
function reaper.CSurf_OnRew(seekplay) end

---@param seekplay integer
---@param dir integer
function reaper.CSurf_OnRewFwd(seekplay, dir) end

---@param xdir integer
---@param ydir integer
function reaper.CSurf_OnScroll(xdir, ydir) end

---@return boolean
---@param trackid MediaTrack
---@param selected integer
function reaper.CSurf_OnSelectedChange(trackid, selected) end

---@return number
---@param trackid MediaTrack
---@param send_index integer
---@param pan number
---@param relative boolean
function reaper.CSurf_OnSendPanChange(trackid, send_index, pan, relative) end

---@return number
---@param trackid MediaTrack
---@param send_index integer
---@param volume number
---@param relative boolean
function reaper.CSurf_OnSendVolumeChange(trackid, send_index, volume, relative) end

---@return boolean
---@param trackid MediaTrack
---@param solo integer
function reaper.CSurf_OnSoloChange(trackid, solo) end

---@return boolean
---@param trackid MediaTrack
---@param solo integer
---@param allowgang boolean
function reaper.CSurf_OnSoloChangeEx(trackid, solo, allowgang) end

function reaper.CSurf_OnStop() end

---@param bpm number
function reaper.CSurf_OnTempoChange(bpm) end

---@param trackid MediaTrack
function reaper.CSurf_OnTrackSelection(trackid) end

---@return number
---@param trackid MediaTrack
---@param volume number
---@param relative boolean
function reaper.CSurf_OnVolumeChange(trackid, volume, relative) end

---@return number
---@param trackid MediaTrack
---@param volume number
---@param relative boolean
---@param allowGang boolean
function reaper.CSurf_OnVolumeChangeEx(trackid, volume, relative, allowGang) end

---@return number
---@param trackid MediaTrack
---@param width number
---@param relative boolean
function reaper.CSurf_OnWidthChange(trackid, width, relative) end

---@return number
---@param trackid MediaTrack
---@param width number
---@param relative boolean
---@param allowGang boolean
function reaper.CSurf_OnWidthChangeEx(trackid, width, relative, allowGang) end

---@param xdir integer
---@param ydir integer
function reaper.CSurf_OnZoom(xdir, ydir) end

function reaper.CSurf_ResetAllCachedVolPanStates() end

---@param amt number
function reaper.CSurf_ScrubAmt(amt) end

---@param mode integer
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetAutoMode(mode, ignoresurf) end

---@param play boolean
---@param pause boolean
---@param rec boolean
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetPlayState(play, pause, rec, ignoresurf) end

---@param rep boolean
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetRepeatState(rep, ignoresurf) end

---@param trackid MediaTrack
---@param mute boolean
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetSurfaceMute(trackid, mute, ignoresurf) end

---@param trackid MediaTrack
---@param pan number
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetSurfacePan(trackid, pan, ignoresurf) end

---@param trackid MediaTrack
---@param recarm boolean
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetSurfaceRecArm(trackid, recarm, ignoresurf) end

---@param trackid MediaTrack
---@param selected boolean
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetSurfaceSelected(trackid, selected, ignoresurf) end

---@param trackid MediaTrack
---@param solo boolean
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetSurfaceSolo(trackid, solo, ignoresurf) end

---@param trackid MediaTrack
---@param volume number
---@param ignoresurf IReaperControlSurface
function reaper.CSurf_SetSurfaceVolume(trackid, volume, ignoresurf) end

function reaper.CSurf_SetTrackListChange() end

---@return MediaTrack
---@param idx integer
---@param mcpView boolean
function reaper.CSurf_TrackFromID(idx, mcpView) end

---@return integer
---@param track MediaTrack
---@param mcpView boolean
function reaper.CSurf_TrackToID(track, mcpView) end

---@return number
---@param x number
function reaper.DB2SLIDER(x) end

---@return boolean
---@param section KbdSectionInfo
---@param cmdID integer
---@param shortcutidx integer
function reaper.DeleteActionShortcut(section, cmdID, shortcutidx) end

---@return boolean
---@param envelope TrackEnvelope
---@param autoitem_idx integer
---@param ptidx integer
function reaper.DeleteEnvelopePointEx(envelope, autoitem_idx, ptidx) end

---@return boolean
---@param envelope TrackEnvelope
---@param time_start number
---@param time_end number
function reaper.DeleteEnvelopePointRange(envelope, time_start, time_end) end

---@return boolean
---@param envelope TrackEnvelope
---@param autoitem_idx integer
---@param time_start number
---@param time_end number
function reaper.DeleteEnvelopePointRangeEx(envelope, autoitem_idx, time_start, time_end) end

---@param section string
---@param key string
---@param persist boolean
function reaper.DeleteExtState(section, key, persist) end

---@return boolean
---@param proj ReaProject
---@param markrgnindexnumber integer
---@param isrgn boolean
function reaper.DeleteProjectMarker(proj, markrgnindexnumber, isrgn) end

---@return boolean
---@param proj ReaProject
---@param markrgnidx integer
function reaper.DeleteProjectMarkerByIndex(proj, markrgnidx) end

---@return boolean
---@param take MediaItem_Take
---@param idx integer
function reaper.DeleteTakeMarker(take, idx) end

---@return integer
---@param take MediaItem_Take
---@param idx integer
---@param countIn? integer
function reaper.DeleteTakeStretchMarkers(take, idx, countIn) end

---@return boolean
---@param project ReaProject
---@param markerindex integer
function reaper.DeleteTempoTimeSigMarker(project, markerindex) end

---@param tr MediaTrack
function reaper.DeleteTrack(tr) end

---@return boolean
---@param tr MediaTrack
---@param it MediaItem
function reaper.DeleteTrackMediaItem(tr, it) end

---@param accessor AudioAccessor
function reaper.DestroyAudioAccessor(accessor) end

---@return boolean
---@param hwnd HWND
---@param section KbdSectionInfo
---@param cmdID integer
---@param shortcutidx integer
function reaper.DoActionShortcutDialog(hwnd, section, cmdID, shortcutidx) end

---@param ident_str string
---@param whichDock integer
function reaper.Dock_UpdateDockID(ident_str, whichDock) end

---@return integer
---@param whichDock integer
function reaper.DockGetPosition(whichDock) end

---@return integer retval
---@return boolean isFloatingDocker
---@param hwnd HWND
function reaper.DockIsChildOfDock(hwnd) end

---@param hwnd HWND
function reaper.DockWindowActivate(hwnd) end

---@param hwnd HWND
---@param name string
---@param pos integer
---@param allowShow boolean
function reaper.DockWindowAdd(hwnd, name, pos, allowShow) end

---@param hwnd HWND
---@param name string
---@param identstr string
---@param allowShow boolean
function reaper.DockWindowAddEx(hwnd, name, identstr, allowShow) end

function reaper.DockWindowRefresh() end

---@param hwnd HWND
function reaper.DockWindowRefreshForHWND(hwnd) end

---@param hwnd HWND
function reaper.DockWindowRemove(hwnd) end

---@return boolean
---@param project ReaProject
---@param markerindex integer
function reaper.EditTempoTimeSigMarker(project, markerindex) end

---@return integer r_left
---@return integer r_top
---@return integer r_right
---@return integer r_bot
---@param r_left integer
---@param r_top integer
---@param r_right integer
---@param r_bot integer
function reaper.EnsureNotCompletelyOffscreen(r_left, r_top, r_right, r_bot) end

---@return string
---@param path string
---@param fileindex integer
function reaper.EnumerateFiles(path, fileindex) end

---@return string
---@param path string
---@param subdirindex integer
function reaper.EnumerateSubdirectories(path, subdirindex) end

---@return boolean retval
---@return string name
---@return string ident
---@param index integer
function reaper.EnumInstalledFX(index) end

---@return boolean retval
---@return string str
---@param mode integer
function reaper.EnumPitchShiftModes(mode) end

---@return string
---@param mode integer
---@param submode integer
function reaper.EnumPitchShiftSubModes(mode, submode) end

---@return integer retval
---@return boolean isrgn
---@return number pos
---@return number rgnend
---@return string name
---@return integer markrgnindexnumber
---@param idx integer
function reaper.EnumProjectMarkers(idx) end

---@return integer retval
---@return boolean isrgn
---@return number pos
---@return number rgnend
---@return string name
---@return integer markrgnindexnumber
---@param proj ReaProject
---@param idx integer
function reaper.EnumProjectMarkers2(proj, idx) end

---@return integer retval
---@return boolean isrgn
---@return number pos
---@return number rgnend
---@return string name
---@return integer markrgnindexnumber
---@return integer color
---@param proj ReaProject
---@param idx integer
function reaper.EnumProjectMarkers3(proj, idx) end

---@return ReaProject retval
---@return string|nil projfn
---@param idx integer
function reaper.EnumProjects(idx) end

---@return boolean retval
---@return string|nil key
---@return string|nil val
---@param proj ReaProject
---@param extname string
---@param idx integer
function reaper.EnumProjExtState(proj, extname, idx) end

---@return MediaTrack
---@param proj ReaProject
---@param regionindex integer
---@param rendertrack integer
function reaper.EnumRegionRenderMatrix(proj, regionindex, rendertrack) end

---@return string retval
---@return integer|nil type
---@return string|nil name
---@param idx integer
function reaper.EnumThemeColors(idx) end

---@return boolean retval
---@return string programName
---@param track integer
---@param programNumber integer
---@param programName string
function reaper.EnumTrackMIDIProgramNames(track, programNumber, programName) end

---@return boolean retval
---@return string programName
---@param proj ReaProject
---@param track MediaTrack
---@param programNumber integer
---@param programName string
function reaper.EnumTrackMIDIProgramNamesEx(proj, track, programNumber, programName) end

---@return integer retval
---@return number value
---@return number dVdS
---@return number ddVdS
---@return number dddVdS
---@param envelope TrackEnvelope
---@param time number
---@param samplerate number
---@param samplesRequested integer
function reaper.Envelope_Evaluate(envelope, time, samplerate, samplesRequested) end

---@return string buf
---@param env TrackEnvelope
---@param value number
function reaper.Envelope_FormatValue(env, value) end

---@return MediaItem_Take retval
---@return integer index
---@return integer index2
---@param env TrackEnvelope
function reaper.Envelope_GetParentTake(env) end

---@return MediaTrack retval
---@return integer index
---@return integer index2
---@param env TrackEnvelope
function reaper.Envelope_GetParentTrack(env) end

---@return boolean
---@param envelope TrackEnvelope
function reaper.Envelope_SortPoints(envelope) end

---@return boolean
---@param envelope TrackEnvelope
---@param autoitem_idx integer
function reaper.Envelope_SortPointsEx(envelope, autoitem_idx) end

---@return string
---@param cmdline string
---@param timeoutmsec integer
function reaper.ExecProcess(cmdline, timeoutmsec) end

---@return boolean
---@param path string
function reaper.file_exists(path) end

---@return integer
---@param project ReaProject
---@param time number
function reaper.FindTempoTimeSigMarker(project, time) end

---@return string buf
---@param tpos number
---@param buf string
function reaper.format_timestr(tpos, buf) end

---@return string buf
---@param tpos number
---@param buf string
---@param offset number
---@param modeoverride integer
function reaper.format_timestr_len(tpos, buf, offset, modeoverride) end

---@return string buf
---@param tpos number
---@param buf string
---@param modeoverride integer
function reaper.format_timestr_pos(tpos, buf, modeoverride) end

---@return string gGUID
---@param gGUID string
function reaper.genGuid(gGUID) end

---@return boolean retval
---@return string buf
---@param name string
function reaper.get_config_var_string(name) end

---@return string
function reaper.get_ini_file() end

---@return boolean retval
---@return string desc
---@param section KbdSectionInfo
---@param cmdID integer
---@param shortcutidx integer
function reaper.GetActionShortcutDesc(section, cmdID, shortcutidx) end

---@return MediaItem_Take
---@param item MediaItem
function reaper.GetActiveTake(item) end

---@return integer
---@param ignoreProject ReaProject
function reaper.GetAllProjectPlayStates(ignoreProject) end

---@return string
function reaper.GetAppVersion() end

---@return integer retval
---@return string sec
function reaper.GetArmedCommand() end

---@return number
---@param accessor AudioAccessor
function reaper.GetAudioAccessorEndTime(accessor) end

---@return string hashNeed128
---@param accessor AudioAccessor
---@param hashNeed128 string
function reaper.GetAudioAccessorHash(accessor, hashNeed128) end

---@return integer
---@param accessor AudioAccessor
---@param samplerate integer
---@param numchannels integer
---@param starttime_sec number
---@param numsamplesperchannel integer
---@param samplebuffer reaper.array
function reaper.GetAudioAccessorSamples(accessor, samplerate, numchannels, starttime_sec, numsamplesperchannel, samplebuffer) end

---@return number
---@param accessor AudioAccessor
function reaper.GetAudioAccessorStartTime(accessor) end

---@return boolean retval
---@return string desc
---@param attribute string
function reaper.GetAudioDeviceInfo(attribute) end

---@return integer
---@param ident_str string
function reaper.GetConfigWantsDock(ident_str) end

---@return ReaProject
function reaper.GetCurrentProjectInLoadSave() end

---@return integer
function reaper.GetCursorContext() end

---@return integer
---@param want_last_valid boolean
function reaper.GetCursorContext2(want_last_valid) end

---@return number
function reaper.GetCursorPosition() end

---@return number
---@param proj ReaProject
function reaper.GetCursorPositionEx(proj) end

---@return integer
---@param item MediaItem
function reaper.GetDisplayedMediaItemColor(item) end

---@return integer
---@param item MediaItem
---@param take MediaItem_Take
function reaper.GetDisplayedMediaItemColor2(item, take) end

---@return number
---@param env TrackEnvelope
---@param parmname string
function reaper.GetEnvelopeInfo_Value(env, parmname) end

---@return boolean retval
---@return string buf
---@param env TrackEnvelope
function reaper.GetEnvelopeName(env) end

---@return boolean retval
---@return number time
---@return number value
---@return integer shape
---@return number tension
---@return boolean selected
---@param envelope TrackEnvelope
---@param ptidx integer
function reaper.GetEnvelopePoint(envelope, ptidx) end

---@return integer
---@param envelope TrackEnvelope
---@param time number
function reaper.GetEnvelopePointByTime(envelope, time) end

---@return integer
---@param envelope TrackEnvelope
---@param autoitem_idx integer
---@param time number
function reaper.GetEnvelopePointByTimeEx(envelope, autoitem_idx, time) end

---@return boolean retval
---@return number time
---@return number value
---@return integer shape
---@return number tension
---@return boolean selected
---@param envelope TrackEnvelope
---@param autoitem_idx integer
---@param ptidx integer
function reaper.GetEnvelopePointEx(envelope, autoitem_idx, ptidx) end

---@return integer
---@param env TrackEnvelope
function reaper.GetEnvelopeScalingMode(env) end

---@return boolean retval
---@return string str
---@param env TrackEnvelope
---@param str string
---@param isundo boolean
function reaper.GetEnvelopeStateChunk(env, str, isundo) end

---@return integer
---@param env TrackEnvelope
function reaper.GetEnvelopeUIState(env) end

---@return string
function reaper.GetExePath() end

---@return string
---@param section string
---@param key string
function reaper.GetExtState(section, key) end

---@return integer retval
---@return integer tracknumber
---@return integer itemnumber
---@return integer fxnumber
function reaper.GetFocusedFX() end

---@return integer retval
---@return integer tracknumber
---@return integer itemnumber
---@return integer fxnumber
function reaper.GetFocusedFX2() end

---@return integer
---@param proj ReaProject
---@param pathidx integer
function reaper.GetFreeDiskSpaceForRecordPath(proj, pathidx) end

---@return TrackEnvelope
---@param track MediaTrack
---@param fxindex integer
---@param parameterindex integer
---@param create boolean
function reaper.GetFXEnvelope(track, fxindex, parameterindex, create) end

---@return integer
function reaper.GetGlobalAutomationOverride() end

---@return number
function reaper.GetHZoomLevel() end

---@return number
---@param input_id integer
function reaper.GetInputActivityLevel(input_id) end

---@return string
---@param channelIndex integer
function reaper.GetInputChannelName(channelIndex) end

---@return integer inputlatency
---@return integer outputLatency
function reaper.GetInputOutputLatency() end

---@return number
---@return PCM_source which_item
---@return integer flags
function reaper.GetItemEditingTime2() end

---@return MediaItem
---@return MediaItem_Take take
---@param screen_x integer
---@param screen_y integer
---@param allow_locked boolean
function reaper.GetItemFromPoint(screen_x, screen_y, allow_locked) end

---@return ReaProject
---@param item MediaItem
function reaper.GetItemProjectContext(item) end

---@return boolean retval
---@return string str
---@param item MediaItem
---@param str string
---@param isundo boolean
function reaper.GetItemStateChunk(item, str, isundo) end

---@return string
function reaper.GetLastColorThemeFile() end

---@return integer markeridx
---@return integer regionidx
---@param proj ReaProject
---@param time number
function reaper.GetLastMarkerAndCurRegion(proj, time) end

---@return boolean retval
---@return integer tracknumber
---@return integer fxnumber
---@return integer paramnumber
function reaper.GetLastTouchedFX() end

---@return MediaTrack
function reaper.GetLastTouchedTrack() end

---@return HWND
function reaper.GetMainHwnd() end

---@return integer
function reaper.GetMasterMuteSoloFlags() end

---@return MediaTrack
---@param proj ReaProject
function reaper.GetMasterTrack(proj) end

---@return integer
function reaper.GetMasterTrackVisibility() end

---@return integer
function reaper.GetMaxMidiInputs() end

---@return integer
function reaper.GetMaxMidiOutputs() end

---@return integer retval
---@return string buf
---@param mediaSource PCM_source
---@param identifier string
function reaper.GetMediaFileMetadata(mediaSource, identifier) end

---@return MediaItem
---@param proj ReaProject
---@param itemidx integer
function reaper.GetMediaItem(proj, itemidx) end

---@return MediaTrack
---@param item MediaItem
function reaper.GetMediaItem_Track(item) end

---@return number
---@param item MediaItem
---@param parmname string
function reaper.GetMediaItemInfo_Value(item, parmname) end

---@return integer
---@param item MediaItem
function reaper.GetMediaItemNumTakes(item) end

---@return MediaItem_Take
---@param item MediaItem
---@param tk integer
function reaper.GetMediaItemTake(item, tk) end

---@return MediaItem
---@param take MediaItem_Take
function reaper.GetMediaItemTake_Item(take) end

---@return integer
---@param take MediaItem_Take
---@param peakrate number
---@param starttime number
---@param numchannels integer
---@param numsamplesperchannel integer
---@param want_extra_type integer
---@param buf reaper.array
function reaper.GetMediaItemTake_Peaks(take, peakrate, starttime, numchannels, numsamplesperchannel, want_extra_type, buf) end

---@return PCM_source
---@param take MediaItem_Take
function reaper.GetMediaItemTake_Source(take) end

---@return MediaTrack
---@param take MediaItem_Take
function reaper.GetMediaItemTake_Track(take) end

---@return MediaItem_Take
---@param project ReaProject
---@param guidGUID string
function reaper.GetMediaItemTakeByGUID(project, guidGUID) end

---@return number
---@param take MediaItem_Take
---@param parmname string
function reaper.GetMediaItemTakeInfo_Value(take, parmname) end

---@return MediaTrack
---@param item MediaItem
function reaper.GetMediaItemTrack(item) end

---@return string filenamebuf
---@param source PCM_source
function reaper.GetMediaSourceFileName(source) end

---@return number retval
---@return boolean lengthIsQN
---@param source PCM_source
function reaper.GetMediaSourceLength(source) end

---@return integer
---@param source PCM_source
function reaper.GetMediaSourceNumChannels(source) end

---@return PCM_source
---@param src PCM_source
function reaper.GetMediaSourceParent(src) end

---@return integer
---@param source PCM_source
function reaper.GetMediaSourceSampleRate(source) end

---@return string typebuf
---@param source PCM_source
function reaper.GetMediaSourceType(source) end

---@return number
---@param tr MediaTrack
---@param parmname string
function reaper.GetMediaTrackInfo_Value(tr, parmname) end

---@return boolean retval
---@return string nameout
---@param dev integer
---@param nameout string
function reaper.GetMIDIInputName(dev, nameout) end

---@return boolean retval
---@return string nameout
---@param dev integer
---@param nameout string
function reaper.GetMIDIInputNameNoAlias(dev, nameout) end

---@return boolean retval
---@return string nameout
---@param dev integer
---@param nameout string
function reaper.GetMIDIOutputName(dev, nameout) end

---@return boolean retval
---@return string nameout
---@param dev integer
---@param nameout string
function reaper.GetMIDIOutputNameNoAlias(dev, nameout) end

---@return MediaTrack
function reaper.GetMixerScroll() end

---@return string action
---@param context string
---@param modifier_flag integer
function reaper.GetMouseModifier(context, modifier_flag) end

---@return integer x
---@return integer y
function reaper.GetMousePosition() end

---@return integer
function reaper.GetNumAudioInputs() end

---@return integer
function reaper.GetNumAudioOutputs() end

---@return integer
function reaper.GetNumMIDIInputs() end

---@return integer
function reaper.GetNumMIDIOutputs() end

---@return integer
---@param proj ReaProject
function reaper.GetNumRegionsOrMarkers(proj) end

---@return integer
---@param take MediaItem_Take
function reaper.GetNumTakeMarkers(take) end

---@return integer
function reaper.GetNumTracks() end

---@return string
function reaper.GetOS() end

---@return string
---@param channelIndex integer
function reaper.GetOutputChannelName(channelIndex) end

---@return number
function reaper.GetOutputLatency() end

---@return MediaTrack
---@param track MediaTrack
function reaper.GetParentTrack(track) end

---@return string buf
---@param fn string
function reaper.GetPeakFileName(fn) end

---@return string buf
---@param fn string
---@param buf string
---@param forWrite boolean
function reaper.GetPeakFileNameEx(fn, buf, forWrite) end

---@return string buf
---@param fn string
---@param buf string
---@param forWrite boolean
---@param peaksfileextension string
function reaper.GetPeakFileNameEx2(fn, buf, forWrite, peaksfileextension) end

---@return number
function reaper.GetPlayPosition() end

---@return number
function reaper.GetPlayPosition2() end

---@return number
---@param proj ReaProject
function reaper.GetPlayPosition2Ex(proj) end

---@return number
---@param proj ReaProject
function reaper.GetPlayPositionEx(proj) end

---@return integer
function reaper.GetPlayState() end

---@return integer
---@param proj ReaProject
function reaper.GetPlayStateEx(proj) end

---@return number
---@param proj ReaProject
function reaper.GetProjectLength(proj) end

---@return string buf
---@param proj ReaProject
function reaper.GetProjectName(proj) end

---@return string buf
function reaper.GetProjectPath() end

---@return string buf
---@param proj ReaProject
function reaper.GetProjectPathEx(proj) end

---@return integer
---@param proj ReaProject
function reaper.GetProjectStateChangeCount(proj) end

---@return number
---@param proj ReaProject
---@param rndframe boolean
function reaper.GetProjectTimeOffset(proj, rndframe) end

---@return number bpm
---@return number bpi
function reaper.GetProjectTimeSignature() end

---@return number bpm
---@return number bpi
---@param proj ReaProject
function reaper.GetProjectTimeSignature2(proj) end

---@return integer retval
---@return string val
---@param proj ReaProject
---@param extname string
---@param key string
function reaper.GetProjExtState(proj, extname, key) end

---@return ProjectMarker
---@param proj ReaProject
---@param index integer
---@param guidStr string
function reaper.GetRegionOrMarker(proj, index, guidStr) end

---@return number
---@param proj ReaProject
---@param regionOrMarker ProjectMarker
---@param parameterName string
function reaper.GetRegionOrMarkerInfo_Value(proj, regionOrMarker, parameterName) end

---@return string
function reaper.GetResourcePath() end

---@return TrackEnvelope
---@param proj ReaProject
function reaper.GetSelectedEnvelope(proj) end

---@return MediaItem
---@param proj ReaProject
---@param selitem integer
function reaper.GetSelectedMediaItem(proj, selitem) end

---@return MediaTrack
---@param proj ReaProject
---@param seltrackidx integer
function reaper.GetSelectedTrack(proj, seltrackidx) end

---@return MediaTrack
---@param proj ReaProject
---@param seltrackidx integer
---@param wantmaster boolean
function reaper.GetSelectedTrack2(proj, seltrackidx, wantmaster) end

---@return TrackEnvelope
---@param proj ReaProject
function reaper.GetSelectedTrackEnvelope(proj) end

---@return number start_time
---@return number end_time
---@param proj ReaProject
---@param isSet boolean
---@param screen_x_start integer
---@param screen_x_end integer
---@param start_time number
---@param end_time number
function reaper.GetSet_ArrangeView2(proj, isSet, screen_x_start, screen_x_end, start_time, end_time) end

---@return number start
---@return number end_
---@param isSet boolean
---@param isLoop boolean
---@param start number
---@param end_ number
---@param allowautoseek boolean
function reaper.GetSet_LoopTimeRange(isSet, isLoop, start, end_, allowautoseek) end

---@return number start
---@return number end_
---@param proj ReaProject
---@param isSet boolean
---@param isLoop boolean
---@param start number
---@param end_ number
---@param allowautoseek boolean
function reaper.GetSet_LoopTimeRange2(proj, isSet, isLoop, start, end_, allowautoseek) end

---@return number
---@param env TrackEnvelope
---@param autoitem_idx integer
---@param desc string
---@param value number
---@param is_set boolean
function reaper.GetSetAutomationItemInfo(env, autoitem_idx, desc, value, is_set) end

---@return boolean retval
---@return string valuestrNeedBig
---@param env TrackEnvelope
---@param autoitem_idx integer
---@param desc string
---@param valuestrNeedBig string
---@param is_set boolean
function reaper.GetSetAutomationItemInfo_String(env, autoitem_idx, desc, valuestrNeedBig, is_set) end

---@return boolean retval
---@return string stringNeedBig
---@param env TrackEnvelope
---@param parmname string
---@param stringNeedBig string
---@param setNewValue boolean
function reaper.GetSetEnvelopeInfo_String(env, parmname, stringNeedBig, setNewValue) end

---@return boolean retval
---@return string str
---@param env TrackEnvelope
---@param str string
function reaper.GetSetEnvelopeState(env, str) end

---@return boolean retval
---@return string str
---@param env TrackEnvelope
---@param str string
---@param isundo boolean
function reaper.GetSetEnvelopeState2(env, str, isundo) end

---@return boolean retval
---@return string str
---@param item MediaItem
---@param str string
function reaper.GetSetItemState(item, str) end

---@return boolean retval
---@return string str
---@param item MediaItem
---@param str string
---@param isundo boolean
function reaper.GetSetItemState2(item, str, isundo) end

---@return boolean retval
---@return string stringNeedBig
---@param item MediaItem
---@param parmname string
---@param stringNeedBig string
---@param setNewValue boolean
function reaper.GetSetMediaItemInfo_String(item, parmname, stringNeedBig, setNewValue) end

---@return boolean retval
---@return string stringNeedBig
---@param tk MediaItem_Take
---@param parmname string
---@param stringNeedBig string
---@param setNewValue boolean
function reaper.GetSetMediaItemTakeInfo_String(tk, parmname, stringNeedBig, setNewValue) end

---@return boolean retval
---@return string stringNeedBig
---@param tr MediaTrack
---@param parmname string
---@param stringNeedBig string
---@param setNewValue boolean
function reaper.GetSetMediaTrackInfo_String(tr, parmname, stringNeedBig, setNewValue) end

---@return string author
---@param proj ReaProject
---@param set boolean
---@param author string
function reaper.GetSetProjectAuthor(proj, set, author) end

---@return integer retval
---@return number|nil division
---@return integer|nil swingmode
---@return number|nil swingamt
---@param project ReaProject
---@param set boolean
---@param division? number
---@param swingmode? integer
---@param swingamt? number
function reaper.GetSetProjectGrid(project, set, division, swingmode, swingamt) end

---@return number
---@param project ReaProject
---@param desc string
---@param value number
---@param is_set boolean
function reaper.GetSetProjectInfo(project, desc, value, is_set) end

---@return boolean retval
---@return string valuestrNeedBig
---@param project ReaProject
---@param desc string
---@param valuestrNeedBig string
---@param is_set boolean
function reaper.GetSetProjectInfo_String(project, desc, valuestrNeedBig, is_set) end

---@return string notes
---@param proj ReaProject
---@param set boolean
---@param notes string
function reaper.GetSetProjectNotes(proj, set, notes) end

---@return boolean retval
---@return string stringNeedBig
---@param proj ReaProject
---@param regionOrMarker ProjectMarker
---@param parameterName string
---@param stringNeedBig string
---@param setNewValue boolean
function reaper.GetSetRegionOrMarkerInfo_String(proj, regionOrMarker, parameterName, stringNeedBig, setNewValue) end

---@return integer
---@param val integer
function reaper.GetSetRepeat(val) end

---@return integer
---@param proj ReaProject
---@param val integer
function reaper.GetSetRepeatEx(proj, val) end

---@return number
---@param project ReaProject
---@param point_index integer
---@param beatbase number
---@param is_set boolean
function reaper.GetSetTempoTimeSigMarkerBasis(project, point_index, beatbase, is_set) end

---@return integer
---@param project ReaProject
---@param point_index integer
---@param flag integer
---@param is_set boolean
function reaper.GetSetTempoTimeSigMarkerFlag(project, point_index, flag, is_set) end

---@return integer
---@param tr MediaTrack
---@param groupname string
---@param setmask integer
---@param setvalue integer
function reaper.GetSetTrackGroupMembership(tr, groupname, setmask, setvalue) end

---@return integer
---@param tr MediaTrack
---@param groupname string
---@param offset integer
---@param setmask integer
---@param setvalue integer
function reaper.GetSetTrackGroupMembershipEx(tr, groupname, offset, setmask, setvalue) end

---@return integer
---@param tr MediaTrack
---@param groupname string
---@param setmask integer
---@param setvalue integer
function reaper.GetSetTrackGroupMembershipHigh(tr, groupname, setmask, setvalue) end

---@return boolean retval
---@return string stringNeedBig
---@param tr MediaTrack
---@param category integer
---@param sendidx integer
---@param parmname string
---@param stringNeedBig string
---@param setNewValue boolean
function reaper.GetSetTrackSendInfo_String(tr, category, sendidx, parmname, stringNeedBig, setNewValue) end

---@return boolean retval
---@return string str
---@param track MediaTrack
---@param str string
function reaper.GetSetTrackState(track, str) end

---@return boolean retval
---@return string str
---@param track MediaTrack
---@param str string
---@param isundo boolean
function reaper.GetSetTrackState2(track, str, isundo) end

---@return ReaProject
---@param src PCM_source
function reaper.GetSubProjectFromSource(src) end

---@return MediaItem_Take
---@param item MediaItem
---@param takeidx integer
function reaper.GetTake(item, takeidx) end

---@return TrackEnvelope
---@param take MediaItem_Take
---@param envidx integer
function reaper.GetTakeEnvelope(take, envidx) end

---@return TrackEnvelope
---@param take MediaItem_Take
---@param envname string
function reaper.GetTakeEnvelopeByName(take, envname) end

---@return number retval
---@return string name
---@return integer|nil color
---@param take MediaItem_Take
---@param idx integer
function reaper.GetTakeMarker(take, idx) end

---@return number
---@param take MediaItem_Take
---@param idx integer
---@param attribute string
function reaper.GetTakeMarkerInfo(take, idx, attribute) end

---@return string
---@param take MediaItem_Take
function reaper.GetTakeName(take) end

---@return integer
---@param take MediaItem_Take
function reaper.GetTakeNumStretchMarkers(take) end

---@return integer retval
---@return number pos
---@return number|nil srcpos
---@param take MediaItem_Take
---@param idx integer
function reaper.GetTakeStretchMarker(take, idx) end

---@return number
---@param take MediaItem_Take
---@param idx integer
function reaper.GetTakeStretchMarkerSlope(take, idx) end

---@return boolean retval
---@return integer fxindex
---@return integer parmidx
---@param project ReaProject
---@param track MediaTrack
---@param index integer
function reaper.GetTCPFXParm(project, track, index) end

---@return boolean retval
---@return number rate
---@return number targetlen
---@param source PCM_source
---@param srcscale number
---@param position number
---@param mult number
function reaper.GetTempoMatchPlayRate(source, srcscale, position, mult) end

---@return boolean retval
---@return number timepos
---@return integer measurepos
---@return number beatpos
---@return number bpm
---@return integer timesig_num
---@return integer timesig_denom
---@return boolean lineartempo
---@param proj ReaProject
---@param ptidx integer
function reaper.GetTempoTimeSigMarker(proj, ptidx) end

---@return integer
---@param ini_key string
---@param flags integer
function reaper.GetThemeColor(ini_key, flags) end

---@return MediaTrack retval
---@return string info
---@param screen_x integer
---@param screen_y integer
function reaper.GetThingFromPoint(screen_x, screen_y) end

---@return integer
---@param command_id integer
function reaper.GetToggleCommandState(command_id) end

---@return integer
---@param section_id integer
---@param command_id integer
function reaper.GetToggleCommandStateEx(section_id, command_id) end

---@return HWND
function reaper.GetTooltipWindow() end

---@return boolean retval
---@return integer trackidx
---@return integer itemidx
---@return integer takeidx
---@return integer fxidx
---@return integer parm
---@param mode integer
function reaper.GetTouchedOrFocusedFX(mode) end

---@return MediaTrack
---@param proj ReaProject
---@param trackidx integer
function reaper.GetTrack(proj, trackidx) end

---@return integer
---@param tr MediaTrack
function reaper.GetTrackAutomationMode(tr) end

---@return integer
---@param track MediaTrack
function reaper.GetTrackColor(track) end

---@return integer
---@param track MediaTrack
function reaper.GetTrackDepth(track) end

---@return TrackEnvelope
---@param track MediaTrack
---@param envidx integer
function reaper.GetTrackEnvelope(track, envidx) end

---@return TrackEnvelope
---@param tr MediaTrack
---@param cfgchunkname_or_guid string
function reaper.GetTrackEnvelopeByChunkName(tr, cfgchunkname_or_guid) end

---@return TrackEnvelope
---@param track MediaTrack
---@param envname string
function reaper.GetTrackEnvelopeByName(track, envname) end

---@return MediaTrack retval
---@return integer|nil info
---@param screen_x integer
---@param screen_y integer
function reaper.GetTrackFromPoint(screen_x, screen_y) end

---@return string GUID
---@param tr MediaTrack
function reaper.GetTrackGUID(tr) end

---@return MediaItem
---@param tr MediaTrack
---@param itemidx integer
function reaper.GetTrackMediaItem(tr, itemidx) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param flag integer
function reaper.GetTrackMIDILyrics(track, flag) end

---@return string
---@param track integer
---@param pitch integer
---@param chan integer
function reaper.GetTrackMIDINoteName(track, pitch, chan) end

---@return string
---@param proj ReaProject
---@param track MediaTrack
---@param pitch integer
---@param chan integer
function reaper.GetTrackMIDINoteNameEx(proj, track, pitch, chan) end

---@return integer note_lo
---@return integer note_hi
---@param proj ReaProject
---@param track MediaTrack
function reaper.GetTrackMIDINoteRange(proj, track) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
function reaper.GetTrackName(track) end

---@return integer
---@param tr MediaTrack
function reaper.GetTrackNumMediaItems(tr) end

---@return integer
---@param tr MediaTrack
---@param category integer
function reaper.GetTrackNumSends(tr, category) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param recv_index integer
function reaper.GetTrackReceiveName(track, recv_index) end

---@return boolean retval
---@return boolean mute
---@param track MediaTrack
---@param recv_index integer
function reaper.GetTrackReceiveUIMute(track, recv_index) end

---@return boolean retval
---@return number volume
---@return number pan
---@param track MediaTrack
---@param recv_index integer
function reaper.GetTrackReceiveUIVolPan(track, recv_index) end

---@return number
---@param tr MediaTrack
---@param category integer
---@param sendidx integer
---@param parmname string
function reaper.GetTrackSendInfo_Value(tr, category, sendidx, parmname) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param send_index integer
function reaper.GetTrackSendName(track, send_index) end

---@return boolean retval
---@return boolean mute
---@param track MediaTrack
---@param send_index integer
function reaper.GetTrackSendUIMute(track, send_index) end

---@return boolean retval
---@return number volume
---@return number pan
---@param track MediaTrack
---@param send_index integer
function reaper.GetTrackSendUIVolPan(track, send_index) end

---@return string retval
---@return integer flags
---@param track MediaTrack
function reaper.GetTrackState(track) end

---@return boolean retval
---@return string str
---@param track MediaTrack
---@param str string
---@param isundo boolean
function reaper.GetTrackStateChunk(track, str, isundo) end

---@return boolean retval
---@return boolean mute
---@param track MediaTrack
function reaper.GetTrackUIMute(track) end

---@return boolean retval
---@return number pan1
---@return number pan2
---@return integer panmode
---@param track MediaTrack
function reaper.GetTrackUIPan(track) end

---@return boolean retval
---@return number volume
---@return number pan
---@param track MediaTrack
function reaper.GetTrackUIVolPan(track) end

---@return integer audio_xrun
---@return integer media_xrun
---@return integer curtime
function reaper.GetUnderrunTime() end

---@return boolean retval
---@return string fn
---@param mode integer
---@param caption string
---@param initial_file_or_path string
---@param extension_list string
function reaper.GetUserFileName(mode, caption, initial_file_or_path, extension_list) end

---@return boolean retval
---@return string filenameNeed4096
---@param filenameNeed4096 string
---@param title string
---@param defext string
function reaper.GetUserFileNameForRead(filenameNeed4096, title, defext) end

---@return boolean retval
---@return string retvals_csv
---@param title string
---@param num_inputs integer
---@param captions_csv string
---@param retvals_csv string
function reaper.GetUserInputs(title, num_inputs, captions_csv, retvals_csv) end

---@param proj ReaProject
---@param marker_index integer
---@param use_timeline_order boolean
function reaper.GoToMarker(proj, marker_index, use_timeline_order) end

---@param proj ReaProject
---@param region_index integer
---@param use_timeline_order boolean
function reaper.GoToRegion(proj, region_index, use_timeline_order) end

---@return integer retval
---@return integer color
---@param hwnd HWND
function reaper.GR_SelectColor(hwnd) end

---@return integer
---@param t integer
function reaper.GSC_mainwnd(t) end

---@return string destNeed64
---@param gGUID string
---@param destNeed64 string
function reaper.guidToString(gGUID, destNeed64) end

---@return boolean
---@param section string
---@param key string
function reaper.HasExtState(section, key) end

---@return string
---@param track integer
function reaper.HasTrackMIDIPrograms(track) end

---@return string
---@param proj ReaProject
---@param track MediaTrack
function reaper.HasTrackMIDIProgramsEx(proj, track) end

---@param helpstring string
---@param is_temporary_help boolean
function reaper.Help_Set(helpstring, is_temporary_help) end

---@return string out
---@param in_ string
---@param out string
function reaper.image_resolve_fn(in_, out) end

---@return integer
---@param env TrackEnvelope
---@param pool_id integer
---@param position number
---@param length number
function reaper.InsertAutomationItem(env, pool_id, position, length) end

---@return boolean
---@param envelope TrackEnvelope
---@param time number
---@param value number
---@param shape integer
---@param tension number
---@param selected boolean
---@param noSortIn? boolean
function reaper.InsertEnvelopePoint(envelope, time, value, shape, tension, selected, noSortIn) end

---@return boolean
---@param envelope TrackEnvelope
---@param autoitem_idx integer
---@param time number
---@param value number
---@param shape integer
---@param tension number
---@param selected boolean
---@param noSortIn? boolean
function reaper.InsertEnvelopePointEx(envelope, autoitem_idx, time, value, shape, tension, selected, noSortIn) end

---@return integer
---@param file string
---@param mode integer
function reaper.InsertMedia(file, mode) end

---@return integer
---@param file string
---@param mode integer
---@param startpct number
---@param endpct number
---@param pitchshift number
function reaper.InsertMediaSection(file, mode, startpct, endpct, pitchshift) end

---@param idx integer
---@param wantDefaults boolean
function reaper.InsertTrackAtIndex(idx, wantDefaults) end

---@param proj ReaProject
---@param idx integer
---@param flags integer
function reaper.InsertTrackInProject(proj, idx, flags) end

---@return boolean
function reaper.IsDarkMode() end

---@return boolean
---@param ext string
---@param wantOthers boolean
function reaper.IsMediaExtension(ext, wantOthers) end

---@return boolean
---@param item MediaItem
function reaper.IsMediaItemSelected(item) end

---@return integer
---@param proj ReaProject
function reaper.IsProjectDirty(proj) end

---@return boolean
---@param track MediaTrack
function reaper.IsTrackSelected(track) end

---@return boolean
---@param track MediaTrack
---@param mixer boolean
function reaper.IsTrackVisible(track, mixer) end

---@return joystick_device
---@param guidGUID string
function reaper.joystick_create(guidGUID) end

---@param device joystick_device
function reaper.joystick_destroy(device) end

---@return string retval
---@return string|nil namestr
---@param index integer
function reaper.joystick_enum(index) end

---@return number
---@param dev joystick_device
---@param axis integer
function reaper.joystick_getaxis(dev, axis) end

---@return integer
---@param dev joystick_device
function reaper.joystick_getbuttonmask(dev) end

---@return integer retval
---@return integer|nil axes
---@return integer|nil povs
---@param dev joystick_device
function reaper.joystick_getinfo(dev) end

---@return number
---@param dev joystick_device
---@param pov integer
function reaper.joystick_getpov(dev, pov) end

---@return boolean
---@param dev joystick_device
function reaper.joystick_update(dev) end

---@return integer retval
---@return string name
---@param section KbdSectionInfo
---@param idx integer
function reaper.kbd_enumerateActions(section, idx) end

---@return string
---@param cmd integer
---@param section KbdSectionInfo
function reaper.kbd_getTextFromCmd(cmd, section) end

---@return boolean retval
---@return integer pX1
---@return integer pY1
---@return integer pX2
---@return integer pY2
---@param pX1 integer
---@param pY1 integer
---@param pX2 integer
---@param pY2 integer
---@param xLo integer
---@param yLo integer
---@param xHi integer
---@param yHi integer
function reaper.LICE_ClipLine(pX1, pY1, pX2, pY2, xLo, yLo, xHi, yHi) end

---@return string
---@param src_string string
---@param section string
---@param flags integer
function reaper.LocalizeString(src_string, section, flags) end

---@return boolean
---@param project ReaProject
---@param direction integer
function reaper.Loop_OnArrow(project, direction) end

---@param command integer
---@param flag integer
function reaper.Main_OnCommand(command, flag) end

---@param command integer
---@param flag integer
---@param proj ReaProject
function reaper.Main_OnCommandEx(command, flag, proj) end

---@param name string
function reaper.Main_openProject(name) end

---@param proj ReaProject
---@param forceSaveAsIn boolean
function reaper.Main_SaveProject(proj, forceSaveAsIn) end

---@param proj ReaProject
---@param filename string
---@param options integer
function reaper.Main_SaveProjectEx(proj, filename, options) end

---@param ignoremask integer
function reaper.Main_UpdateLoopInfo(ignoremask) end

---@param proj ReaProject
function reaper.MarkProjectDirty(proj) end

---@param track MediaTrack
---@param item MediaItem
function reaper.MarkTrackItemsDirty(track, item) end

---@return number
---@param project ReaProject
function reaper.Master_GetPlayRate(project) end

---@return number
---@param time_s number
---@param proj ReaProject
function reaper.Master_GetPlayRateAtTime(time_s, proj) end

---@return number
function reaper.Master_GetTempo() end

---@return number
---@param playrate number
---@param isnormalized boolean
function reaper.Master_NormalizePlayRate(playrate, isnormalized) end

---@return number
---@param bpm number
---@param isnormalized boolean
function reaper.Master_NormalizeTempo(bpm, isnormalized) end

---@return integer
---@param msg string
---@param title string
---@param type integer
function reaper.MB(msg, title, type) end

---@return boolean retval
---@return string filename
---@return integer filemode
---@return number selstart
---@return number selend
---@return number pitchshift
---@return number voladj
---@return number rateadj
---@return number sourcebpm
---@return string extrainfo
function reaper.MediaExplorerGetLastPlayedFileInfo() end

---@return integer
---@param item MediaItem
---@param track MediaTrack
function reaper.MediaItemDescendsFromTrack(item, track) end

---@return boolean retval
---@return string hash
---@param menuname string
---@param flag integer
function reaper.Menu_GetHash(menuname, flag) end

---@return integer retval
---@return integer notecnt
---@return integer ccevtcnt
---@return integer textsyxevtcnt
---@param take MediaItem_Take
function reaper.MIDI_CountEvts(take) end

---@return boolean
---@param take MediaItem_Take
---@param ccidx integer
function reaper.MIDI_DeleteCC(take, ccidx) end

---@return boolean
---@param take MediaItem_Take
---@param evtidx integer
function reaper.MIDI_DeleteEvt(take, evtidx) end

---@return boolean
---@param take MediaItem_Take
---@param noteidx integer
function reaper.MIDI_DeleteNote(take, noteidx) end

---@return boolean
---@param take MediaItem_Take
---@param textsyxevtidx integer
function reaper.MIDI_DeleteTextSysexEvt(take, textsyxevtidx) end

---@param take MediaItem_Take
function reaper.MIDI_DisableSort(take) end

---@return integer
---@param take MediaItem_Take
---@param ccidx integer
function reaper.MIDI_EnumSelCC(take, ccidx) end

---@return integer
---@param take MediaItem_Take
---@param evtidx integer
function reaper.MIDI_EnumSelEvts(take, evtidx) end

---@return integer
---@param take MediaItem_Take
---@param noteidx integer
function reaper.MIDI_EnumSelNotes(take, noteidx) end

---@return integer
---@param take MediaItem_Take
---@param textsyxidx integer
function reaper.MIDI_EnumSelTextSysexEvts(take, textsyxidx) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
function reaper.MIDI_GetAllEvts(take) end

---@return boolean retval
---@return boolean selected
---@return boolean muted
---@return number ppqpos
---@return integer chanmsg
---@return integer chan
---@return integer msg2
---@return integer msg3
---@param take MediaItem_Take
---@param ccidx integer
function reaper.MIDI_GetCC(take, ccidx) end

---@return boolean retval
---@return integer shape
---@return number beztension
---@param take MediaItem_Take
---@param ccidx integer
function reaper.MIDI_GetCCShape(take, ccidx) end

---@return boolean retval
---@return boolean selected
---@return boolean muted
---@return number ppqpos
---@return string msg
---@param take MediaItem_Take
---@param evtidx integer
function reaper.MIDI_GetEvt(take, evtidx) end

---@return number retval
---@return number|nil swing
---@return number|nil noteLen
---@param take MediaItem_Take
function reaper.MIDI_GetGrid(take) end

---@return boolean retval
---@return string hash
---@param take MediaItem_Take
---@param notesonly boolean
function reaper.MIDI_GetHash(take, notesonly) end

---@return boolean retval
---@return boolean selected
---@return boolean muted
---@return number startppqpos
---@return number endppqpos
---@return integer chan
---@return integer pitch
---@return integer vel
---@param take MediaItem_Take
---@param noteidx integer
function reaper.MIDI_GetNote(take, noteidx) end

---@return number
---@param take MediaItem_Take
---@param ppqpos number
function reaper.MIDI_GetPPQPos_EndOfMeasure(take, ppqpos) end

---@return number
---@param take MediaItem_Take
---@param ppqpos number
function reaper.MIDI_GetPPQPos_StartOfMeasure(take, ppqpos) end

---@return number
---@param take MediaItem_Take
---@param projqn number
function reaper.MIDI_GetPPQPosFromProjQN(take, projqn) end

---@return number
---@param take MediaItem_Take
---@param projtime number
function reaper.MIDI_GetPPQPosFromProjTime(take, projtime) end

---@return number
---@param take MediaItem_Take
---@param ppqpos number
function reaper.MIDI_GetProjQNFromPPQPos(take, ppqpos) end

---@return number
---@param take MediaItem_Take
---@param ppqpos number
function reaper.MIDI_GetProjTimeFromPPQPos(take, ppqpos) end

---@return integer retval
---@return string buf
---@return integer ts
---@return integer devIdx
---@return number projPos
---@return integer projLoopCnt
---@param idx integer
function reaper.MIDI_GetRecentInputEvent(idx) end

---@return boolean retval
---@return integer root
---@return integer scale
---@return string name
---@param take MediaItem_Take
function reaper.MIDI_GetScale(take) end

---@return boolean retval
---@return boolean|nil selected
---@return boolean|nil muted
---@return number|nil ppqpos
---@return integer|nil type
---@return string|nil msg
---@param take MediaItem_Take
---@param textsyxevtidx integer
---@param selected? boolean
---@param muted? boolean
---@param ppqpos? number
---@param type? integer
---@param msg? string
function reaper.MIDI_GetTextSysexEvt(take, textsyxevtidx, selected, muted, ppqpos, type, msg) end

---@return boolean retval
---@return string hash
---@param track MediaTrack
---@param notesonly boolean
function reaper.MIDI_GetTrackHash(track, notesonly) end

---@param force_reinit_input integer
---@param force_reinit_output integer
function reaper.midi_init(force_reinit_input, force_reinit_output) end

---@return boolean
---@param take MediaItem_Take
---@param selected boolean
---@param muted boolean
---@param ppqpos number
---@param chanmsg integer
---@param chan integer
---@param msg2 integer
---@param msg3 integer
function reaper.MIDI_InsertCC(take, selected, muted, ppqpos, chanmsg, chan, msg2, msg3) end

---@return boolean
---@param take MediaItem_Take
---@param selected boolean
---@param muted boolean
---@param ppqpos number
---@param bytestr string
function reaper.MIDI_InsertEvt(take, selected, muted, ppqpos, bytestr) end

---@return boolean
---@param take MediaItem_Take
---@param selected boolean
---@param muted boolean
---@param startppqpos number
---@param endppqpos number
---@param chan integer
---@param pitch integer
---@param vel integer
---@param noSortIn? boolean
function reaper.MIDI_InsertNote(take, selected, muted, startppqpos, endppqpos, chan, pitch, vel, noSortIn) end

---@return boolean
---@param take MediaItem_Take
---@param selected boolean
---@param muted boolean
---@param ppqpos number
---@param type integer
---@param bytestr string
function reaper.MIDI_InsertTextSysexEvt(take, selected, muted, ppqpos, type, bytestr) end

---@param tk MediaItem_Take
function reaper.MIDI_RefreshEditors(tk) end

function reaper.midi_reinit() end

---@param take MediaItem_Take
---@param select boolean
function reaper.MIDI_SelectAll(take, select) end

---@return boolean
---@param take MediaItem_Take
---@param buf string
function reaper.MIDI_SetAllEvts(take, buf) end

---@return boolean
---@param take MediaItem_Take
---@param ccidx integer
---@param selectedIn? boolean
---@param mutedIn? boolean
---@param ppqposIn? number
---@param chanmsgIn? integer
---@param chanIn? integer
---@param msg2In? integer
---@param msg3In? integer
---@param noSortIn? boolean
function reaper.MIDI_SetCC(take, ccidx, selectedIn, mutedIn, ppqposIn, chanmsgIn, chanIn, msg2In, msg3In, noSortIn) end

---@return boolean
---@param take MediaItem_Take
---@param ccidx integer
---@param shape integer
---@param beztension number
---@param noSortIn? boolean
function reaper.MIDI_SetCCShape(take, ccidx, shape, beztension, noSortIn) end

---@return boolean
---@param take MediaItem_Take
---@param evtidx integer
---@param selectedIn? boolean
---@param mutedIn? boolean
---@param ppqposIn? number
---@param msg? string
---@param noSortIn? boolean
function reaper.MIDI_SetEvt(take, evtidx, selectedIn, mutedIn, ppqposIn, msg, noSortIn) end

---@return boolean
---@param item MediaItem
---@param startQN number
---@param endQN number
function reaper.MIDI_SetItemExtents(item, startQN, endQN) end

---@return boolean
---@param take MediaItem_Take
---@param noteidx integer
---@param selectedIn? boolean
---@param mutedIn? boolean
---@param startppqposIn? number
---@param endppqposIn? number
---@param chanIn? integer
---@param pitchIn? integer
---@param velIn? integer
---@param noSortIn? boolean
function reaper.MIDI_SetNote(take, noteidx, selectedIn, mutedIn, startppqposIn, endppqposIn, chanIn, pitchIn, velIn, noSortIn) end

---@return boolean
---@param take MediaItem_Take
---@param textsyxevtidx integer
---@param selectedIn? boolean
---@param mutedIn? boolean
---@param ppqposIn? number
---@param typeIn? integer
---@param msg? string
---@param noSortIn? boolean
function reaper.MIDI_SetTextSysexEvt(take, textsyxevtidx, selectedIn, mutedIn, ppqposIn, typeIn, msg, noSortIn) end

---@param take MediaItem_Take
function reaper.MIDI_Sort(take) end

---@return MediaItem_Take
---@param midieditor HWND
---@param takeindex integer
---@param editable_only boolean
function reaper.MIDIEditor_EnumTakes(midieditor, takeindex, editable_only) end

---@return HWND
function reaper.MIDIEditor_GetActive() end

---@return integer
---@param midieditor HWND
function reaper.MIDIEditor_GetMode(midieditor) end

---@return integer
---@param midieditor HWND
---@param setting_desc string
function reaper.MIDIEditor_GetSetting_int(midieditor, setting_desc) end

---@return boolean retval
---@return string buf
---@param midieditor HWND
---@param setting_desc string
function reaper.MIDIEditor_GetSetting_str(midieditor, setting_desc) end

---@return MediaItem_Take
---@param midieditor HWND
function reaper.MIDIEditor_GetTake(midieditor) end

---@return boolean
---@param command_id integer
---@param islistviewcommand boolean
function reaper.MIDIEditor_LastFocused_OnCommand(command_id, islistviewcommand) end

---@return boolean
---@param midieditor HWND
---@param command_id integer
function reaper.MIDIEditor_OnCommand(midieditor, command_id) end

---@return boolean
---@param midieditor HWND
---@param setting_desc string
---@param setting integer
function reaper.MIDIEditor_SetSetting_int(midieditor, setting_desc, setting) end

---@return integer pitchwheelrange
---@return integer flags
---@param track MediaTrack
---@param pitchwheelrange integer
---@param flags integer
---@param is_set boolean
function reaper.MIDIEditorFlagsForTrack(track, pitchwheelrange, flags, is_set) end

---@return string strNeed64
---@param strNeed64 string
---@param pan number
function reaper.mkpanstr(strNeed64, pan) end

---@return string strNeed64
---@param strNeed64 string
---@param vol number
---@param pan number
function reaper.mkvolpanstr(strNeed64, vol, pan) end

---@return string strNeed64
---@param strNeed64 string
---@param vol number
function reaper.mkvolstr(strNeed64, vol) end

---@param adjamt number
---@param dosel boolean
function reaper.MoveEditCursor(adjamt, dosel) end

---@return boolean
---@param item MediaItem
---@param desttr MediaTrack
function reaper.MoveMediaItemToTrack(item, desttr) end

---@param mute boolean
function reaper.MuteAllTracks(mute) end

---@param r_left integer
---@param r_top integer
---@param r_right integer
---@param r_bot integer
---@param sr_left integer
---@param sr_top integer
---@param sr_right integer
---@param sr_bot integer
---@param wantWorkArea boolean
function reaper.my_getViewport(r_left, r_top, r_right, r_bot, sr_left, sr_top, sr_right, sr_bot, wantWorkArea) end

---@return integer
---@param command_name string
function reaper.NamedCommandLookup(command_name) end

function reaper.OnPauseButton() end

---@param proj ReaProject
function reaper.OnPauseButtonEx(proj) end

function reaper.OnPlayButton() end

---@param proj ReaProject
function reaper.OnPlayButtonEx(proj) end

function reaper.OnStopButton() end

---@param proj ReaProject
function reaper.OnStopButtonEx(proj) end

---@return boolean
---@param fn string
function reaper.OpenColorThemeFile(fn) end

---@return HWND
---@param mediafn string
---@param play boolean
function reaper.OpenMediaExplorer(mediafn, play) end

---@param message string
---@param valueIn? number
function reaper.OscLocalMessageToHost(message, valueIn) end

---@return number
---@param buf string
function reaper.parse_timestr(buf) end

---@return number
---@param buf string
---@param offset number
---@param modeoverride integer
function reaper.parse_timestr_len(buf, offset, modeoverride) end

---@return number
---@param buf string
---@param modeoverride integer
function reaper.parse_timestr_pos(buf, modeoverride) end

---@return number
---@param str string
function reaper.parsepanstr(str) end

---@return integer retval
---@return string descstr
---@param idx integer
function reaper.PCM_Sink_Enum(idx) end

---@return string
---@param data string
function reaper.PCM_Sink_GetExtension(data) end

---@return HWND
---@param cfg string
---@param hwndParent HWND
function reaper.PCM_Sink_ShowConfig(cfg, hwndParent) end

---@return integer
---@param src PCM_source
---@param mode integer
function reaper.PCM_Source_BuildPeaks(src, mode) end

---@return PCM_source
---@param filename string
function reaper.PCM_Source_CreateFromFile(filename) end

---@return PCM_source
---@param filename string
---@param forcenoMidiImp boolean
function reaper.PCM_Source_CreateFromFileEx(filename, forcenoMidiImp) end

---@return PCM_source
---@param sourcetype string
function reaper.PCM_Source_CreateFromType(sourcetype) end

---@param src PCM_source
function reaper.PCM_Source_Destroy(src) end

---@return integer
---@param src PCM_source
---@param peakrate number
---@param starttime number
---@param numchannels integer
---@param numsamplesperchannel integer
---@param want_extra_type integer
---@param buf reaper.array
function reaper.PCM_Source_GetPeaks(src, peakrate, starttime, numchannels, numsamplesperchannel, want_extra_type, buf) end

---@return boolean retval
---@return number offs
---@return number len
---@return boolean rev
---@param src PCM_source
function reaper.PCM_Source_GetSectionInfo(src) end

---@param amt integer
function reaper.PluginWantsAlwaysRunFx(amt) end

---@param prevent_count integer
function reaper.PreventUIRefresh(prevent_count) end

---@return integer
---@param session_mode integer
---@param init_id integer
---@param section_id integer
function reaper.PromptForAction(session_mode, init_id, section_id) end

---@param errmsg string
function reaper.ReaScriptError(errmsg) end

---@return integer
---@param path string
---@param ignored integer
function reaper.RecursiveCreateDirectory(path, ignored) end

---@return integer
---@param flags integer
function reaper.reduce_open_files(flags) end

---@param command_id integer
function reaper.RefreshToolbar(command_id) end

---@param section_id integer
---@param command_id integer
function reaper.RefreshToolbar2(section_id, command_id) end

---@return string out
---@param in_ string
---@param out string
function reaper.relative_fn(in_, out) end

---@return boolean
---@param tr MediaTrack
---@param category integer
---@param sendidx integer
function reaper.RemoveTrackSend(tr, category, sendidx) end

---@return boolean
---@param source_filename string
---@param target_filename string
---@param start_percent number
---@param end_percent number
---@param playrate number
function reaper.RenderFileSection(source_filename, target_filename, start_percent, end_percent, playrate) end

---@return boolean
---@param beforeTrackIdx integer
---@param makePrevFolder integer
function reaper.ReorderSelectedTracks(beforeTrackIdx, makePrevFolder) end

---@return string
---@param mode integer
function reaper.Resample_EnumModes(mode) end

---@return string out
---@param in_ string
---@param out string
function reaper.resolve_fn(in_, out) end

---@return string out
---@param in_ string
---@param out string
---@param checkSubDir? string
function reaper.resolve_fn2(in_, out, checkSubDir) end

---@return string resolvedString
---@param project ReaProject
---@param timePosition number
---@param wildcards string
---@param resolvedString string
function reaper.ResolveWildcards(project, timePosition, wildcards, resolvedString) end

---@return string
---@param command_id integer
function reaper.ReverseNamedCommandLookup(command_id) end

---@return number
---@param scaling_mode integer
---@param val number
function reaper.ScaleFromEnvelopeMode(scaling_mode, val) end

---@return number
---@param scaling_mode integer
---@param val number
function reaper.ScaleToEnvelopeMode(scaling_mode, val) end

---@return KbdSectionInfo
---@param uniqueID integer
function reaper.SectionFromUniqueID(uniqueID) end

---@param proj ReaProject
---@param selected boolean
function reaper.SelectAllMediaItems(proj, selected) end

---@param proj ReaProject
function reaper.SelectProjectInstance(proj) end

---@param output integer
---@param msg string
function reaper.SendMIDIMessageToHardware(output, msg) end

---@return integer
---@param name string
---@param value string
---@param persist integer
function reaper.set_config_var_string(name, value, persist) end

---@param take MediaItem_Take
function reaper.SetActiveTake(take) end

---@param mode integer
---@param onlySel boolean
function reaper.SetAutomationMode(mode, onlySel) end

---@param __proj ReaProject
---@param bpm number
---@param wantUndo boolean
function reaper.SetCurrentBPM(__proj, bpm, wantUndo) end

---@param mode integer
---@param envIn TrackEnvelope
function reaper.SetCursorContext(mode, envIn) end

---@param time number
---@param moveview boolean
---@param seekplay boolean
function reaper.SetEditCurPos(time, moveview, seekplay) end

---@param proj ReaProject
---@param time number
---@param moveview boolean
---@param seekplay boolean
function reaper.SetEditCurPos2(proj, time, moveview, seekplay) end

---@return boolean
---@param envelope TrackEnvelope
---@param ptidx integer
---@param timeIn? number
---@param valueIn? number
---@param shapeIn? integer
---@param tensionIn? number
---@param selectedIn? boolean
---@param noSortIn? boolean
function reaper.SetEnvelopePoint(envelope, ptidx, timeIn, valueIn, shapeIn, tensionIn, selectedIn, noSortIn) end

---@return boolean
---@param envelope TrackEnvelope
---@param autoitem_idx integer
---@param ptidx integer
---@param timeIn? number
---@param valueIn? number
---@param shapeIn? integer
---@param tensionIn? number
---@param selectedIn? boolean
---@param noSortIn? boolean
function reaper.SetEnvelopePointEx(envelope, autoitem_idx, ptidx, timeIn, valueIn, shapeIn, tensionIn, selectedIn, noSortIn) end

---@return boolean
---@param env TrackEnvelope
---@param str string
---@param isundo boolean
function reaper.SetEnvelopeStateChunk(env, str, isundo) end

---@param section string
---@param key string
---@param value string
---@param persist boolean
function reaper.SetExtState(section, key, value, persist) end

---@param mode integer
function reaper.SetGlobalAutomationOverride(mode) end

---@return boolean
---@param item MediaItem
---@param str string
---@param isundo boolean
function reaper.SetItemStateChunk(item, str, isundo) end

---@return integer
---@param flag integer
function reaper.SetMasterTrackVisibility(flag) end

---@return boolean
---@param item MediaItem
---@param parmname string
---@param newvalue number
function reaper.SetMediaItemInfo_Value(item, parmname, newvalue) end

---@return boolean
---@param item MediaItem
---@param length number
---@param refreshUI boolean
function reaper.SetMediaItemLength(item, length, refreshUI) end

---@return boolean
---@param item MediaItem
---@param position number
---@param refreshUI boolean
function reaper.SetMediaItemPosition(item, position, refreshUI) end

---@param item MediaItem
---@param selected boolean
function reaper.SetMediaItemSelected(item, selected) end

---@return boolean
---@param take MediaItem_Take
---@param source PCM_source
function reaper.SetMediaItemTake_Source(take, source) end

---@return boolean
---@param take MediaItem_Take
---@param parmname string
---@param newvalue number
function reaper.SetMediaItemTakeInfo_Value(take, parmname, newvalue) end

---@return boolean
---@param tr MediaTrack
---@param parmname string
---@param newvalue number
function reaper.SetMediaTrackInfo_Value(tr, parmname, newvalue) end

---@param project ReaProject
---@param division number
function reaper.SetMIDIEditorGrid(project, division) end

---@return MediaTrack
---@param leftmosttrack MediaTrack
function reaper.SetMixerScroll(leftmosttrack) end

---@param context string
---@param modifier_flag integer
---@param action string
function reaper.SetMouseModifier(context, modifier_flag, action) end

---@param track MediaTrack
function reaper.SetOnlyTrackSelected(track) end

---@param project ReaProject
---@param division number
function reaper.SetProjectGrid(project, division) end

---@return boolean
---@param markrgnindexnumber integer
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param name string
function reaper.SetProjectMarker(markrgnindexnumber, isrgn, pos, rgnend, name) end

---@return boolean
---@param proj ReaProject
---@param markrgnindexnumber integer
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param name string
function reaper.SetProjectMarker2(proj, markrgnindexnumber, isrgn, pos, rgnend, name) end

---@return boolean
---@param proj ReaProject
---@param markrgnindexnumber integer
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param name string
---@param color integer
function reaper.SetProjectMarker3(proj, markrgnindexnumber, isrgn, pos, rgnend, name, color) end

---@return boolean
---@param proj ReaProject
---@param markrgnindexnumber integer
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param name string
---@param color integer
---@param flags integer
function reaper.SetProjectMarker4(proj, markrgnindexnumber, isrgn, pos, rgnend, name, color, flags) end

---@return boolean
---@param proj ReaProject
---@param markrgnidx integer
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param IDnumber integer
---@param name string
---@param color integer
function reaper.SetProjectMarkerByIndex(proj, markrgnidx, isrgn, pos, rgnend, IDnumber, name, color) end

---@return boolean
---@param proj ReaProject
---@param markrgnidx integer
---@param isrgn boolean
---@param pos number
---@param rgnend number
---@param IDnumber integer
---@param name string
---@param color integer
---@param flags integer
function reaper.SetProjectMarkerByIndex2(proj, markrgnidx, isrgn, pos, rgnend, IDnumber, name, color, flags) end

---@return integer
---@param proj ReaProject
---@param extname string
---@param key string
---@param value string
function reaper.SetProjExtState(proj, extname, key, value) end

---@return number
---@param proj ReaProject
---@param regionOrMarker ProjectMarker
---@param parameterName string
---@param setNewValue number
function reaper.SetRegionOrMarkerInfo_Value(proj, regionOrMarker, parameterName, setNewValue) end

---@param proj ReaProject
---@param regionindex integer
---@param track MediaTrack
---@param flag integer
function reaper.SetRegionRenderMatrix(proj, regionindex, track, flag) end

---@return integer
---@param take MediaItem_Take
---@param idx integer
---@param nameIn string
---@param srcposIn? number
---@param colorIn? integer
function reaper.SetTakeMarker(take, idx, nameIn, srcposIn, colorIn) end

---@return boolean
---@param take MediaItem_Take
---@param idx integer
---@param attribute string
---@param value number
function reaper.SetTakeMarkerInfo(take, idx, attribute, value) end

---@return integer
---@param take MediaItem_Take
---@param idx integer
---@param pos number
---@param srcposIn? number
function reaper.SetTakeStretchMarker(take, idx, pos, srcposIn) end

---@return boolean
---@param take MediaItem_Take
---@param idx integer
---@param slope number
function reaper.SetTakeStretchMarkerSlope(take, idx, slope) end

---@return boolean
---@param proj ReaProject
---@param ptidx integer
---@param timepos number
---@param measurepos integer
---@param beatpos number
---@param bpm number
---@param timesig_num integer
---@param timesig_denom integer
---@param lineartempo boolean
function reaper.SetTempoTimeSigMarker(proj, ptidx, timepos, measurepos, beatpos, bpm, timesig_num, timesig_denom, lineartempo) end

---@return integer
---@param ini_key string
---@param color integer
---@param flags integer
function reaper.SetThemeColor(ini_key, color, flags) end

---@return boolean
---@param section_id integer
---@param command_id integer
---@param state integer
function reaper.SetToggleCommandState(section_id, command_id, state) end

---@param tr MediaTrack
---@param mode integer
function reaper.SetTrackAutomationMode(tr, mode) end

---@param track MediaTrack
---@param color integer
function reaper.SetTrackColor(track, color) end

---@return boolean
---@param track MediaTrack
---@param flag integer
---@param str string
function reaper.SetTrackMIDILyrics(track, flag, str) end

---@return boolean
---@param track integer
---@param pitch integer
---@param chan integer
---@param name string
function reaper.SetTrackMIDINoteName(track, pitch, chan, name) end

---@return boolean
---@param proj ReaProject
---@param track MediaTrack
---@param pitch integer
---@param chan integer
---@param name string
function reaper.SetTrackMIDINoteNameEx(proj, track, pitch, chan, name) end

---@param track MediaTrack
---@param selected boolean
function reaper.SetTrackSelected(track, selected) end

---@return boolean
---@param tr MediaTrack
---@param category integer
---@param sendidx integer
---@param parmname string
---@param newvalue number
function reaper.SetTrackSendInfo_Value(tr, category, sendidx, parmname, newvalue) end

---@return boolean
---@param track MediaTrack
---@param send_idx integer
---@param pan number
---@param isend integer
function reaper.SetTrackSendUIPan(track, send_idx, pan, isend) end

---@return boolean
---@param track MediaTrack
---@param send_idx integer
---@param vol number
---@param isend integer
function reaper.SetTrackSendUIVol(track, send_idx, vol, isend) end

---@return boolean
---@param track MediaTrack
---@param str string
---@param isundo boolean
function reaper.SetTrackStateChunk(track, str, isundo) end

---@return integer
---@param track MediaTrack
---@param monitor integer
---@param igngroupflags integer
function reaper.SetTrackUIInputMonitor(track, monitor, igngroupflags) end

---@return integer
---@param track MediaTrack
---@param mute integer
---@param igngroupflags integer
function reaper.SetTrackUIMute(track, mute, igngroupflags) end

---@return number
---@param track MediaTrack
---@param pan number
---@param relative boolean
---@param done boolean
---@param igngroupflags integer
function reaper.SetTrackUIPan(track, pan, relative, done, igngroupflags) end

---@return integer
---@param track MediaTrack
---@param polarity integer
---@param igngroupflags integer
function reaper.SetTrackUIPolarity(track, polarity, igngroupflags) end

---@return integer
---@param track MediaTrack
---@param recarm integer
---@param igngroupflags integer
function reaper.SetTrackUIRecArm(track, recarm, igngroupflags) end

---@return integer
---@param track MediaTrack
---@param solo integer
---@param igngroupflags integer
function reaper.SetTrackUISolo(track, solo, igngroupflags) end

---@return number
---@param track MediaTrack
---@param volume number
---@param relative boolean
---@param done boolean
---@param igngroupflags integer
function reaper.SetTrackUIVolume(track, volume, relative, done, igngroupflags) end

---@return number
---@param track MediaTrack
---@param width number
---@param relative boolean
---@param done boolean
---@param igngroupflags integer
function reaper.SetTrackUIWidth(track, width, relative, done, igngroupflags) end

---@param section KbdSectionInfo
---@param callerWnd HWND
function reaper.ShowActionList(section, callerWnd) end

---@param msg string
function reaper.ShowConsoleMsg(msg) end

---@return integer
---@param msg string
---@param title string
---@param type integer
function reaper.ShowMessageBox(msg, title, type) end

---@param name string
---@param x integer
---@param y integer
---@param hwndParent HWND
---@param ctx identifier
---@param ctx2 integer
---@param ctx3 integer
function reaper.ShowPopupMenu(name, x, y, hwndParent, ctx, ctx2, ctx3) end

---@return number
---@param y number
function reaper.SLIDER2DB(y) end

---@return number
---@param project ReaProject
---@param time_pos number
function reaper.SnapToGrid(project, time_pos) end

---@param solo integer
function reaper.SoloAllTracks(solo) end

---@return HWND
function reaper.Splash_GetWnd() end

---@return MediaItem
---@param item MediaItem
---@param position number
function reaper.SplitMediaItem(item, position) end

---@return string gGUID
---@param str string
---@param gGUID string
function reaper.stringToGuid(str, gGUID) end

---@param mode integer
---@param msg1 integer
---@param msg2 integer
---@param msg3 integer
function reaper.StuffMIDIMessage(mode, msg1, msg2, msg3) end

---@return integer
---@param take MediaItem_Take
---@param fxname string
---@param instantiate integer
function reaper.TakeFX_AddByName(take, fxname, instantiate) end

---@param src_take MediaItem_Take
---@param src_fx integer
---@param dest_take MediaItem_Take
---@param dest_fx integer
---@param is_move boolean
function reaper.TakeFX_CopyToTake(src_take, src_fx, dest_take, dest_fx, is_move) end

---@param src_take MediaItem_Take
---@param src_fx integer
---@param dest_track MediaTrack
---@param dest_fx integer
---@param is_move boolean
function reaper.TakeFX_CopyToTrack(src_take, src_fx, dest_track, dest_fx, is_move) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_Delete(take, fx) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_EndParamEdit(take, fx, param) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
---@param fx integer
---@param param integer
---@param val number
function reaper.TakeFX_FormatParamValue(take, fx, param, val) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
---@param fx integer
---@param param integer
---@param value number
function reaper.TakeFX_FormatParamValueNormalized(take, fx, param, value) end

---@return integer
---@param take MediaItem_Take
function reaper.TakeFX_GetChainVisible(take) end

---@return integer
---@param take MediaItem_Take
function reaper.TakeFX_GetCount(take) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetEnabled(take, fx) end

---@return TrackEnvelope
---@param take MediaItem_Take
---@param fxindex integer
---@param parameterindex integer
---@param create boolean
function reaper.TakeFX_GetEnvelope(take, fxindex, parameterindex, create) end

---@return HWND
---@param take MediaItem_Take
---@param index integer
function reaper.TakeFX_GetFloatingWindow(take, index) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetFormattedParamValue(take, fx, param) end

---@return string GUID
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetFXGUID(take, fx) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetFXName(take, fx) end

---@return integer retval
---@return integer inputPins
---@return integer outputPins
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetIOSize(take, fx) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
---@param fx integer
---@param parmname string
function reaper.TakeFX_GetNamedConfigParm(take, fx, parmname) end

---@return integer
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetNumParams(take, fx) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetOffline(take, fx) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetOpen(take, fx) end

---@return number retval
---@return number minval
---@return number maxval
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetParam(take, fx, param) end

---@return boolean retval
---@return number step
---@return number smallstep
---@return number largestep
---@return boolean istoggle
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetParameterStepSizes(take, fx, param) end

---@return number retval
---@return number minval
---@return number maxval
---@return number midval
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetParamEx(take, fx, param) end

---@return integer
---@param take MediaItem_Take
---@param fx integer
---@param ident_str string
function reaper.TakeFX_GetParamFromIdent(take, fx, ident_str) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetParamIdent(take, fx, param) end

---@return boolean retval
---@return string buf
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetParamName(take, fx, param) end

---@return number
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetParamNormalized(take, fx, param) end

---@return string buf
---@param take MediaItem_Take
---@param fx integer
---@param param integer
function reaper.TakeFX_GetParamSectionName(take, fx, param) end

---@return integer retval
---@return integer high32
---@param take MediaItem_Take
---@param fx integer
---@param isoutput integer
---@param pin integer
function reaper.TakeFX_GetPinMappings(take, fx, isoutput, pin) end

---@return boolean retval
---@return string presetname
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetPreset(take, fx) end

---@return integer retval
---@return integer numberOfPresets
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetPresetIndex(take, fx) end

---@return string fn
---@param take MediaItem_Take
---@param fx integer
function reaper.TakeFX_GetUserPresetFilename(take, fx) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param presetmove integer
function reaper.TakeFX_NavigatePresets(take, fx, presetmove) end

---@param take MediaItem_Take
---@param fx integer
---@param enabled boolean
function reaper.TakeFX_SetEnabled(take, fx, enabled) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param parmname string
---@param value string
function reaper.TakeFX_SetNamedConfigParm(take, fx, parmname, value) end

---@param take MediaItem_Take
---@param fx integer
---@param offline boolean
function reaper.TakeFX_SetOffline(take, fx, offline) end

---@param take MediaItem_Take
---@param fx integer
---@param open boolean
function reaper.TakeFX_SetOpen(take, fx, open) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param param integer
---@param val number
function reaper.TakeFX_SetParam(take, fx, param, val) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param param integer
---@param value number
function reaper.TakeFX_SetParamNormalized(take, fx, param, value) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param isoutput integer
---@param pin integer
---@param low32bits integer
---@param hi32bits integer
function reaper.TakeFX_SetPinMappings(take, fx, isoutput, pin, low32bits, hi32bits) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param presetname string
function reaper.TakeFX_SetPreset(take, fx, presetname) end

---@return boolean
---@param take MediaItem_Take
---@param fx integer
---@param idx integer
function reaper.TakeFX_SetPresetByIndex(take, fx, idx) end

---@param take MediaItem_Take
---@param index integer
---@param showFlag integer
function reaper.TakeFX_Show(take, index, showFlag) end

---@return boolean
---@param take MediaItem_Take
function reaper.TakeIsMIDI(take) end

---@return boolean retval
---@return string name
---@param section string
---@param idx integer
function reaper.ThemeLayout_GetLayout(section, idx) end

---@return string retval
---@return string|nil desc
---@return integer|nil value
---@return integer|nil defValue
---@return integer|nil minValue
---@return integer|nil maxValue
---@param wp integer
function reaper.ThemeLayout_GetParameter(wp) end

function reaper.ThemeLayout_RefreshAll() end

---@return boolean
---@param section string
---@param layout string
function reaper.ThemeLayout_SetLayout(section, layout) end

---@return boolean
---@param wp integer
---@param value integer
---@param persist boolean
function reaper.ThemeLayout_SetParameter(wp, value, persist) end

---@return number
function reaper.time_precise() end

---@return number
---@param proj ReaProject
---@param tpos number
---@param measuresIn? integer
function reaper.TimeMap2_beatsToTime(proj, tpos, measuresIn) end

---@return number
---@param proj ReaProject
---@param time number
function reaper.TimeMap2_GetDividedBpmAtTime(proj, time) end

---@return number
---@param proj ReaProject
---@param time number
function reaper.TimeMap2_GetNextChangeTime(proj, time) end

---@return number
---@param proj ReaProject
---@param qn number
function reaper.TimeMap2_QNToTime(proj, qn) end

---@return number retval
---@return integer|nil measures
---@return integer|nil cml
---@return number|nil fullbeats
---@return integer|nil cdenom
---@param proj ReaProject
---@param tpos number
function reaper.TimeMap2_timeToBeats(proj, tpos) end

---@return number
---@param proj ReaProject
---@param tpos number
function reaper.TimeMap2_timeToQN(proj, tpos) end

---@return number retval
---@return boolean dropFrame
---@param proj ReaProject
function reaper.TimeMap_curFrameRate(proj) end

---@return number
---@param time number
function reaper.TimeMap_GetDividedBpmAtTime(time) end

---@return number retval
---@return number qn_start
---@return number qn_end
---@return integer timesig_num
---@return integer timesig_denom
---@return number tempo
---@param proj ReaProject
---@param measure integer
function reaper.TimeMap_GetMeasureInfo(proj, measure) end

---@return integer retval
---@return string pattern
---@param proj ReaProject
---@param time number
---@param pattern string
function reaper.TimeMap_GetMetronomePattern(proj, time, pattern) end

---@return integer timesig_num
---@return integer timesig_denom
---@return number tempo
---@param proj ReaProject
---@param time number
function reaper.TimeMap_GetTimeSigAtTime(proj, time) end

---@return integer retval
---@return number|nil qnMeasureStart
---@return number|nil qnMeasureEnd
---@param proj ReaProject
---@param qn number
function reaper.TimeMap_QNToMeasures(proj, qn) end

---@return number
---@param qn number
function reaper.TimeMap_QNToTime(qn) end

---@return number
---@param proj ReaProject
---@param qn number
function reaper.TimeMap_QNToTime_abs(proj, qn) end

---@return number
---@param tpos number
function reaper.TimeMap_timeToQN(tpos) end

---@return number
---@param proj ReaProject
---@param tpos number
function reaper.TimeMap_timeToQN_abs(proj, tpos) end

---@return boolean
---@param track MediaTrack
---@param send_idx integer
function reaper.ToggleTrackSendUIMute(track, send_idx) end

---@return number
---@param track MediaTrack
---@param channel integer
---@param clear boolean
function reaper.Track_GetPeakHoldDB(track, channel, clear) end

---@return number
---@param track MediaTrack
---@param channel integer
function reaper.Track_GetPeakInfo(track, channel) end

---@param fmt string
---@param xpos integer
---@param ypos integer
---@param topmost boolean
function reaper.TrackCtl_SetToolTip(fmt, xpos, ypos, topmost) end

---@return integer
---@param track MediaTrack
---@param fxname string
---@param recFX boolean
---@param instantiate integer
function reaper.TrackFX_AddByName(track, fxname, recFX, instantiate) end

---@param src_track MediaTrack
---@param src_fx integer
---@param dest_take MediaItem_Take
---@param dest_fx integer
---@param is_move boolean
function reaper.TrackFX_CopyToTake(src_track, src_fx, dest_take, dest_fx, is_move) end

---@param src_track MediaTrack
---@param src_fx integer
---@param dest_track MediaTrack
---@param dest_fx integer
---@param is_move boolean
function reaper.TrackFX_CopyToTrack(src_track, src_fx, dest_track, dest_fx, is_move) end

---@return boolean
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_Delete(track, fx) end

---@return boolean
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_EndParamEdit(track, fx, param) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param fx integer
---@param param integer
---@param val number
function reaper.TrackFX_FormatParamValue(track, fx, param, val) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param fx integer
---@param param integer
---@param value number
function reaper.TrackFX_FormatParamValueNormalized(track, fx, param, value) end

---@return integer
---@param track MediaTrack
---@param fxname string
---@param instantiate boolean
function reaper.TrackFX_GetByName(track, fxname, instantiate) end

---@return integer
---@param track MediaTrack
function reaper.TrackFX_GetChainVisible(track) end

---@return integer
---@param track MediaTrack
function reaper.TrackFX_GetCount(track) end

---@return boolean
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetEnabled(track, fx) end

---@return integer
---@param track MediaTrack
---@param instantiate boolean
function reaper.TrackFX_GetEQ(track, instantiate) end

---@return boolean
---@param track MediaTrack
---@param fxidx integer
---@param bandtype integer
---@param bandidx integer
function reaper.TrackFX_GetEQBandEnabled(track, fxidx, bandtype, bandidx) end

---@return boolean retval
---@return integer bandtype
---@return integer bandidx
---@return integer paramtype
---@return number normval
---@param track MediaTrack
---@param fxidx integer
---@param paramidx integer
function reaper.TrackFX_GetEQParam(track, fxidx, paramidx) end

---@return HWND
---@param track MediaTrack
---@param index integer
function reaper.TrackFX_GetFloatingWindow(track, index) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetFormattedParamValue(track, fx, param) end

---@return string GUID
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetFXGUID(track, fx) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetFXName(track, fx) end

---@return integer
---@param track MediaTrack
function reaper.TrackFX_GetInstrument(track) end

---@return integer retval
---@return integer inputPins
---@return integer outputPins
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetIOSize(track, fx) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param fx integer
---@param parmname string
function reaper.TrackFX_GetNamedConfigParm(track, fx, parmname) end

---@return integer
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetNumParams(track, fx) end

---@return boolean
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetOffline(track, fx) end

---@return boolean
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetOpen(track, fx) end

---@return number retval
---@return number minval
---@return number maxval
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetParam(track, fx, param) end

---@return boolean retval
---@return number step
---@return number smallstep
---@return number largestep
---@return boolean istoggle
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetParameterStepSizes(track, fx, param) end

---@return number retval
---@return number minval
---@return number maxval
---@return number midval
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetParamEx(track, fx, param) end

---@return integer
---@param track MediaTrack
---@param fx integer
---@param ident_str string
function reaper.TrackFX_GetParamFromIdent(track, fx, ident_str) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetParamIdent(track, fx, param) end

---@return boolean retval
---@return string buf
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetParamName(track, fx, param) end

---@return number
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetParamNormalized(track, fx, param) end

---@return string buf
---@param track MediaTrack
---@param fx integer
---@param param integer
function reaper.TrackFX_GetParamSectionName(track, fx, param) end

---@return integer retval
---@return integer high32
---@param tr MediaTrack
---@param fx integer
---@param isoutput integer
---@param pin integer
function reaper.TrackFX_GetPinMappings(tr, fx, isoutput, pin) end

---@return boolean retval
---@return string presetname
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetPreset(track, fx) end

---@return integer retval
---@return integer numberOfPresets
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetPresetIndex(track, fx) end

---@return integer
---@param track MediaTrack
function reaper.TrackFX_GetRecChainVisible(track) end

---@return integer
---@param track MediaTrack
function reaper.TrackFX_GetRecCount(track) end

---@return string fn
---@param track MediaTrack
---@param fx integer
function reaper.TrackFX_GetUserPresetFilename(track, fx) end

---@return boolean
---@param track MediaTrack
---@param fx integer
---@param presetmove integer
function reaper.TrackFX_NavigatePresets(track, fx, presetmove) end

---@param track MediaTrack
---@param fx integer
---@param enabled boolean
function reaper.TrackFX_SetEnabled(track, fx, enabled) end

---@return boolean
---@param track MediaTrack
---@param fxidx integer
---@param bandtype integer
---@param bandidx integer
---@param enable boolean
function reaper.TrackFX_SetEQBandEnabled(track, fxidx, bandtype, bandidx, enable) end

---@return boolean
---@param track MediaTrack
---@param fxidx integer
---@param bandtype integer
---@param bandidx integer
---@param paramtype integer
---@param val number
---@param isnorm boolean
function reaper.TrackFX_SetEQParam(track, fxidx, bandtype, bandidx, paramtype, val, isnorm) end

---@return boolean
---@param track MediaTrack
---@param fx integer
---@param parmname string
---@param value string
function reaper.TrackFX_SetNamedConfigParm(track, fx, parmname, value) end

---@param track MediaTrack
---@param fx integer
---@param offline boolean
function reaper.TrackFX_SetOffline(track, fx, offline) end

---@param track MediaTrack
---@param fx integer
---@param open boolean
function reaper.TrackFX_SetOpen(track, fx, open) end

---@return boolean
---@param track MediaTrack
---@param fx integer
---@param param integer
---@param val number
function reaper.TrackFX_SetParam(track, fx, param, val) end

---@return boolean
---@param track MediaTrack
---@param fx integer
---@param param integer
---@param value number
function reaper.TrackFX_SetParamNormalized(track, fx, param, value) end

---@return boolean
---@param tr MediaTrack
---@param fx integer
---@param isoutput integer
---@param pin integer
---@param low32bits integer
---@param hi32bits integer
function reaper.TrackFX_SetPinMappings(tr, fx, isoutput, pin, low32bits, hi32bits) end

---@return boolean
---@param track MediaTrack
---@param fx integer
---@param presetname string
function reaper.TrackFX_SetPreset(track, fx, presetname) end

---@return boolean
---@param track MediaTrack
---@param fx integer
---@param idx integer
function reaper.TrackFX_SetPresetByIndex(track, fx, idx) end

---@param track MediaTrack
---@param index integer
---@param showFlag integer
function reaper.TrackFX_Show(track, index, showFlag) end

---@param isMinor boolean
function reaper.TrackList_AdjustWindows(isMinor) end

function reaper.TrackList_UpdateAllExternalSurfaces() end

function reaper.Undo_BeginBlock() end

---@param proj ReaProject
function reaper.Undo_BeginBlock2(proj) end

---@return string
---@param proj ReaProject
function reaper.Undo_CanRedo2(proj) end

---@return string
---@param proj ReaProject
function reaper.Undo_CanUndo2(proj) end

---@return integer
---@param proj ReaProject
function reaper.Undo_DoRedo2(proj) end

---@return integer
---@param proj ReaProject
function reaper.Undo_DoUndo2(proj) end

---@param descchange string
---@param extraflags integer
function reaper.Undo_EndBlock(descchange, extraflags) end

---@param proj ReaProject
---@param descchange string
---@param extraflags integer
function reaper.Undo_EndBlock2(proj, descchange, extraflags) end

---@return integer
---@param proj ReaProject
function reaper.Undo_GetCurEntry(proj) end

---@return string
---@param proj ReaProject
---@param index integer
function reaper.Undo_GetEntryDesc(proj, index) end

---@return number
---@param proj ReaProject
---@param index integer
function reaper.Undo_GetEntryTime(proj, index) end

---@return integer
---@param proj ReaProject
function reaper.Undo_GetNumEntries(proj) end

---@return integer
---@param proj ReaProject
---@param index integer
function reaper.Undo_IsEntryAltTree(proj, index) end

---@param descchange string
function reaper.Undo_OnStateChange(descchange) end

---@param proj ReaProject
---@param descchange string
function reaper.Undo_OnStateChange2(proj, descchange) end

---@param proj ReaProject
---@param name string
---@param item MediaItem
function reaper.Undo_OnStateChange_Item(proj, name, item) end

---@param descchange string
---@param whichStates integer
---@param trackparm integer
function reaper.Undo_OnStateChangeEx(descchange, whichStates, trackparm) end

---@param proj ReaProject
---@param descchange string
---@param whichStates integer
---@param trackparm integer
function reaper.Undo_OnStateChangeEx2(proj, descchange, whichStates, trackparm) end

---@param proj ReaProject
---@param index integer
---@param loadAltTree integer
function reaper.Undo_SetCurPos(proj, index, loadAltTree) end

function reaper.UpdateArrange() end

---@param item MediaItem
function reaper.UpdateItemInProject(item) end

---@return boolean
---@param proj ReaProject
function reaper.UpdateItemLanes(proj) end

function reaper.UpdateTimeline() end

---@return boolean
---@param pointer identifier
---@param ctypename string
function reaper.ValidatePtr(pointer, ctypename) end

---@return boolean
---@param proj ReaProject
---@param pointer identifier
---@param ctypename string
function reaper.ValidatePtr2(proj, pointer, ctypename) end

---@param page integer
---@param pageByName string
function reaper.ViewPrefs(page, pageByName) end

---@param fn fun()
function reaper.atexit(fn) end

---@param fn fun()
function reaper.defer(fn) end

---@param fn fun()
function reaper.runloop(fn) end

---@param flag integer
function reaper.set_action_options(flag) end

---@return boolean is_new_value
---@return string filename
---@return integer sectionID
---@return integer cmdID
---@return integer mode
---@return integer resolution
---@return number val
---@return string contextstr
function reaper.get_action_context() end

---@return string|nil retval
---@param sharedMemoryName string
function reaper.gmem_attach(sharedMemoryName) end

---@return number retval
---@param index integer
function reaper.gmem_read(index) end

---@param index integer
---@param value number
function reaper.gmem_write(index, value) end

---@return reaper.array retval
---@param table_or_size? any
---@param size? integer
function reaper.new_array(table_or_size, size) end

-- SWS extension functions used by these scripts.

---@return MediaItem|nil item
---@return number position
function reaper.BR_ItemAtMouseCursor() end

---@return MediaTrack|nil track
---@return integer context
---@return number position
function reaper.BR_TrackAtMouseCursor() end

---@return boolean retval
---@param item MediaItem
---@param start number
---@param endpos number
function reaper.BR_SetItemEdges(item, start, endpos) end

---@param text string
function reaper.CF_SetClipboard(text) end
