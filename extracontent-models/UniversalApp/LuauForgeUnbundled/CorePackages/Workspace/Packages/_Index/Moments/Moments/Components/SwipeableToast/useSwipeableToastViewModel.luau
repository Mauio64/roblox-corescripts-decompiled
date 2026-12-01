local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/Constants")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/SwipeableToastView")
local createSwipeMachine = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/createSwipeMachine")
local swipeMath = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/swipeMath")
local pagerPressBlockers = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/VerticalPager/pagerPressBlockers")
local snapMath = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/VerticalPager/snapMath")
local useTouchScrollEnabled = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useTouchScrollEnabled")

local usePreferences = Foundation.Hooks.usePreferences

local function isWithin(p2, p3): boolean
	local absolutePosition = p2.AbsolutePosition
	local absoluteSize = p2.AbsoluteSize
	return p3.X >= absolutePosition.X
		and p3.X <= absolutePosition.X + absoluteSize.X
		and p3.Y >= absolutePosition.Y
		and p3.Y <= absolutePosition.Y + absoluteSize.Y
end

local function useSwipeableToastViewModel(current)
	local reducedMotion = usePreferences().reducedMotion
	local v5 = useTouchScrollEnabled()

	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(0)

	local layout = swipeMath.createLayout(current.hostSize.X, current.width, current.restTop, state2)
	local ref = React.useRef(layout)
	ref.current = layout

	local ref2 = React.useRef(current)
	ref2.current = current

	local v6 = React.useState(function()
		return createSwipeMachine(reducedMotion)
	end)

	v6.setReducedMotion(reducedMotion)

	local v7, v8 = React.useBinding(0)
	local v9, v10 = React.useBinding(false)
	local v11, v12 = React.useBinding(false)
	local v13, v14 = React.useBinding(false)

	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(0)

	local v15 = React.useMemo(function()
		local flag = false
		local heartbeatConnection = nil
		local thread = nil
		local v16 = nil
		local fn

		local function canvasFor(p2)
			local current2 = ref.current

			if p2 == "exit" then
				return current2.exit
			end

			return current2.rest
		end

		local function offsetFor(p2)
			local offsetForCanvas = swipeMath.offsetForCanvas
			local current2 = ref.current
			local v17 = if p2 == "exit" then current2.exit else current2.rest

			return offsetForCanvas(v17, ref.current)
		end

		local function stopSpring()
			if heartbeatConnection then
				heartbeatConnection:Disconnect()
				heartbeatConnection = nil
			end
		end

		local function stopTimer()
			if thread then
				task.cancel(thread)
				thread = nil
			end
		end

		local function startSpring(state3, target, p2)
			if heartbeatConnection then
				heartbeatConnection:Disconnect()
				heartbeatConnection = nil
			end

			local y = state3.CanvasPosition.Y
			local v17 = swipeMath.offsetForCanvas(y, ref.current)
			local v18 = p2 * swipeMath.offsetSlope(y, ref.current)
			state3:ResetScrollVelocity()
			heartbeatConnection = RunService.Heartbeat:Connect(function(dt)
				state3:ResetScrollVelocity()
				local offsetForCanvas = swipeMath.offsetForCanvas
				local current2 = ref.current
				local v20 = if target == "exit" then current2.exit else current2.rest

				local v21 = offsetForCanvas(v20, ref.current)

				v17, v18 = snapMath.advanceCriticalDampedSpring(
					v17,
					v18,
					v21,
					math.min(dt, Constants.MAX_SPRING_DELTA),
					Constants.ANIMATION_SPEED
				)
				local v22

				if math.abs(v21 - v17) < Constants.POSITION_THRESHOLD then
					v22 = math.abs(v18) < Constants.VELOCITY_THRESHOLD
				else
					v22 = false
				end

				if v22 then
					v17 = v21
				end

				local v23

				if v22 then
					local current3 = ref.current
					v23 = if target == "exit" then current3.exit else current3.rest
				else
					v23 = swipeMath.canvasForOffset(v17, ref.current)
				end

				state3.CanvasPosition = Vector2.new(0, v23)
				v8(state3.CanvasPosition.Y)

				if v22 or target == "exit" and swipeMath.isOffscreen(v23, ref.current) then
					if heartbeatConnection then
						heartbeatConnection:Disconnect()
						heartbeatConnection = nil
					end

					fn(v6.settled())
				end
			end)
		end

		local function syncInteractive()
			local phase = v6.getPhase()
			local v17 = phase == "resting" or phase == "dragging" or phase == "settling"

			if v17 and v16 == nil and state then
				v16 = pagerPressBlockers.register(state)
			elseif not v17 and v16 ~= nil then
				v16()
				v16 = nil
			end

			v14(v17)
		end

		fn = function(items)
			if flag then
				return
			end

			for k, item in items do
				local kind = item.kind

				if kind == "expand" then
					v10(true)
				elseif kind == "collapse" then
					v10(false)
				elseif kind == "jump" then
					if heartbeatConnection then
						heartbeatConnection:Disconnect()
						heartbeatConnection = nil
					end

					v12(true)

					if state then
						state:ResetScrollVelocity()
						local v17 = state
						local newVector2 = Vector2.new
						local target = item.target or "rest"
						local current2 = ref.current
						local v19 = if target == "exit" then current2.exit else current2.rest

						v17.CanvasPosition = newVector2(0, v19)
						v8(state.CanvasPosition.Y)
					end
				elseif kind == "spring" then
					v12(true)

					if state then
						local v17 = not item.carryVelocity and 0 or ref4.current
						startSpring(state, item.target or "rest", v17)
					end
				elseif kind == "stopSpring" then
					if heartbeatConnection then
						heartbeatConnection:Disconnect()
						heartbeatConnection = nil
					end
				elseif kind == "dismiss" then
					ref2.current.onDismiss()
				elseif kind == "exited" then
					v12(false)
					ref2.current.onExited()
				elseif kind == "pauseTimer" then
					if thread then
						task.cancel(thread)
						thread = nil
					end
				elseif kind == "restartTimer" then
					if thread then
						task.cancel(thread)
						thread = nil
					end

					thread = task.delay(ref2.current.duration, function()
						thread = nil

						if not flag then
							ref2.current.onDismiss()
						end
					end)
				end
			end

			if not flag then
				syncInteractive()
			end
		end

		return {
			runActions = fn,
			syncInteractive = syncInteractive,
			dispose = function()
				flag = true

				if heartbeatConnection then
					heartbeatConnection:Disconnect()
					heartbeatConnection = nil
				end

				if thread then
					task.cancel(thread)
					thread = nil
				end

				if v16 ~= nil then
					v16()
					v16 = nil
				end
			end
		}
	end, { state, v6 })

	React.useEffect(function()
		v15.syncInteractive()
		return v15.dispose
	end, { v15 })
	local v16 = state2 > 0
	React.useEffect(function()
		if state and v16 then
			v15.runActions(v6.start())
		end
	end, { v15, v6, v16, state })

	React.useEffect(function()
		if current.isExiting then
			v15.runActions(v6.requestExit())
		end
	end, { v15, v6, current.isExiting })

	React.useEffect(function()
		local v17 = state

		if not v17 then
			return nil
		end

		local inputBeganConnection = UserInputService.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				and ref3.current == nil
				and v13:getValue()
			then
				local v18 = v17
				local position = input.Position
				local absolutePosition = v18.AbsolutePosition
				local absoluteSize = v18.AbsoluteSize
				local v19

				if
					position.X >= absolutePosition.X
					and position.X <= absolutePosition.X + absoluteSize.X
					and position.Y >= absolutePosition.Y
				then
					v19 = position.Y <= absolutePosition.Y + absoluteSize.Y
				else
					v19 = false
				end

				if v19 then
					ref3.current = { input = input, canvasY = v17.CanvasPosition.Y }
					v15.runActions(v6.press())
				end
			end
		end)

		local inputEndedConnection = UserInputService.InputEnded:Connect(function(input)
			local current2 = ref3.current

			if current2 == nil or current2.input ~= input then
				return
			end

			ref3.current = nil
			local y = v17:GetScrollVelocity().Y
			ref4.current = y
			local current3 = ref.current
			local y2 = v17.CanvasPosition.Y
			local offsetForCanvas = swipeMath.offsetForCanvas(y2, current3)

			local v18 = y * swipeMath.offsetSlope(y2, current3)
			v15.runActions(v6.release(swipeMath.resolveRelease(offsetForCanvas, v18, current3.cardHeight)))
		end)

		return function()
			inputBeganConnection:Disconnect()
			inputEndedConnection:Disconnect()

			if ref3.current ~= nil then
				ref3.current = nil
				ref4.current = 0
				v15.runActions(v6.release("rest"))
			end
		end
	end, { v15, v6, state })

	local v17 = React.useCallback(function(p2)
		local y = p2.CanvasPosition.Y
		v8(y)
		local current2 = ref3.current

		if current2 ~= nil and math.abs(y - current2.canvasY) > Constants.POSITION_THRESHOLD then
			v15.runActions(v6.scroll())
		end
	end, { v15, v6 })

	local v18 = React.useCallback(function(p2)
		setState2(p2.AbsoluteSize.Y)
	end, {})

	return {
		scrollerRef = setState,
		scrollerPosition = v9:map(function(p2)
			if p2 then
				return (UDim2.new())
			end

			return (UDim2.fromOffset(layout.restLeft, layout.restTop))
		end),
		scrollerSize = v9:map(function(p2)
			if p2 then
				return (UDim2.fromScale(1, 1))
			end

			return (UDim2.fromOffset(layout.width, layout.cardHeight))
		end),
		canvasSize = UDim2.new(0, 0, 1, layout.exit),
		scrollingEnabled = v13:map(function(p2)
			return p2 and v5
		end),
		onCanvasPositionChanged = v17,
		cardPosition = React.joinBindings({ canvasY = v7, expanded = v9 }):map(function(p2)
			local cardCanvasPosition, v19 = swipeMath.cardCanvasPosition(p2.canvasY, p2.expanded, layout)
			return UDim2.fromOffset(cardCanvasPosition, v19)
		end),
		cardVisible = v11,
		cardWidth = current.width,
		onCardSizeChanged = v18,
		card = current.card,
		ZIndex = current.ZIndex
	}
end

return useSwipeableToastViewModel
