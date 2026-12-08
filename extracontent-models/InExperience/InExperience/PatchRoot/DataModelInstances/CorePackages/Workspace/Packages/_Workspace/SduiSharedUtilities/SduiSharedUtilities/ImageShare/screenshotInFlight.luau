local v = false
local ScreenshotInFlight = {}

function ScreenshotInFlight.isInFlight()
	return v
end

function ScreenshotInFlight.setInFlight(flag: boolean)
	v = flag
end

return ScreenshotInFlight
