local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AppStorageService = game:GetService("AppStorageService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")

local RobloxGui = CoreGui.RobloxGui

local IxpServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper)
local IXPServiceWrapper = IxpServiceWrapper.IXPServiceWrapper

local CoreScriptsInitializer = require(CorePackages.Workspace.Packages.CoreScriptsInitializer)
local log = CoreScriptsInitializer.CoreLogger:new(script.Name)

local CallProtocol = require(CorePackages.Workspace.Packages.CallProtocol)
local default = CallProtocol.CallProtocol.default

local engineFeature = game:GetEngineFeature("FaceAnimatorNotifyLODRecommendCameraInputDisable")

local FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagAvatarChatServiceEnabled = SharedFlags.GetFFlagAvatarChatServiceEnabled
local AvatarChatService

if GetFFlagAvatarChatServiceEnabled() then
	AvatarChatService = game:GetService("AvatarChatService")
else
	AvatarChatService = nil
end

local FaceAnimatorService = game:GetService("FaceAnimatorService")
local FFlagUXForCameraPerformanceEnabled = require(RobloxGui.Modules.Flags.FFlagUXForCameraPerformanceEnabled)
local FFlagDisableCameraOnLowspecAndroidCalls = require(RobloxGui.Modules.Flags.FFlagDisableCameraOnLowspecAndroidCalls)

local FIntUXForCameraPerformanceSessionDelay = require(RobloxGui.Modules.Flags.FIntUXForCameraPerformanceSessionDelay)
local FIntUXForCameraPerformanceDeviceDelay = require(RobloxGui.Modules.Flags.FIntUXForCameraPerformanceDeviceDelay)

local GetFFlagUXForCameraPerformanceIXPEnabled = require(RobloxGui.Modules.Flags.GetFFlagUXForCameraPerformanceIXPEnabled)

local GetFStringUXForCameraPerformanceIXPLayerName = require(RobloxGui.Modules.Flags.GetFStringUXForCameraPerformanceIXPLayerName)

local fn = not FFlagDisableCameraOnLowspecAndroidCalls and function(): boolean
	return true
end or require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)

local FacialAnimationStreamingHeartbeatStats = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingHeartbeatStats)

if not (FaceAnimatorService and AvatarChatService) then
	return
end

FaceAnimatorService.FlipHeadOrientation = true

local EmoteHelper = require(RobloxGui.Modules.Emote.EmoteHelper)
local TrackerMenu = require(RobloxGui.Modules.Tracker.TrackerMenu)
local TrackerPromptType = require(RobloxGui.Modules.Tracker.TrackerPromptType)
local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager)
local default2 = VoiceChatServiceManager.default

local FacialAnimationStreamingPlayerTracker = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingPlayerTracker)
local CameraPerformanceToast = require(RobloxGui.Modules.FacialAnimationStreaming.CameraPerformanceToast)
local FacialAnimationStreamingDecisions = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingDecisions)

local flag = false

local now = os.time()

local trackerErrorConnection = nil
local trackerPromptConnection = nil
local eventConnection = nil

local audioAnimationEnabledChangedConnection = nil
local videoAnimationEnabledChangedConnection = nil

local v = FacialAnimationStreamingPlayerTracker.new({
	Players = Players,
	FaceAnimatorService = FaceAnimatorService,
	EmoteHelper = EmoteHelper,
	VoiceChatServiceManager = default2,
	log = log
})

local function playerTrace(p, playerByUserId) -- 2 equivalent calls inferred from this helper
	local v2 = ""
	local v3 = ""

	if playerByUserId then
		if playerByUserId.UserId then
			v2 = tostring(playerByUserId.UserId)
		end

		if playerByUserId.Name then
			v3 = playerByUserId.Name
		end
	end

	log:trace(string.format("%s {id: %s, name: %s}.", p, v2, v3))
end

local getPlayerFaceControls = v.getPlayerFaceControls
local playerUpdate = v.playerUpdate
local toggleMute = v.toggleMute
local updateStreamTrackStatus = v.updateStreamTrackStatus

local function JoinAllExistingPlayers() -- 1 equivalent call inferred from this helper
	v.joinAllExistingPlayers()
end

local function ConnectStateChangeCallback()
	local service = default2:getService()

	local userId = Players.LocalPlayer.UserId
	default2.participantsUpdate.Event:Connect(function(items)
		for k, item in pairs(items) do
			local v2 = tonumber(k)

			if v2 ~= userId then
				toggleMute(v2, item.isMutedLocally)
			end
		end
	end)

	if service then
		service.ParticipantsStateChanged:Connect(function(list, list2, _)
			for _, item in ipairs(list) do
				local playerByUserId = Players:GetPlayerByUserId(item)

				if not playerByUserId then
					continue
				end

				playerTrace("Player leaving chat", playerByUserId) -- inferred equivalent call
				playerUpdate(playerByUserId)
			end

			for _, item in ipairs(list2) do
				local playerByUserId = Players:GetPlayerByUserId(item)

				if not playerByUserId then
					continue
				end

				playerTrace("Player joining chat", playerByUserId) -- inferred equivalent call
				playerUpdate(playerByUserId)
			end
		end)
	else
		log:trace("Could not find VoiceChatService")
	end
end

local v2 = CameraPerformanceToast.new({
	AppStorageService = AppStorageService,
	AnalyticsService = RbxAnalyticsService,
	IXPServiceWrapper = IXPServiceWrapper,
	TrackerMenu = TrackerMenu,
	TrackerPromptType = TrackerPromptType,
	getLocalUserId = function()
		return Players.LocalPlayer.UserId
	end,
	getPlaceId = function()
		return game.PlaceId
	end,
	ixpEnabled = GetFFlagUXForCameraPerformanceIXPEnabled,
	ixpLayerName = GetFStringUXForCameraPerformanceIXPLayerName,
	sessionDelaySec = FIntUXForCameraPerformanceSessionDelay,
	deviceDelaySec = FIntUXForCameraPerformanceDeviceDelay,
	sessionStartUnixTime = now
})

local function AttemptToShowCameraPerformanceToast() -- 1 equivalent call inferred from this helper
	v2.attemptToShow()
end

function InitializeVoiceChat()
	local function fn2() -- 1 equivalent call inferred from this helper
		ConnectStateChangeCallback()
	end

	if not default2 then
		fn2() -- inferred equivalent call
		return
	end

	default2:asyncInit():catch(function(_)
		log:trace("VoiceChat:asyncInit failed (possibly denied mic permission)")
	end):finally(fn2)

	eventConnection = default2.muteChanged.Event:connect(function(p)
		local v3 = getPlayerFaceControls(Players.LocalPlayer) ~= nil
		log:trace("Syncing audio processing with VoiceChat mute changed: muted=" .. tostring(p) .. " hasFaceControls=" .. tostring(v3))

		FaceAnimatorService.AudioAnimationEnabled = FacialAnimationStreamingDecisions.shouldEnableAudioAnimation(
			not p,
			v3,
			FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
		)
	end)
	local v3

	if default2.localMuted == nil then
		v3 = false
	else
		log:trace("Syncing audio processing with VoiceChat mute status: muted=" .. tostring(default2.localMuted))

		v3 = not default2.localMuted
	end

	local v4 = getPlayerFaceControls(Players.LocalPlayer) ~= nil
	log:trace("Syncing audio processing with Dynamic Head status: hasFaceControls=" .. tostring(v4))
	FaceAnimatorService.AudioAnimationEnabled = FacialAnimationStreamingDecisions.shouldEnableAudioAnimation(
		v3,
		v4,
		FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
	)
end

function CleanupVoiceChat()
	if eventConnection then
		eventConnection:Disconnect()
		eventConnection = nil
	end
end

function InitializeFacialAnimationStreaming(p)
	if flag then
		return
	end

	flag = true

	trackerErrorConnection = FaceAnimatorService.TrackerError:Connect(function(p2)
		local v3 = string.format("TrackerError: %s", (tostring(p2)))
		log:trace(string.format("%s {id: %s, name: %s}.", v3, "", ""))

		TrackerMenu:showPrompt(FacialAnimationStreamingDecisions.getTrackerErrorPrompt(p2, TrackerPromptType))
	end)

	if FFlagDisableCameraOnLowspecAndroidCalls and not fn() then
		log:trace("Camera is disabled for user and place")
		return
	end

	if GetFFlagAvatarChatServiceEnabled() then
		FaceAnimatorService:Init(
			AvatarChatService:IsEnabled(p, Enum.AvatarChatServiceFeature.UserVideo),
			AvatarChatService:IsEnabled(p, Enum.AvatarChatServiceFeature.UserAudio)
		)
	end

	if engineFeature then
		trackerPromptConnection = FaceAnimatorService.TrackerPrompt:Connect(function(p2)
			local v3 = string.format("TrackerPrompt: %s", (tostring(p2)))
			log:trace(string.format("%s {id: %s, name: %s}.", v3, "", ""))

			if p2 == Enum.TrackerPromptEvent.LODCameraRecommendDisable then
				if FFlagUXForCameraPerformanceEnabled then
					AttemptToShowCameraPerformanceToast() -- inferred equivalent call
				else
					TrackerMenu:showPrompt(TrackerPromptType.LODCameraRecommendDisable)
				end
			end
		end)
	end

	default:getCallState():andThen(function(p2)
		if not flag then
			return
		end

		FaceAnimatorService.VideoAnimationEnabled = FacialAnimationStreamingDecisions.getInitialVideoEnabled(p2)

		InitializeVoiceChat()
		JoinAllExistingPlayers() -- inferred equivalent call
		FacialAnimationStreamingHeartbeatStats.Initialize()
	end)
end

function CleanupFacialAnimationStreaming()
	if not flag then
		return
	end

	flag = false

	CleanupVoiceChat()
	FacialAnimationStreamingHeartbeatStats.Cleanup()

	v.leaveAllPlayers()

	if trackerErrorConnection then
		trackerErrorConnection:Disconnect()
		trackerErrorConnection = nil
	end

	if audioAnimationEnabledChangedConnection then
		audioAnimationEnabledChangedConnection:Disconnect()
		audioAnimationEnabledChangedConnection = nil
	end

	if videoAnimationEnabledChangedConnection then
		videoAnimationEnabledChangedConnection:Disconnect()
		videoAnimationEnabledChangedConnection = nil
	end

	if engineFeature and trackerPromptConnection then
		trackerPromptConnection:Disconnect()
		trackerPromptConnection = nil
	end
end

local function updateWithServiceState(clientFeatures)
	log:trace(string.format("[updateWithServiceState] state: %s", (tostring(clientFeatures))))

	if not GetFFlagAvatarChatServiceEnabled() then
		CleanupFacialAnimationStreaming()
	elseif FacialAnimationStreamingDecisions.isStreamingEligible(AvatarChatService, clientFeatures) then
		InitializeFacialAnimationStreaming(clientFeatures)
	else
		CleanupFacialAnimationStreaming()
	end
end

audioAnimationEnabledChangedConnection = FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled"):Connect(function()
	updateStreamTrackStatus()
end)
videoAnimationEnabledChangedConnection = FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(function()
	updateStreamTrackStatus()
end)

if GetFFlagAvatarChatServiceEnabled() then
	if AvatarChatService.ClientFeaturesInitialized then
		updateWithServiceState(AvatarChatService.ClientFeatures)
	else
		local clientFeaturesChangedConnection = nil
		clientFeaturesChangedConnection = AvatarChatService:GetPropertyChangedSignal("ClientFeatures"):Connect(function()
			updateWithServiceState(AvatarChatService.ClientFeatures)
			clientFeaturesChangedConnection:Disconnect()
		end)
	end
end
