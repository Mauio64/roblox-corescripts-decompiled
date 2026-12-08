local parent = script.Parent

require(script.Analytics.VideoAnalyticsTypes)
local ViewportVideoAutoplayMode = require(script.ViewportVideoAutoplayMode)
local FeedVideoPlaybackContext = require(script.FeedVideoPlaybackContext)
local VideoPlaybackCoordinator = require(script.VideoPlaybackCoordinator)
local VideoPlaybackDetectionMethod = require(script.VideoPlaybackDetectionMethod)
local VideoPlaybackDetector = require(script.VideoPlaybackDetector)
local ViewportVideoAutoplayController = require(script.ViewportVideoAutoplayController)
local VideoPlayer = require(script.VideoPlayer)
local EdpVideoBlockingConfig = require(script.EdpVideoBlockingConfig)
local ReadingOrderPosition = require(script.ReadingOrderPosition)

local SharedFlags = require(parent.SharedFlags)
local FFlagPromptsVideoSheetSupport = SharedFlags.FFlagPromptsVideoSheetSupport

local VideoUtils = {}
VideoUtils.FeedVideoPlaybackContext = FeedVideoPlaybackContext
VideoUtils.VideoPlaybackCoordinator = VideoPlaybackCoordinator
VideoUtils.ViewportVideoAutoplayMode = ViewportVideoAutoplayMode
VideoUtils.VideoPlaybackDetectionMethod = VideoPlaybackDetectionMethod
VideoUtils.VideoPlaybackDetector = VideoPlaybackDetector
VideoUtils.ViewportVideoAutoplayController = ViewportVideoAutoplayController
VideoUtils.ViewportVideoAutoplaySync = require(script.ViewportVideoAutoplaySync)
VideoUtils.VideoPlayer = VideoPlayer
VideoUtils.AnalyticsEnums = require(script.Analytics.Enums)
VideoUtils.VideoLogger = require(script.Analytics.VideoLogger)
VideoUtils.getIsInstanceVisible = require(script.getIsInstanceVisible)
VideoUtils.getPlaybackDetectionMethod = require(script.getPlaybackDetectionMethod)
VideoUtils.isVideoEligibleForPlayability = require(script.isVideoEligibleForPlayability)
VideoUtils.RoundIconButton = require(script.RoundIconButton)
VideoUtils.useCanDevicePlayVideoPreview = require(script.useCanDevicePlayVideoPreview)
local useExclusiveVideoPlayback

if FFlagPromptsVideoSheetSupport then
	useExclusiveVideoPlayback = require(script.useExclusiveVideoPlayback)
end

VideoUtils.useExclusiveVideoPlayback = useExclusiveVideoPlayback

VideoUtils.useFeedVideoPlaybackContext = require(script.useFeedVideoPlaybackContext)
VideoUtils.useTagAsViewportAutoplayCandidate = require(script.useTagAsViewportAutoplayCandidate)
VideoUtils.ReadingOrderPosition = ReadingOrderPosition
VideoUtils.ViewportAutoplayAnchorTileTag = require(script.ViewportAutoplayAnchorTileTag)
VideoUtils.getViewportAutoplayAnchorTileTag = require(script.getViewportAutoplayAnchorTileTag)
VideoUtils.ViewportAutoplayGridCellTag = require(script.ViewportAutoplayGridCellTag)
VideoUtils.ViewportAutoplayColSpanAttribute = require(script.ViewportAutoplayColSpanAttribute)
VideoUtils.ViewportAutoplayCellHorizontalPaddingAttribute = require(script.ViewportAutoplayCellHorizontalPaddingAttribute)
VideoUtils.EdpVideoBlockingConfig = EdpVideoBlockingConfig
VideoUtils.VideoBlockingHelpers = require(script.VideoBlockingHelpers)
VideoUtils["jest.config"] = script["jest.config"]
return VideoUtils
