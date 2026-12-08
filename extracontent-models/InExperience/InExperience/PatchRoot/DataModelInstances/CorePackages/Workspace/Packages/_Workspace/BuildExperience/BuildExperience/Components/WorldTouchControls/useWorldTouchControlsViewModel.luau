local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local RunService = game:GetService("RunService")

local Foundation = require(parent.Foundation)
local React = require(parent.React)

require(BuildExperience.WorldTouchControls.createWorldTouchInput)
local joystickMath = require(BuildExperience.WorldTouchControls.joystickMath)

local function toScreenPoint(p)
	return Vector2.new(p.Position.X, p.Position.Y)
end

local function isPress(p): boolean
	return p.UserInputType == Enum.UserInputType.Touch or p.UserInputType == Enum.UserInputType.MouseButton1
end

local function useWorldTouchControlsViewModel(data)
	local touchInput = data.touchInput
	local stickRadius = data.stickRadius
	local knobOffset, v = React.useBinding(Vector2.zero)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
	local opacity, v2 = React.useBinding(0)

	React.useEffect(function()
		if not data.isVisible then
			v2(0)
			return nil
		end

		if reducedMotion then
			v2(1)
			return nil
		end

		v2(0)
		local total = 0
		local heartbeatConnection = nil
		heartbeatConnection = RunService.Heartbeat:Connect(function(dt: number)
			total += dt
			local v3 = math.min(total / 0.2, 1)
			v2(1 - (1 - v3) * (1 - v3))

			if v3 >= 1 and heartbeatConnection ~= nil then
				heartbeatConnection:Disconnect()
			end
		end)
		return function()
			if heartbeatConnection ~= nil then
				heartbeatConnection:Disconnect()
			end
		end
	end, { data.isVisible, reducedMotion, v2 })

	local v3 = React.useCallback(function()
		ref.current = nil
		touchInput.setMove(Vector2.zero)
		v(Vector2.zero)
	end, { touchInput })
	local v4 = React.useCallback(function()
		ref2.current = nil
		touchInput.setElevate(0)
	end, { touchInput })

	local function moveStick(vector2: Vector2)
		local current = ref.current

		if current == nil or current.center == nil then
			return
		end

		touchInput.setMove(joystickMath.getMoveVector(current.center, vector2, stickRadius, 0.15))
		v(joystickMath.getKnobOffset(current.center, vector2, stickRadius))
	end

	local function onStickInputBegan(p, input)
		if
			not data.isVisible
			or ref.current ~= nil
			or input.UserInputType ~= Enum.UserInputType.Touch
			and input.UserInputType ~= Enum.UserInputType.MouseButton1
		then
			return
		end

		ref.current = {
			input = input,
			center = p.AbsolutePosition + p.AbsoluteSize / 2
		}
		moveStick(toScreenPoint(input))
	end
	local function beginElevate(p: number) -- 2 equivalent calls inferred from this helper
		return function(_, input)
			if
				not data.isVisible
				or ref2.current ~= nil
				or input.UserInputType ~= Enum.UserInputType.Touch
				and input.UserInputType ~= Enum.UserInputType.MouseButton1
			then
				return
			end

			ref2.current = { input = input }
			touchInput.setElevate(p)
		end
	end

	React.useEffect(function()
		if data.isVisible then
			local userInputService = data.userInputService or game:GetService("UserInputService")
			local function isStickMove(input): boolean -- 1 equivalent call inferred from this helper
				local current = ref.current

				if current == nil then
					return false
				end

				if input == current.input then
					return true
				elseif current.input.UserInputType == Enum.UserInputType.MouseButton1 then
					return input.UserInputType == Enum.UserInputType.MouseMovement
				else
					return false
				end
			end

			local inputChangedConnection = userInputService.InputChanged:Connect(function(input)
				if isStickMove(input) then -- inferred equivalent call
					moveStick(toScreenPoint(input))
				end
			end)
			local inputEndedConnection = userInputService.InputEnded:Connect(function(input)
				if ref.current ~= nil and ref.current.input == input then
					v3()
				end

				if ref2.current ~= nil and ref2.current.input == input then
					v4()
				end
			end)
			local windowFocusReleasedConnection = userInputService.WindowFocusReleased:Connect(function()
				v3()
				v4()
			end)
			return function()
				inputChangedConnection:Disconnect()
				inputEndedConnection:Disconnect()
				windowFocusReleasedConnection:Disconnect()
				v3()
				v4()
			end
		end

		v3()
		v4()
		return nil
	end, { data.isVisible, data.userInputService, stickRadius, v3, v4 })

	return {
		knobOffset = knobOffset,
		opacity = opacity,
		onStickInputBegan = onStickInputBegan,
		onRaiseInputBegan = beginElevate(1), -- inferred equivalent call
		onLowerInputBegan = beginElevate(-1) -- inferred equivalent call
	}
end

return useWorldTouchControlsViewModel
