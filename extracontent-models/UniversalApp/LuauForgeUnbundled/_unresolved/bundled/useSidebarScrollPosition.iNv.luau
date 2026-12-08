local module = require("@luauforge/bundled/iMu")
require("@luauforge/bundled/iNg")

local function canvasY(ancestor, instance)
	if not (instance and instance:IsDescendantOf(ancestor) and instance.AbsoluteSize.Y > 0) then
		return nil
	end

	local guiObject = instance

	while guiObject.Parent ~= ancestor do
		guiObject = guiObject.Parent
	end

	if guiObject:IsA("GuiObject") then
		return instance.AbsolutePosition.Y - guiObject.AbsolutePosition.Y + guiObject.Position.Y.Offset
	end

	return nil
end

local function restoreOrRevealScrollPosition(current, data, p2)
	local y = data.scrollPosition(false).Y
	local v5 = nil
	local connections = {}
	local thread = nil

	local flag = false

	local flag2 = false
	local v6 = false
	local function stop()
		flag = true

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
	local function step()
		local v7 = math.max(current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y, 0)
		local v8 = if p2 then canvasY(current, data.getSectionFrame(p2)) else y

		if v8 == nil then
			return
		end

		local v9 = math.min(v8, v7)

		if math.abs(v9 - current.CanvasPosition.Y) >= 1 then
			v5 = v9
			current.CanvasPosition = Vector2.new(0, v9)
		end

		if not p2 and v8 <= v9 then
			stop()
			data.setScrollPosition(current.CanvasPosition)
			data.clearReveal()
		end
	end
	local function stepTowardTarget()
		if flag then
			return
		end

		if flag2 then
			v6 = true
			return
		end

		flag2 = true

		repeat
			v6 = false
			step()
		until flag or not v6

		flag2 = false
	end

	table.insert(connections, current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if flag or flag2 or v5 ~= nil and math.abs(current.CanvasPosition.Y - v5) < 1 then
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

	if flag then
		return stop
	end

	if flag2 then
		v6 = true
	else
		flag2 = true

		repeat
			v6 = false
			step()
		until flag or not v6

		flag2 = false
	end

	return stop
end

local function scrollUpToHeading(current, p2, current2)
	local v5 = math.max(current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y, 0)
	local y = current.CanvasPosition.Y
	local v6 = math.min(y, canvasY(current, current2) or y, v5)

	if y - v6 >= 1 then
		current.CanvasPosition = Vector2.new(0, v6)
	end

	p2.setScrollPosition(current.CanvasPosition)
	p2.clearReveal()
end

local function useSidebarScrollPosition(p2, p3, p4, p5, p6, current, p7)
	local ref = module.useRef(nil)
	module.useEffect(function()
		local current2 = p2.current

		if not current2 then
			return nil
		end

		if p4 and not p5 then
			if p6 then
				p3.clearReveal()
			end

			return nil
		else
			local v5 = restoreOrRevealScrollPosition(current2, p3, p4)
			ref.current = v5
			return v5
		end
	end, { p3, p4, p5, p6 })

	local ref2 = module.useRef(current)
	module.useEffect(function()
		if current == ref2.current then
			return
		end

		ref2.current = current
		local current2 = p2.current

		if not current2 then
			return
		end

		local current3 = ref.current

		if current3 then
			current3()
		end

		scrollUpToHeading(current2, p3, p7.current)
	end, { current, p3, p2, p7 })
end

return useSidebarScrollPosition
