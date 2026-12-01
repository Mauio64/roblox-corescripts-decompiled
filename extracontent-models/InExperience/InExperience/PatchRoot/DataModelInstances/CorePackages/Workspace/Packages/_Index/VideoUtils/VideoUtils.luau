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

return {
	FeedVideoPlaybackContext = FeedVideoPlaybackContext,
	VideoPlaybackCoordinator = VideoPlaybackCoordinator,
	ViewportVideoAutoplayMode = ViewportVideoAutoplayMode,
	VideoPlaybackDetectionMethod = VideoPlaybackDetectionMethod,
	VideoPlaybackDetector = VideoPlaybackDetector,
	ViewportVideoAutoplayController = ViewportVideoAutoplayController,
	ViewportVideoAutoplaySync = require(script.ViewportVideoAutoplaySync),
	VideoPlayer = VideoPlayer,
	AnalyticsEnums = require(script.Analytics.Enums),
	VideoLogger = require(script.Analytics.VideoLogger),
	getIsInstanceVisible = require(script.getIsInstanceVisible),
	getPlaybackDetectionMethod = require(script.getPlaybackDetectionMethod),
	isVideoEligibleForPlayability = require(script.isVideoEligibleForPlayability),
	RoundIconButton = require(script.RoundIconButton),
	useCanDevicePlayVideoPreview = require(script.useCanDevicePlayVideoPreview),
	useFeedVideoPlaybackContext = require(script.useFeedVideoPlaybackContext),
	useTagAsViewportAutoplayCandidate = require(script.useTagAsViewportAutoplayCandidate),
	ReadingOrderPosition = ReadingOrderPosition,
	ViewportAutoplayAnchorTileTag = require(script.ViewportAutoplayAnchorTileTag),
	getViewportAutoplayAnchorTileTag = require(script.getViewportAutoplayAnchorTileTag),
	ViewportAutoplayGridCellTag = require(script.ViewportAutoplayGridCellTag),
	ViewportAutoplayColSpanAttribute = require(script.ViewportAutoplayColSpanAttribute),
	ViewportAutoplayCellHorizontalPaddingAttribute = require(script.ViewportAutoplayCellHorizontalPaddingAttribute),
	EdpVideoBlockingConfig = EdpVideoBlockingConfig,
	VideoBlockingHelpers = require(script.VideoBlockingHelpers),
	["jest.config"] = script["jest.config"]
}
