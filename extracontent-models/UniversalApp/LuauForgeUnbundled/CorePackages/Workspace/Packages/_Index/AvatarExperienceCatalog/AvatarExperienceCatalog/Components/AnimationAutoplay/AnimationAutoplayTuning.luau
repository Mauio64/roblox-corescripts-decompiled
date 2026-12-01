require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Components/AnimationAutoplay/Types")

local function seconds(p2)
	return math.max(p2, 0) / 1000
end

local function fraction(p2)
	return math.max(p2, 0) / 100
end

local defineFastInt = game:DefineFastInt("AXAutoplayWarmUpMs", 300)

local defineFastInt2 = game:DefineFastInt("AXAutoplayCrossfadeMs", 350)

local defineFastInt3 = game:DefineFastInt("AXAutoplayTrackBlendMs", 100)

local defineFastInt4 = game:DefineFastInt("AXAutoplayMinLoopedPlayMs", 2000)

local defineFastInt5 = game:DefineFastInt("AXAutoplayUnknownLengthPlayMs", 2000)

local defineFastInt6 = game:DefineFastInt("AXAutoplayAnimationLengthTimeoutMs", 3000)
local defineFastInt7 = game:DefineFastInt("AXAutoplayAnimationLengthPollMs", 50)

local defineFastInt8 = game:DefineFastInt("AXAutoplayRequestedAnimationTimeoutMs", 5000)

local defineFastInt9 = game:DefineFastInt("AXAutoplayFailedTileSkipMs", 0)

local defineFastInt10 = game:DefineFastInt("AXAutoplaySpinPeriodMs", 5000)
local defineFastInt11 = game:DefineFastInt("AXAutoplayCameraFieldOfView", 30)

local defineFastInt12 = game:DefineFastInt("AXAutoplayCameraPitchDegrees", 5)
local defineFastInt13 = game:DefineFastInt("AXAutoplayCameraYawDegrees", 0)

local defineFastInt14 = game:DefineFastInt("AXAutoplaySpinFramingPaddingPercent", 105)
local defineFastInt15 = game:DefineFastInt("AXAutoplayAnimationFramingPaddingPercent", 125)

local defineFastInt16 = game:DefineFastInt("AXAutoplayRowRefreshMs", 100)

local defineFastInt17 = game:DefineFastInt("AXAutoplayCarouselMinVisiblePercent", 50)

local defineFastInt18 = game:DefineFastInt("AXAutoplayRowAdvanceDelayMs", 0)

local defineFastInt19 = game:DefineFastInt("AXAutoplayStartDelayMs", 250)

local defineFastInt20 = game:DefineFastInt("AXAutoplayTelemetrySampleRate", 0)
return {
	warmUpSeconds = math.max(defineFastInt, 0) / 1000,
	crossfadeSeconds = math.max(defineFastInt2, 0) / 1000,
	trackBlendSeconds = math.max(defineFastInt3, 0) / 1000,
	minLoopedPlaySeconds = math.max(defineFastInt4, 0) / 1000,
	unknownLengthPlaySeconds = math.max(defineFastInt5, 0) / 1000,
	animationLengthTimeoutSeconds = math.max(defineFastInt6, 0) / 1000,
	animationLengthPollSeconds = math.max(math.max(defineFastInt7, 0) / 1000, 0.01),
	requestedAnimationTimeoutSeconds = math.max(defineFastInt8, 0) / 1000,
	failedTileSkipSeconds = math.max(defineFastInt9, 0) / 1000,
	spinPeriodSeconds = math.max(math.max(defineFastInt10, 0) / 1000, 0.1),
	cameraFieldOfView = math.clamp(defineFastInt11, 1, 120),
	cameraPitch = math.rad(defineFastInt12),
	cameraYaw = math.rad(defineFastInt13),
	spinFramingPadding = math.max(defineFastInt14, 0) / 100,
	animationFramingPadding = math.max(defineFastInt15, 0) / 100,
	rowRefreshSeconds = math.max(defineFastInt16, 0) / 1000,
	carouselMinVisibleFraction = math.max(defineFastInt17, 0) / 100,
	rowAdvanceDelaySeconds = math.max(defineFastInt18, 0) / 1000,
	startDelaySeconds = math.max(defineFastInt19, 0) / 1000,
	telemetrySampleRate = math.clamp(defineFastInt20, 0, 1000)
}
