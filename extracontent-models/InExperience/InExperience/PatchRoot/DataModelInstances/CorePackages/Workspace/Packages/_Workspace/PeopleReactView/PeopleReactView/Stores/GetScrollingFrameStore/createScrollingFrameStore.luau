local parent = script:FindFirstAncestor("PeopleReactView").Parent

local Signals = require(parent.Signals)

local function createScrollingFrameStore()
	local signal, v = Signals.createSignal(0)
	local signal2, v2 = Signals.createSignal(0)
	local signal3, v3 = Signals.createSignal(0)
	local signal4, setCanvasPositionYOffset = Signals.createSignal(0)

	local absolutePositionChangedConnection = nil
	local absoluteSizeChangedConnection = nil
	local canvasPositionChangedConnection = nil
	return {
		getAbsolutePositionY = signal,
		getAbsoluteSizeY = signal2,
		getCanvasPositionY = Signals.createComputed(function(p)
			return signal3(p) + signal4(p)
		end),
		setScrollingFrame = function(instance)
			if absolutePositionChangedConnection then
				absolutePositionChangedConnection:Disconnect()
			end

			if absoluteSizeChangedConnection then
				absoluteSizeChangedConnection:Disconnect()
			end

			if canvasPositionChangedConnection then
				canvasPositionChangedConnection:Disconnect()
			end

			v(instance.AbsolutePosition.Y)
			v2(instance.AbsoluteSize.Y)
			v3(instance.CanvasPosition.Y)

			absolutePositionChangedConnection = instance:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
				v(instance.AbsolutePosition.Y)
			end)

			absoluteSizeChangedConnection = instance:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				v2(instance.AbsoluteSize.Y)
			end)

			canvasPositionChangedConnection = instance:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				v3(instance.CanvasPosition.Y)
			end)
		end,
		setCanvasPositionYOffset = setCanvasPositionYOffset,
		cleanUp = function()
			if absolutePositionChangedConnection then
				absolutePositionChangedConnection:Disconnect()
			end

			if absoluteSizeChangedConnection then
				absoluteSizeChangedConnection:Disconnect()
			end

			if canvasPositionChangedConnection then
				canvasPositionChangedConnection:Disconnect()
			end
		end
	}
end

return createScrollingFrameStore
