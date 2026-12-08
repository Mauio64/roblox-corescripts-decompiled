local ModelViewport = script:FindFirstAncestor("ModelViewport")
local parent = ModelViewport.Parent

local React = require(parent.React)

local Constants = require(ModelViewport.Constants)
local RotationMode = require(ModelViewport.Enums.RotationMode)
require(ModelViewport.Types)
local ViewportGamepadInput = require(ModelViewport.ViewportGamepadInput)
local ViewportGamepadSubscriptions = require(ModelViewport.ViewportGamepadSubscriptions)

local function useViewportGamepadInput(current)
	local state, setState = React.useState(ViewportGamepadSubscriptions.isGamepadEnabled)
	React.useEffect(function()
		local connection = ViewportGamepadSubscriptions.connectGamepadEnabledChanged(setState)
		setState(ViewportGamepadSubscriptions.isGamepadEnabled())
		return function()
			connection:Disconnect()
		end
	end, {})

	local config = current.config
	local v = current.enabled

	if v then
		v = not (config == nil) and state
	end

	local v2 = not config and "" or config.actionName
	local deadzone = config and config.deadzone or Constants.GamepadDeadzone
	local yawDegPerSecond = config and config.yawDegPerSecond or Constants.GamepadYawDegPerSecond
	local pitchDegPerSecond = config and config.pitchDegPerSecond or Constants.GamepadPitchDegPerSecond
	local zoomStepsPerSecond = config and config.zoomStepsPerSecond or Constants.GamepadZoomStepsPerSecond
	local rotation = current.rotation
	local canZoom = current.canZoom

	local ref = React.useRef(current)
	ref.current = current

	React.useEffect(function()
		if not v then
			return
		end

		local v3 = Vector2.zero
		local v4 = 0
		local v5 = 0
		local flag = false
		local v6 = canZoom and rotation == RotationMode.Gimbal

		local v7 = { Enum.KeyCode.Thumbstick2 }

		if v6 then
			table.insert(v7, Enum.KeyCode.ButtonR2)
			table.insert(v7, Enum.KeyCode.ButtonL2)
		end

		local function getRates()
			local v8 = ViewportGamepadInput.applyStickDeadzone(v3, deadzone)

			local v9 = 0
			local v10 = 0

			local v11 = rotation == RotationMode.None and 0 or -v8.X * yawDegPerSecond

			if rotation == RotationMode.Gimbal then
				v9 = -v8.Y * pitchDegPerSecond
			elseif canZoom and math.abs(v8.Y) >= Constants.GamepadZoomAxisThreshold then
				v10 = v8.Y * zoomStepsPerSecond
			end

			if v6 then
				v10 += (ViewportGamepadInput.applyTriggerDeadzone(v4, deadzone) - ViewportGamepadInput.applyTriggerDeadzone(v5, deadzone)) * zoomStepsPerSecond
			end

			return v11, v9, v10
		end

		local function isAtRest(): boolean -- 1 equivalent call inferred from this helper
			local rates, v8, v9 = getRates()
			return rates == 0 and v8 == 0 and v9 == 0
		end

		ViewportGamepadSubscriptions.unbindCoreAction(v2)
		ViewportGamepadSubscriptions.bindCoreAction(v2, function(_: string, p, p2)
			local v8 = p == Enum.UserInputState.End or p == Enum.UserInputState.Cancel
			local keyCode = p2.KeyCode

			if keyCode == Enum.KeyCode.Thumbstick2 then
				local v9

				if v8 then
					v9 = Vector2.zero
				else
					v9 = Vector2.new(p2.Position.X, p2.Position.Y)
				end

				v3 = v9
			elseif keyCode == Enum.KeyCode.ButtonR2 then
				v4 = v8 and 0 or p2.Position.Z
			elseif keyCode == Enum.KeyCode.ButtonL2 then
				v5 = v8 and 0 or p2.Position.Z
			end

			if flag and isAtRest() then -- inferred equivalent call
				flag = false
				ref.current.onEnded()
			end

			return Enum.ContextActionResult.Sink
		end, v7)

		local connection = ViewportGamepadSubscriptions.connectRenderStepped(function(p: number)
			local rates, v8, v9 = getRates()
			local v10 = rates * p
			local v11 = v8 * p
			local v12 = v9 * p

			if v10 ~= 0 or v11 ~= 0 then
				flag = true
				ref.current.onRotate(v10, v11)
			end

			if v12 ~= 0 then
				flag = true
				ref.current.onZoom(v12)
			end
		end)

		return function()
			ViewportGamepadSubscriptions.unbindCoreAction(v2)
			connection:Disconnect()

			if flag then
				flag = false
				ref.current.onEnded()
			end
		end
	end, {
		v,
		v2,
		deadzone,
		yawDegPerSecond,
		pitchDegPerSecond,
		zoomStepsPerSecond,
		rotation,
		canZoom
	})
end

return useViewportGamepadInput
