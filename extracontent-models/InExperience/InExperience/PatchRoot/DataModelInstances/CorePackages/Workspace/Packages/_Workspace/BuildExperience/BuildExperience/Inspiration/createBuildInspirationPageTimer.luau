local parent = script:FindFirstAncestor("BuildExperience").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker

local function createBuildInspirationPageTimer(p: string, eventName: string, page: string)
	local loadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(p, {
		eventName = eventName,
		metadata = { page = page }
	})

	loadTimerWithSurfaceLoadTime.start(page)

	if page == "mount" then
		loadTimerWithSurfaceLoadTime.logRenderStarted()
	end

	return loadTimerWithSurfaceLoadTime
end

return createBuildInspirationPageTimer
