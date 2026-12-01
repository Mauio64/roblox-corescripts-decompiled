local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Constants = require(script.Parent.Constants)
require(script.Parent.SwipeableToastView)
local createSwipeMachine = require(script.Parent.createSwipeMachine)
local swipeMath = require(script.Parent.swipeMath)
local pagerPressBlockers = require(Moments.Components.VerticalPager.pagerPressBlockers)
local snapMath = require(Moments.Components.VerticalPager.snapMath)
local useTouchScrollEnabled = require(Moments.Hooks.useTouchScrollEnabled)

local usePreferences = Foundation.Hooks.usePreferences

local function isWithin(p, position: Vector3): boolean -- 1 equivalent call inferred from this helper
	local absolutePosition = p.AbsolutePosition
	local absoluteSize = p.AbsoluteSize
	return position.X >= absolutePosition.X
		and position.X <= absolutePosition.X + absoluteSize.X
		and position.Y >= absolutePosition.Y
		and position.Y <= absolutePosition.Y + absoluteSize.Y
end

local function useSwipeableToastViewModel(current)
	local reducedMotion = usePreferences().reducedMotion
	local v = useTouchScrollEnabled()

	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(0)

	local layout = swipeMath.createLayout(current.hostSize.X, current.width, current.restTop, state2)
	local ref = React.useRef(layout)
	ref.current = layout

	local ref2 = React.useRef(current)
	ref2.current = current

	local v2 = React.useState(function()
		return createSwipeMachine(reducedMotion)
	end)

	v2.setReducedMotion(reducedMotion)

	local canvasY, v3 = React.useBinding(0)
	local expanded, v4 = React.useBinding(false)
	local cardVisible, v5 = React.useBinding(false)
	local v6, v7 = React.useBinding(false)

	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(0)

	local v8 = React.useMemo(function()
		local flag = false
		local heartbeatConnection = nil
		local thread = nil
		local v8 = nil
		local fn

		local function canvasFor(p) -- 3 equivalent calls inferred from this helper
			local current2 = ref.current

			if p == "exit" then
				return current2.exit
			end

			return current2.rest
		end

		local function offsetFor(p) -- 1 equivalent call inferred from this helper
			return swipeMath.offsetForCanvas(canvasFor(p), ref.current) -- inferred equivalent call
		end

		local function stopSpring() -- 5 equivalent calls inferred from this helper
			if heartbeatConnection then
				heartbeatConnection:Disconnect()
				heartbeatConnection = nil
			end
		end

		local function stopTimer() -- 3 equivalent calls inferred from this helper
			if thread then
				task.cancel(thread)
				thread = nil
			end
		end

		local function startSpring(state3, target, p: number)
			stopSpring() -- inferred equivalent call
			local y = state3.CanvasPosition.Y
			local v9 = swipeMath.offsetForCanvas(y, ref.current)
			local v10 = p * swipeMath.offsetSlope(y, ref.current)
			state3:ResetScrollVelocity()
			heartbeatConnection = RunService.Heartbeat:Connect(function(dt: number)
				state3:ResetScrollVelocity()
				local v11 = offsetFor(target) -- inferred equivalent call
				v9, v10 = snapMath.advanceCriticalDampedSpring(
					v9,
					v10,
					v11,
					math.min(dt, Constants.MAX_SPRING_DELTA),
					Constants.ANIMATION_SPEED
				)
				local v12

				if math.abs(v11 - v9) < Constants.POSITION_THRESHOLD then
					v12 = math.abs(v10) < Constants.VELOCITY_THRESHOLD
				else
					v12 = false
				end

				if v12 then
					v9 = v11
				end

				local v13

				if v12 then
					v13 = canvasFor(target) -- inferred equivalent call
				else
					v13 = swipeMath.canvasForOffset(v9, ref.current)
				end

				state3.CanvasPosition = Vector2.new(0, v13)
				v3(state3.CanvasPosition.Y)

				if v12 or target == "exit" and swipeMath.isOffscreen(v13, ref.current) then
					stopSpring() -- inferred equivalent call
					fn(v2.settled())
				end
			end)
		end

		local function syncInteractive()
			local phase = v2.getPhase()
			local v9 = phase == "resting" or phase == "dragging" or phase == "settling"

			if v9 and v8 == nil and state then
				v8 = pagerPressBlockers.register(state)
			elseif not v9 and v8 ~= nil then
				v8()
				v8 = nil
			end

			v7(v9)
		end

		fn = function(items)
			if flag then
				return
			end

			for _, item in items do
				local kind = item.kind

				if kind == "expand" then
					v4(true)
				elseif kind == "collapse" then
					v4(false)
				elseif kind == "jump" then
					stopSpring() -- inferred equivalent call
					v5(true)

					if state then
						state:ResetScrollVelocity()
						state.CanvasPosition = Vector2.new(0, canvasFor(item.target or "rest")) -- inferred equivalent call
						v3(state.CanvasPosition.Y)
					end
				elseif kind == "spring" then
					v5(true)

					if state then
						local v9 = not item.carryVelocity and 0 or ref4.current
						startSpring(state, item.target or "rest", v9)
					end
				elseif kind == "stopSpring" then
					stopSpring() -- inferred equivalent call
				elseif kind == "dismiss" then
					ref2.current.onDismiss()
				elseif kind == "exited" then
					v5(false)
					ref2.current.onExited()
				elseif kind == "pauseTimer" then
					stopTimer() -- inferred equivalent call
				elseif kind == "restartTimer" then
					stopTimer() -- inferred equivalent call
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
				stopSpring() -- inferred equivalent call
				stopTimer() -- inferred equivalent call

				if v8 ~= nil then
					v8()
					v8 = nil
				end
			end
		}
	end, { state, v2 })

	React.useEffect(function()
		v8.syncInteractive()
		return v8.dispose
	end, { v8 })
	local v9 = state2 > 0
	React.useEffect(function()
		if state and v9 then
			v8.runActions(v2.start())
		end
	end, { v8, v2, v9, state })

	React.useEffect(function()
		if current.isExiting then
			v8.runActions(v2.requestExit())
		end
	end, { v8, v2, current.isExiting })

	React.useEffect(function()
		local v10 = state

		if not v10 then
			return nil
		end

		local inputBeganConnection = UserInputService.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				and ref3.current == nil
				and v6:getValue()
				and isWithin(v10, input.Position) -- inferred equivalent call
			then
				ref3.current = { input = input, canvasY = v10.CanvasPosition.Y }
				v8.runActions(v2.press())
			end
		end)

		local inputEndedConnection = UserInputService.InputEnded:Connect(function(input)
			local current2 = ref3.current

			if current2 == nil or current2.input ~= input then
				return
			end

			ref3.current = nil
			local y = v10:GetScrollVelocity().Y
			ref4.current = y
			local current3 = ref.current
			local y2 = v10.CanvasPosition.Y
			local offsetForCanvas = swipeMath.offsetForCanvas(y2, current3)

			local v11 = y * swipeMath.offsetSlope(y2, current3)
			v8.runActions(v2.release(swipeMath.resolveRelease(offsetForCanvas, v11, current3.cardHeight)))
		end)

		return function()
			inputBeganConnection:Disconnect()
			inputEndedConnection:Disconnect()

			if ref3.current ~= nil then
				ref3.current = nil
				ref4.current = 0
				v8.runActions(v2.release("rest"))
			end
		end
	end, { v8, v2, state })

	local onCanvasPositionChanged = React.useCallback(function(p)
		local y = p.CanvasPosition.Y
		v3(y)
		local current2 = ref3.current

		if current2 ~= nil and math.abs(y - current2.canvasY) > Constants.POSITION_THRESHOLD then
			v8.runActions(v2.scroll())
		end
	end, { v8, v2 })

	local onCardSizeChanged = React.useCallback(function(p)
		setState2(p.AbsoluteSize.Y)
	end, {})

	return {
		scrollerRef = setState,
		scrollerPosition = expanded:map(function(flag: boolean)
			if flag then
				return (UDim2.new())
			end

			return (UDim2.fromOffset(layout.restLeft, layout.restTop))
		end),
		scrollerSize = expanded:map(function(flag: boolean)
			if flag then
				return (UDim2.fromScale(1, 1))
			end

			return (UDim2.fromOffset(layout.width, layout.cardHeight))
		end),
		canvasSize = UDim2.new(0, 0, 1, layout.exit),
		scrollingEnabled = v6:map(function(flag: boolean)
			return flag and v
		end),
		onCanvasPositionChanged = onCanvasPositionChanged,
		cardPosition = React.joinBindings({ canvasY = canvasY, expanded = expanded }):map(function(p)
			local cardCanvasPosition, v10 = swipeMath.cardCanvasPosition(p.canvasY, p.expanded, layout)
			return UDim2.fromOffset(cardCanvasPosition, v10)
		end),
		cardVisible = cardVisible,
		cardWidth = current.width,
		onCardSizeChanged = onCardSizeChanged,
		card = current.card,
		ZIndex = current.ZIndex
	}
end

return useSwipeableToastViewModel
