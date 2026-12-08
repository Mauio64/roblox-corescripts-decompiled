local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/React")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiCoreSystem")
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local VideoUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/VideoUtils")

local fFlagLuaAppHomeMomentVideoFallback = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags").FFlagLuaAppHomeMomentVideoFallback
local fFlagLuaAppVideoPlayerTrimAndMusic = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags").FFlagLuaAppVideoPlayerTrimAndMusic
local fFlagPromptsVideoSheetSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags").FFlagPromptsVideoSheetSupport

local v5 = { PlayWhenReady = "PlayWhenReady" }

local function resolvePlaybackState(value, p2)
	if p2 ~= nil then
		return p2, true
	end

	if (value or "PlayWhenReady") == "PlayWhenReady" then
		return true, true
	end

	return false, false
end

local function asString(p2)
	if p2 == nil then
		return ""
	end

	return (tostring(p2))
end

local function normalizeAssetId(value)
	if value == nil or value == "" then
		return nil
	end

	if string.find(value, "://", 1, true) then
		return value
	end

	return `rbxassetid://{value}`
end

local function SduiVideoPlayer(props)
	local videoAssetId = props.videoAssetId

	if videoAssetId == nil or videoAssetId == "" then
		videoAssetId = nil
	elseif not string.find(videoAssetId, "://", 1, true) then
		videoAssetId = `rbxassetid://{videoAssetId}`
	end

	local v6 = not (props.loop == nil) and props.loop
	local v7 = props.muted == nil or props.muted
	local v8 = props.disableControls == nil or props.disableControls
	local scaleType = props.scaleType or Enum.ScaleType.Crop

	local playbackBehavior = props.playbackBehavior
	local v9 = props.isPlaybackEnabledByClient
	local v10

	if v9 == nil then
		if (playbackBehavior or v5.PlayWhenReady) == v5.PlayWhenReady then
			v9 = true
			v10 = true
		else
			v9 = false
			v10 = false
		end
	else
		v10 = true
	end

	local v11 = if fFlagPromptsVideoSheetSupport then props else nil

	if fFlagPromptsVideoSheetSupport and v11 ~= nil and v11.exclusivePlaybackEnabled ~= nil then
		v9 = v11.exclusivePlaybackEnabled
	end

	local analyticsFieldInAncestors = findAnalyticsFieldInAncestors("source", props.analyticsContext)
	local v12 = analyticsFieldInAncestors == nil and "" or tostring(analyticsFieldInAncestors)

	local analyticsFieldInAncestors2 = findAnalyticsFieldInAncestors("sourceId", props.analyticsContext)
	local v13 = analyticsFieldInAncestors2 == nil and "" or tostring(analyticsFieldInAncestors2)

	local videoPlaybackContext = props.sduiContext.videoPlaybackContext

	local v14 = React.useMemo(function()
		return {
			videoAnalyticsData = { source = v12, sourceId = v13 },
			getPlaybackSessionId = function()
				if videoPlaybackContext then
					return videoPlaybackContext.videoPlaybackCoordinator.currentPlaybackSessionId
				end

				return nil
			end
		}
	end, { v12, v13, videoPlaybackContext })
	local defaultLoadingImageComponent

	if props.loadingImage == nil or props.loadingImage == "" then
		defaultLoadingImageComponent = props.defaultLoadingImageComponent
	end

	React.useEffect(function()
		if not videoAssetId then
			props.sduiContext.dependencies.logger.reportError(
				SduiCoreSystem.SduiErrors.SduiErrorType.InvalidProps,
				{
					componentType = SduiCoreSystem.SduiComponentType.VideoPlayer,
					propName = "videoAssetId",
					value = props.videoAssetId or "",
					message = "Missing videoAssetId for video player"
				},
				props.sduiContext.appPage
			)
		end

		if not v10 then
			props.sduiContext.dependencies.logger.reportError(
				SduiCoreSystem.SduiErrors.SduiErrorType.InvalidProps,
				{
					componentType = SduiCoreSystem.SduiComponentType.VideoPlayer,
					propName = "playbackBehavior",
					value = props.playbackBehavior,
					message = "Unsupported playbackBehavior for video player"
				},
				props.sduiContext.appPage
			)
		end

		if v12 == "" or v13 == "" then
			props.sduiContext.dependencies.logger.reportError(
				SduiCoreSystem.SduiErrors.SduiErrorType.InvalidProps,
				{
					componentType = SduiCoreSystem.SduiComponentType.VideoPlayer,
					propName = "analyticsData",
					value = "",
					message = "Missing source or sourceId for video player analytics"
				},
				props.sduiContext.appPage
			)
		end
	end, {
		v10,
		props.playbackBehavior,
		props.sduiContext,
		props.videoAssetId,
		v12,
		v13,
		videoAssetId
	})

	if not videoAssetId then
		return nil
	end

	local createElement = React.createElement
	local videoPlayer = VideoUtils.VideoPlayer
	local v15 = {
		video = videoAssetId,
		accessContext = 0,
		trimStartTime = 0,
		trimEndTime = 0,
		musicAssetId = 0,
		musicStartTime = 0,
		thumbnail = 0,
		thumbnailComponentOverride = 0,
		shouldStartPlayback = 0,
		muted = 0,
		looped = 0,
		disableActivation = 0,
		hideCenterPlayButton = 0,
		Size = 0,
		ScaleType = 0,
		cornerRadius = 0,
		onVideoLoaded = 0,
		onVideoLooped = 0,
		onExclusiveVideoEnded = 0,
		onVideoLoadFailed = 0,
		videoAnalyticsContext = 0
	}

	local v16 = if fFlagLuaAppHomeMomentVideoFallback then props.accessContext else nil
	v15.accessContext = v16
	local v17 = if fFlagLuaAppVideoPlayerTrimAndMusic then props.trimStartTime else nil
	v15.trimStartTime = v17
	local v18 = if fFlagLuaAppVideoPlayerTrimAndMusic then props.trimEndTime else nil
	v15.trimEndTime = v18
	local v19 = if fFlagLuaAppVideoPlayerTrimAndMusic then props.musicAssetId else nil
	v15.musicAssetId = v19
	local v20 = if fFlagLuaAppVideoPlayerTrimAndMusic then props.musicStartTime else nil
	v15.musicStartTime = v20
	v15.thumbnail = props.loadingImage
	v15.thumbnailComponentOverride = defaultLoadingImageComponent
	v15.shouldStartPlayback = v9
	v15.muted = v7
	v15.looped = v6
	v15.disableActivation = v8
	v15.hideCenterPlayButton = v8
	v15.Size = UDim2.fromScale(1, 1)
	v15.ScaleType = scaleType
	v15.cornerRadius = props.cornerRadius
	v15.onVideoLoaded = props.onVideoLoaded
	v15.onVideoLooped = props.onVideoLooped

	local v21 = if fFlagPromptsVideoSheetSupport and v11 ~= nil then v11.onExclusiveVideoEnded else nil
	v15.onExclusiveVideoEnded = v21

	local v22 = if fFlagPromptsVideoSheetSupport and v11 ~= nil then v11.onExclusiveVideoLoadFailed else nil
	v15.onVideoLoadFailed = v22

	v15.videoAnalyticsContext = v14
	return createElement(videoPlayer, v15)
end

local function StandaloneSduiVideoPlayer(props)
	local videoAssetId = props.videoAssetId

	if videoAssetId == nil or videoAssetId == "" then
		videoAssetId = nil
	elseif not string.find(videoAssetId, "://", 1, true) then
		videoAssetId = `rbxassetid://{videoAssetId}`
	end

	local v6 = props.disableControls == nil or props.disableControls
	local playbackBehavior = props.playbackBehavior
	local v7 = props.isPlaybackEnabledByClient

	if v7 == nil then
		v7 = (playbackBehavior or v5.PlayWhenReady) == v5.PlayWhenReady
	end

	local v8 = props.loadingImage ~= nil and props.loadingImage ~= ""
		or props.defaultLoadingImageComponent ~= nil
	local v9, v10 = VideoUtils.useExclusiveVideoPlayback(
		v7 and videoAssetId ~= nil,
		props.sduiContext.appPage,
		v8,
		videoAssetId
	)

	local clone = table.clone(props)
	clone.exclusivePlaybackEnabled = v9

	clone.onExclusiveVideoEnded = if v6 then v10 else nil
	clone.onExclusiveVideoLoadFailed = v10

	return React.createElement(SduiVideoPlayer, clone)
end

local function SduiVideoPlayerWithExclusivePlayback(p2)
	if p2.isPlaybackEnabledByClient == nil then
		return React.createElement(StandaloneSduiVideoPlayer, p2)
	end

	return React.createElement(SduiVideoPlayer, p2)
end

if fFlagPromptsVideoSheetSupport then
	return SduiVideoPlayerWithExclusivePlayback
end

return SduiVideoPlayer
