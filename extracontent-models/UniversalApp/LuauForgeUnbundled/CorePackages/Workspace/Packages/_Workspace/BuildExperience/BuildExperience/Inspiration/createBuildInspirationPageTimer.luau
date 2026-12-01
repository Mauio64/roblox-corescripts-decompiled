local sduiSurfaceLoadTimeTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiSharedUtilities").SduiSurfaceLoadTimeTracker

local function createBuildInspirationPageTimer(p2, p3, p4)
	local loadTimerWithSurfaceLoadTime = sduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(p2, {
		eventName = p3,
		metadata = { page = p4 }
	})

	loadTimerWithSurfaceLoadTime.start(p4)

	if p4 == "mount" then
		loadTimerWithSurfaceLoadTime.logRenderStarted()
	end

	return loadTimerWithSurfaceLoadTime
end

return createBuildInspirationPageTimer
