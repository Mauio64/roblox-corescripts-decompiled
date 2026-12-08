local ModelViewport = script:FindFirstAncestor("ModelViewport")

require(ModelViewport.Types)

local frozen = table.freeze({
	ambient = Color3.fromRGB(170, 170, 170),
	lightColor = Color3.fromRGB(250, 250, 250),
	lightDirection = Vector3.new(-0.5, 0.2, 0.2)
})

return {
	DefaultFieldOfViewDeg = 30,
	DefaultPadding = 1.05,
	DefaultDegreesPerPixel = 0.5,
	PitchHardLimitDeg = 85,
	DefaultTransitionEasingStyle = Enum.EasingStyle.Quad,
	DefaultTransitionEasingDirection = Enum.EasingDirection.InOut,
	ZoomBasePerStep = 1.15,
	PinchPixelsPerZoomStep = 50,
	GamepadDeadzone = 0.2,
	GamepadYawDegPerSecond = 120,
	GamepadPitchDegPerSecond = 90,
	GamepadZoomStepsPerSecond = 4,
	GamepadZoomAxisThreshold = 0.5,
	DefaultLighting = frozen
}
