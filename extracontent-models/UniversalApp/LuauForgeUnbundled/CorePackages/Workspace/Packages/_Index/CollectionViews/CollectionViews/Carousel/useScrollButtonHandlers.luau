local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/React")
local ArgCheck = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/ArgCheck")
local fFlagFixCarouselScrollButtonPosition = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/SharedFlags").FFlagFixCarouselScrollButtonPosition

local function useScrollButtonHandlers(p2, p3, p4, p5, object, p6, value)
	ArgCheck.assert(p5 >= 1)
	ArgCheck.assert(p3 >= 0)

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(p4)

	local ref = React.useRef(0)
	local v5 = math.max(0, p3 - p5)

	local ref2 = React.useRef(nil)

	local v6 = React.useCallback(function(p7)
		ref.current = math.max(0, (math.min(v5, p7)))
		return ref.current
	end, { v5, ref })

	local v7 = React.useCallback(function()
		if p4 then
			local v8

			if fFlagFixCarouselScrollButtonPosition then
				local current = p2.current

				if current == nil or not (current.AbsoluteWindowSize.X > 0) then
					v8 = false
				else
					local v9 = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
					v8 = v9 > 0 and v9 <= current.CanvasPosition.X
				end
			end

			setState(ref.current > 0)
			local v10

			if fFlagFixCarouselScrollButtonPosition then
				v10 = ref.current < v5 and not v8
			else
				v10 = ref.current < v5
			end

			setState2(v10)
		else
			setState(false)
			setState2(false)
		end
	end, { p4, v5, ref })

	local v8 = React.useCallback(function(p7, p8)
		local current = p2.current

		if current ~= nil then
			local v9 = p7 * (object:getValue().X + p6)
			local canvasPosition = current.CanvasPosition
			local vector2 = Vector2.new(v9, canvasPosition.Y)

			if p8 and not UserGameSettings.ReducedMotion then
				if ref2.current then
					ref2.current:Cancel()
				end

				local tween = TweenService:Create(
					current,
					TweenInfo.new(value or 0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut),
					{ CanvasPosition = vector2 }
				)

				if not fFlagFixCarouselScrollButtonPosition then
					ref2.current = tween:Play()
					return
				end

				ref2.current = tween
				local completedConnection = nil
				completedConnection = tween.Completed:Connect(function()
					completedConnection:Disconnect()

					if ref2.current ~= tween then
						return
					end

					ref2.current = nil
					v7()
				end)
				tween:Play()
			else
				current.CanvasPosition = vector2
				v7()
			end
		end
	end, { v7, object, p6, ref2, value, p2 })

	local v9 = React.useCallback(function()
		v8(v6(ref.current - p5), true)
	end, { v8, v6, p5, ref })

	local v10 = React.useCallback(function()
		v8(v6(ref.current + p5), true)
	end, { v8, v6, p5, ref })

	local function fn()
		v6(ref.current)

		if p4 then
			v8(ref.current)
		end

		v7()
	end

	React.useEffect(fn, {
		v6,
		v8,
		p4,
		if fFlagFixCarouselScrollButtonPosition then v7 else nil
	})

	local useEffect2 = React.useEffect
	local function fn2()
		if not p4 then
			return nil
		end

		local connections = {}

		if p2.current ~= nil then
			local current = p2.current
			table.insert(connections, current:GetPropertyChangedSignal("CanvasSize"):Connect(function()
				v6(ref.current)
				v8(ref.current)
				v7()
			end))

			table.insert(connections, current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				if fFlagFixCarouselScrollButtonPosition then
					if ref2.current == nil then
						local v13 = object:getValue().X + p6
						v6(not (v13 > 0) and 0 or current.CanvasPosition.X / v13)
					end
				else
					v6(ref.current)
				end

				v7()
			end))
		end

		return function()
			for k, connection in connections do
				connection:Disconnect()
			end
		end
	end

	local v14 = if fFlagFixCarouselScrollButtonPosition then v7 else nil
	local v15 = if fFlagFixCarouselScrollButtonPosition then object else nil
	local v16 = if fFlagFixCarouselScrollButtonPosition then p6 else nil
	useEffect2(fn2, {
		v8,
		ref,
		p2,
		p4,
		v6,
		v14,
		v15,
		v16,
		if fFlagFixCarouselScrollButtonPosition then ref2 else nil
	})

	return v9, v10, state, state2
end

return useScrollButtonHandlers
