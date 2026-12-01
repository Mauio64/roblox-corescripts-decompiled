local module = require("@luauforge/bundled/inW")
require("@luauforge/bundled/iok")

local function restoreOrRevealScrollPosition(current, data, p2)
	local y = data.scrollPosition(false).Y
	local v5 = nil
	local connections = {}
	local thread = nil
	local function stop()
		for k, connection in connections do
			connection:Disconnect()
		end

		table.clear(connections)

		if thread and thread ~= coroutine.running() then
			task.cancel(thread)
		end

		thread = nil
	end
	local function finish()
		stop()
		data.setScrollPosition(current.CanvasPosition)
		data.clearReveal()
	end

	local function revealedY(p3)
		local sectionFrame = data.getSectionFrame(p3)

		if sectionFrame and sectionFrame:IsDescendantOf(current) and sectionFrame.AbsoluteSize.Y > 0 then
			return sectionFrame.AbsolutePosition.Y - current.AbsolutePosition.Y + current.CanvasPosition.Y
		end

		return nil
	end

	local function stepTowardTarget()
		local v6

		if p2 then
			local sectionFrame = data.getSectionFrame(p2)

			if
				sectionFrame
				and sectionFrame:IsDescendantOf(current)
				and sectionFrame.AbsoluteSize.Y > 0
			then
				v6 = sectionFrame.AbsolutePosition.Y - current.AbsolutePosition.Y + current.CanvasPosition.Y
			end
		else
			v6 = y
		end

		if v6 == nil then
			return
		end

		local v7 = math.min(v6, (math.max(current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y, 0)))

		if math.abs(v7 - current.CanvasPosition.Y) >= 1 then
			v5 = v7
			current.CanvasPosition = Vector2.new(0, v7)
		end

		if not p2 and v6 <= v7 then
			stop()
			data.setScrollPosition(current.CanvasPosition)
			data.clearReveal()
		end
	end

	table.insert(connections, current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if v5 ~= nil and math.abs(current.CanvasPosition.Y - v5) < 1 then
			return
		end

		stop()
		data.clearReveal()
	end))

	table.insert(
		connections,
		current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(stepTowardTarget)
	)
	table.insert(
		connections,
		current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(stepTowardTarget)
	)

	thread = task.delay(1, finish)
	stepTowardTarget()
	return stop
end

local function useSidebarScrollPosition(p2, p3, p4, p5, p6, p7)
	module.useEffect(function()
		local current = p2.current

		if not current then
			return nil
		end

		if p4 and not p5 then
			if p6 then
				p3.clearReveal()
			end

			return nil
		end

		return restoreOrRevealScrollPosition(current, p3, p4)
	end, { p7, p3, p4, p5, p6 })
end

return useSidebarScrollPosition
