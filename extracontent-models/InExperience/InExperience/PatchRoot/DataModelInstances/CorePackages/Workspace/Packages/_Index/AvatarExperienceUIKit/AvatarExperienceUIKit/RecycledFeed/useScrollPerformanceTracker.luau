local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)

local IntervalPerformanceTracker = require(parent.IntervalPerformanceTracker)
local createScrollIntervalPerformanceTracker = IntervalPerformanceTracker.createScrollIntervalPerformanceTracker

local function useScrollPerformanceTracker(p: string?, instance)
	React.useEffect(function()
		if p == nil or instance == nil then
			return
		end

		local scrollIntervalPerformanceTracker = createScrollIntervalPerformanceTracker(p, instance)
		local canvasPositionChangedConnection = instance:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			if instance.Visible then
				scrollIntervalPerformanceTracker.onScrollTick()
			end
		end)

		return function()
			canvasPositionChangedConnection:Disconnect()
			scrollIntervalPerformanceTracker.cleanup()
		end
	end, { p, instance })
end

return useScrollPerformanceTracker
