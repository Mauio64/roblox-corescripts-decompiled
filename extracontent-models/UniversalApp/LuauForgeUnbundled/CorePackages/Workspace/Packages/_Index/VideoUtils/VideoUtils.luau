require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/Analytics/VideoAnalyticsTypes")
local module = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportVideoAutoplayMode")
local module2 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/FeedVideoPlaybackContext")
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlaybackCoordinator")
local module4 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlaybackDetectionMethod")
local module5 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlaybackDetector")
local module6 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportVideoAutoplayController")
local module7 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlayer")
local module8 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/EdpVideoBlockingConfig")
local module9 = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ReadingOrderPosition")

local fFlagPromptsVideoSheetSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagPromptsVideoSheetSupport

local v5 = {
	FeedVideoPlaybackContext = module2,
	VideoPlaybackCoordinator = module3,
	ViewportVideoAutoplayMode = module,
	VideoPlaybackDetectionMethod = module4,
	VideoPlaybackDetector = module5,
	ViewportVideoAutoplayController = module6,
	ViewportVideoAutoplaySync = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportVideoAutoplaySync"),
	VideoPlayer = module7,
	AnalyticsEnums = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/Analytics/Enums"),
	VideoLogger = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/Analytics/VideoLogger"),
	getIsInstanceVisible = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/getIsInstanceVisible"),
	getPlaybackDetectionMethod = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/getPlaybackDetectionMethod"),
	isVideoEligibleForPlayability = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/isVideoEligibleForPlayability"),
	RoundIconButton = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/RoundIconButton"),
	useCanDevicePlayVideoPreview = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/useCanDevicePlayVideoPreview"),
	useExclusiveVideoPlayback = 0,
	useFeedVideoPlaybackContext = 0,
	useTagAsViewportAutoplayCandidate = 0,
	ReadingOrderPosition = 0,
	ViewportAutoplayAnchorTileTag = 0,
	getViewportAutoplayAnchorTileTag = 0,
	ViewportAutoplayGridCellTag = 0,
	ViewportAutoplayColSpanAttribute = 0,
	ViewportAutoplayCellHorizontalPaddingAttribute = 0,
	EdpVideoBlockingConfig = 0,
	VideoBlockingHelpers = 0
}

local v6 = if fFlagPromptsVideoSheetSupport then require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/useExclusiveVideoPlayback") else nil
v5.useExclusiveVideoPlayback = v6

v5.useFeedVideoPlaybackContext = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/useFeedVideoPlaybackContext")
v5.useTagAsViewportAutoplayCandidate = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/useTagAsViewportAutoplayCandidate")
v5.ReadingOrderPosition = module9
v5.ViewportAutoplayAnchorTileTag = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayAnchorTileTag")
v5.getViewportAutoplayAnchorTileTag = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/getViewportAutoplayAnchorTileTag")
v5.ViewportAutoplayGridCellTag = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayGridCellTag")
v5.ViewportAutoplayColSpanAttribute = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayColSpanAttribute")
v5.ViewportAutoplayCellHorizontalPaddingAttribute = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayCellHorizontalPaddingAttribute")
v5.EdpVideoBlockingConfig = module8
v5.VideoBlockingHelpers = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoBlockingHelpers")
return v5
