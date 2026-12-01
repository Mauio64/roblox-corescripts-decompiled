require(script.Parent.Types)

local function seconds(p: number) -- 13 equivalent calls inferred from this helper
	return math.max(p, 0) / 1000
end

local function fraction(p: number) -- 3 equivalent calls inferred from this helper
	return math.max(p, 0) / 100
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
	warmUpSeconds = seconds(defineFastInt), -- inferred equivalent call
	crossfadeSeconds = seconds(defineFastInt2), -- inferred equivalent call
	trackBlendSeconds = seconds(defineFastInt3), -- inferred equivalent call
	minLoopedPlaySeconds = seconds(defineFastInt4), -- inferred equivalent call
	unknownLengthPlaySeconds = seconds(defineFastInt5), -- inferred equivalent call
	animationLengthTimeoutSeconds = seconds(defineFastInt6), -- inferred equivalent call
	animationLengthPollSeconds = math.max(seconds(defineFastInt7), 0.01), -- inferred equivalent call
	requestedAnimationTimeoutSeconds = seconds(defineFastInt8), -- inferred equivalent call
	failedTileSkipSeconds = seconds(defineFastInt9), -- inferred equivalent call
	spinPeriodSeconds = math.max(seconds(defineFastInt10), 0.1), -- inferred equivalent call
	cameraFieldOfView = math.clamp(defineFastInt11, 1, 120),
	cameraPitch = math.rad(defineFastInt12),
	cameraYaw = math.rad(defineFastInt13),
	spinFramingPadding = fraction(defineFastInt14), -- inferred equivalent call
	animationFramingPadding = fraction(defineFastInt15), -- inferred equivalent call
	rowRefreshSeconds = seconds(defineFastInt16), -- inferred equivalent call
	carouselMinVisibleFraction = fraction(defineFastInt17), -- inferred equivalent call
	rowAdvanceDelaySeconds = seconds(defineFastInt18), -- inferred equivalent call
	startDelaySeconds = seconds(defineFastInt19), -- inferred equivalent call
	telemetrySampleRate = math.clamp(defineFastInt20, 0, 1000)
}
