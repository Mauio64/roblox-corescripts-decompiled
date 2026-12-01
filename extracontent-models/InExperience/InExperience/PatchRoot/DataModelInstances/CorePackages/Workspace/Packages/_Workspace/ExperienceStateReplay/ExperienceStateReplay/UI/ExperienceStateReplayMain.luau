local v = {}

local engineFeature = game:GetEngineFeature("DmctPlaybackClientApp")

local FFlagDmctVideoCapturePlaybackClientEnabled = require(script.Parent.Parent.Flags.FFlagDmctVideoCapturePlaybackClientEnabled)
local FFlagAnonymizeExperienceStatePlayback = require(script.Parent.Parent.Flags.FFlagAnonymizeExperienceStatePlayback)
local v2 = engineFeature and FFlagDmctVideoCapturePlaybackClientEnabled

if
	not game:GetEngineFeature("RecordingServicePlaybackApiLua")
	or not engineFeature and game.PlaceId ~= 123012592984338
then
	return v
end

local failureReason

if v2 and FFlagAnonymizeExperienceStatePlayback then
	local PlaybackAnonymizer = require(script.Parent.PlaybackAnonymizer)
	local success, result = pcall(PlaybackAnonymizer.start)

	if success then
		failureReason = PlaybackAnonymizer.failureReason
	else
		warn("[VIDEOCAPTURE] failed reason=playback anonymizer failed to start: " .. tostring(result))
		return v
	end
end

local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local parent = script.Parent
local PlaybackState = require(parent.PlaybackState)

v.state = PlaybackState.new(false, false, false)

v.screenGui = Instance.new("ScreenGui")
v.screenGui.Parent = RobloxGui

local CreateControlBar = require(parent.CreateControlBar)
CreateControlBar.createControlBar(v)

local CreateLoadingOverlay = require(parent.CreateLoadingOverlay)
CreateLoadingOverlay.createLoadingOverlay(v)

local CreateButtonsTime = require(parent.CreateButtonsTime)
CreateButtonsTime.createButtonsTime(v)

local CreateScrubber = require(parent.CreateScrubber)
CreateScrubber.createScrubber(v)

local CreateHelpText = require(parent.CreateHelpText)
CreateHelpText.createHelpText(v)

local ControlButtonsTime = require(parent.ControlButtonsTime)
ControlButtonsTime.setupControl(v)

local ControlVisibility = require(parent.ControlVisibility)
ControlVisibility.setupControl(v)

local LoadSlices = require(parent.LoadSlices)

if not engineFeature then
	LoadSlices.experienceCallback(v)
end

local ControlScrubber = require(parent.ControlScrubber)
ControlScrubber.setupControl(v)

local ListenPlaybackStatusUpdated = require(parent.ListenPlaybackStatusUpdated)
ListenPlaybackStatusUpdated.setupListener(v)

local CreateSpectatorCamera = require(parent.CreateSpectatorCamera)
CreateSpectatorCamera.createSpectatorCamera(v)

if v2 then
	local GetFStringPlaybackGuid = require(parent.Parent.Flags.GetFStringPlaybackGuid)
	local VideoCapturePlaybackController = require(parent.VideoCapturePlaybackController)
	VideoCapturePlaybackController.start(v, GetFStringPlaybackGuid(), {
		anonymizationFailure = failureReason
	})
	return v
end

if engineFeature then
	local ReplaySelector = require(parent.ReplaySelector)
	ReplaySelector.create(v, function(p)
		LoadSlices.loadGUID(v, p)
	end)
end

return v
