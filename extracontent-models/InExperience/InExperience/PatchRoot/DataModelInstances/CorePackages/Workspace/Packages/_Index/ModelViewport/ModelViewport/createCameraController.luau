local TweenService = game:GetService("TweenService")

local CameraMath = require(script.Parent.CameraMath)
local Constants = require(script.Parent.Constants)
local RotationMode = require(script.Parent.Enums.RotationMode)
require(script.Parent.Types)

local function isSameState(data, data2): boolean -- 2 equivalent calls inferred from this helper
	return data.target == data2.target
		and data.radius == data2.radius
		and data.yawDeg == data2.yawDeg
		and data.pitchDeg == data2.pitchDeg
		and data.zoomScale == data2.zoomScale
		and data.pan == data2.pan
end

local function createCameraController(data)
	local v = data.framing
	local v2 = data.interaction
	local onChanged = data.onChanged

	local v3 = nil
	local v4 = nil
	local state = nil
	local v5 = nil

	local function withYaw(data2, yawDeg: number) -- 2 equivalent calls inferred from this helper
		return {
			target = data2.target,
			radius = data2.radius,
			yawDeg = yawDeg,
			pitchDeg = data2.pitchDeg,
			zoomScale = data2.zoomScale,
			pan = data2.pan
		}
	end

	local function getFieldOfViewDeg() -- 2 equivalent calls inferred from this helper
		return v.fieldOfViewDeg or Constants.DefaultFieldOfViewDeg
	end

	local function getRotationMode() -- 1 equivalent call inferred from this helper
		return v2.rotation or RotationMode.Yaw
	end

	local function clampZoomScale(zoomScale: number) -- 1 equivalent call inferred from this helper
		local zoom = v2.zoom

		if zoom then
			return (math.clamp(zoomScale, zoom.minScale, zoom.maxScale))
		end

		return 1
	end

	local function clampPan(pan: Vector2, radius: number) -- 1 equivalent call inferred from this helper
		local pan2 = v2.pan

		if pan2 then
			return CameraMath.clampPan(pan, radius, pan2.maxOffsetScale)
		end

		return Vector2.zero
	end

	local function clampState(data2)
		return {
			target = data2.target,
			radius = data2.radius,
			yawDeg = CameraMath.clampYawDeg(data2.yawDeg, v2.yawLimitsDeg),
			pitchDeg = CameraMath.clampPitchDeg(data2.pitchDeg, v2.pitchLimitsDeg),
			zoomScale = clampZoomScale(data2.zoomScale), -- inferred equivalent call
			pan = clampPan(data2.pan, data2.radius) -- inferred equivalent call
		}
	end

	local function resolveBounds()
		local v6 = v4 or { kind = "model" }
		local padding = v.padding or Constants.DefaultPadding

		if v6.kind == "parts" then
			return CameraMath.getPartsBounds(v6.parts), v6.padding or padding
		end

		if v6.kind == "box" then
			return { cframe = v6.cframe, size = v6.size }, v6.padding or padding
		end

		if not v3 then
			return nil, padding
		end

		local boundingBox, size = v3:GetBoundingBox()
		return { cframe = boundingBox, size = size }, padding
	end

	local function computeFocusedState(flag: boolean)
		local bounds, v6 = resolveBounds()

		if not bounds then
			return nil
		end

		local v7 = v4 or { kind = "model" }
		local v8

		if flag and state then
			v8 = state.yawDeg
		else
			v8 = v.initialYawDeg or 0
		end

		local v9

		if flag and state then
			v9 = state.pitchDeg
		else
			v9 = v.initialPitchDeg or 0
		end

		return clampState({
			target = bounds.cframe.Position,
			radius = CameraMath.getBoundsRadius(bounds.size, v6),
			yawDeg = v7.yawDeg or v8,
			pitchDeg = v7.pitchDeg or v9,
			zoomScale = 1,
			pan = Vector2.zero
		})
	end

	local function startTransition(to, data2)
		local v6 = state

		if to == nil or v6 == nil or data2 == nil or data2.duration <= 0 then
			v5 = nil
			state = to
			onChanged()
		else
			local wrapYaw = v2.yawLimitsDeg == nil
			local v7

			if wrapYaw then
				v7 = CameraMath.wrapDeg(to.yawDeg - v6.yawDeg)
			else
				v7 = to.yawDeg - v6.yawDeg
			end

			v5 = {
				from = withYaw(v6, to.yawDeg - v7), -- inferred equivalent call
				to = to,
				elapsed = 0,
				duration = data2.duration,
				easingStyle = data2.easingStyle or Constants.DefaultTransitionEasingStyle,
				easingDirection = data2.easingDirection or Constants.DefaultTransitionEasingDirection,
				wrapYaw = wrapYaw,
				startAlpha = 0,
				startEased = 0
			}

			onChanged()
		end
	end

	local function cancelTransition() -- 4 equivalent calls inferred from this helper
		v5 = nil
	end

	local function getEased(p, p2: number) -- 2 equivalent calls inferred from this helper
		return TweenService:GetValue(p2, p.easingStyle, p.easingDirection)
	end

	local function getProgress(p, p2: number) -- 2 equivalent calls inferred from this helper
		local v6 = 1 - p.startEased

		if v6 >= 0.1 then
			return (getEased(p, p2) - p.startEased) / v6 -- inferred equivalent call
		end

		local v7 = 1 - (p2 - p.startAlpha) / (1 - p.startAlpha)
		return 1 - v7 * v7
	end

	local function getSteppedState(data2, p: number)
		local from = data2.from
		local to = data2.to
		local v6 = CameraMath.lerpState(from, to, getProgress(data2, p), false) -- inferred equivalent call

		local v7 = {
			target = v6.target,
			radius = math.max(v6.radius, (math.min(from.radius, to.radius))),
			yawDeg = 0,
			pitchDeg = 0,
			zoomScale = 0,
			pan = 0
		}
		local yawDeg

		if data2.wrapYaw then
			yawDeg = CameraMath.wrapDeg(v6.yawDeg)
		else
			yawDeg = v6.yawDeg
		end

		v7.yawDeg = yawDeg
		v7.pitchDeg = v6.pitchDeg
		v7.zoomScale = v6.zoomScale
		v7.pan = v6.pan
		return clampState(v7)
	end

	local function retarget(state2, to)
		local v6 = state
		local startAlpha = state2.elapsed / state2.duration
		local to2 = state2.to
		local wrapYaw = v2.yawLimitsDeg == nil
		state2.to = to

		if
			not v6
			or startAlpha >= 1
			or wrapYaw == state2.wrapYaw
			and isSameState(to, to2) -- inferred equivalent call
			and isSameState(getSteppedState(state2, startAlpha), v6) -- inferred equivalent call
		then
			return
		end

		local v7 = to.yawDeg - v6.yawDeg

		if wrapYaw then
			local from = state2.from
			local v8 = from.yawDeg + (to2.yawDeg - from.yawDeg) * getProgress(state2, startAlpha) -- inferred equivalent call
			local v9 = to2.yawDeg - v8
			v7 = v9 + CameraMath.wrapDeg(CameraMath.wrapDeg(v7) - v9)
		end

		state2.from = withYaw(v6, to.yawDeg - v7) -- inferred equivalent call
		state2.wrapYaw = wrapYaw
		state2.startAlpha = startAlpha
		state2.startEased = getEased(state2, startAlpha) -- inferred equivalent call
	end

	local function refit()
		local v6 = state
		local bounds, v7 = resolveBounds()
		local v8 = v5

		if v8 and bounds then
			local to = v8.to
			retarget(v8, clampState({
				target = bounds.cframe.Position,
				radius = CameraMath.getBoundsRadius(bounds.size, v7),
				yawDeg = to.yawDeg,
				pitchDeg = to.pitchDeg,
				zoomScale = to.zoomScale,
				pan = to.pan
			}))

			onChanged()
		else
			cancelTransition() -- inferred equivalent call

			if bounds then
				if v6 then
					local boundsRadius = CameraMath.getBoundsRadius(bounds.size, v7)
					state = clampState({
						target = bounds.cframe.Position,
						radius = boundsRadius,
						yawDeg = v6.yawDeg,
						pitchDeg = v6.pitchDeg,
						zoomScale = v6.zoomScale,
						pan = v6.pan
					})
				else
					state = computeFocusedState(false)
				end
			else
				state = nil
			end

			onChanged()
		end
	end

	return {
		setOptions = function(p, p2)
			local v6 = (p.padding or Constants.DefaultPadding) ~= (v.padding or Constants.DefaultPadding)
			v = p
			v2 = p2

			local v7 = Constants.DefaultPadding
			local v8

			if v6 then
				v8, v7 = resolveBounds()
			else
				v8 = nil
			end

			local function withOptions(data2)
				local v9 = {
					target = data2.target,
					radius = 0,
					yawDeg = 0,
					pitchDeg = 0,
					zoomScale = 0,
					pan = 0
				}
				local radius

				if v8 then
					radius = CameraMath.getBoundsRadius(v8.size, v7)
				else
					radius = data2.radius
				end

				v9.radius = radius
				v9.yawDeg = data2.yawDeg
				v9.pitchDeg = data2.pitchDeg
				v9.zoomScale = data2.zoomScale
				v9.pan = data2.pan
				return clampState(v9)
			end

			local v9 = v5

			if v9 then
				retarget(v9, withOptions(v9.to))
			elseif state then
				state = withOptions(state)
			end

			onChanged()
		end,
		setModel = function(p, flag: boolean)
			v3 = p

			if flag then
				refit()
			end
		end,
		focusOn = function(p, p2)
			v4 = p
			startTransition(computeFocusedState(true), p2)
		end,
		refit = refit,
		reset = function(p)
			startTransition(computeFocusedState(false), p)
		end,
		rotate = function(p: number, p2: number)
			local v6 = state
			local rotationMode = getRotationMode() -- inferred equivalent call

			if not v6 or rotationMode == RotationMode.None then
				return
			end

			cancelTransition() -- inferred equivalent call
			local v7 = {
				target = v6.target,
				radius = v6.radius,
				yawDeg = v6.yawDeg + p,
				pitchDeg = 0,
				zoomScale = 0,
				pan = 0
			}
			local pitchDeg

			if rotationMode == RotationMode.Gimbal then
				pitchDeg = v6.pitchDeg + p2
			else
				pitchDeg = v6.pitchDeg
			end

			v7.pitchDeg = pitchDeg
			v7.zoomScale = v6.zoomScale
			v7.pan = v6.pan
			state = clampState(v7)

			onChanged()
		end,
		zoomBySteps = function(p: number)
			local v6 = state

			if not (v6 and v2.zoom) then
				return
			end

			cancelTransition() -- inferred equivalent call
			state = clampState({
				target = v6.target,
				radius = v6.radius,
				yawDeg = v6.yawDeg,
				pitchDeg = v6.pitchDeg,
				zoomScale = CameraMath.applyZoomSteps(v6.zoomScale, p),
				pan = v6.pan
			})

			onChanged()
		end,
		panByPixels = function(vector2: Vector2, vector2_2: Vector2)
			local v6 = state

			if not v6 or not v2.pan or vector2_2.X <= 0 or vector2_2.Y <= 0 then
				return
			end

			cancelTransition() -- inferred equivalent call
			local studsPerPixel = CameraMath.getStudsPerPixel(
				v6,
				getFieldOfViewDeg(), -- inferred equivalent call
				vector2_2.X / vector2_2.Y,
				vector2_2.Y
			)

			local v7 = Vector2.new(-vector2.X, vector2.Y) * studsPerPixel
			state = clampState({
				target = v6.target,
				radius = v6.radius,
				yawDeg = v6.yawDeg,
				pitchDeg = v6.pitchDeg,
				zoomScale = v6.zoomScale,
				pan = v6.pan + v7
			})

			onChanged()
		end,
		step = function(p: number)
			local v6 = v5

			if not v6 then
				return
			end

			v6.elapsed += p
			local v7 = math.min(v6.elapsed / v6.duration, 1)
			state = getSteppedState(v6, v7)

			if v7 >= 1 then
				state = v6.to
				v5 = nil
			end

			onChanged()
		end,
		isTransitioning = function(): boolean
			return v5 ~= nil
		end,
		getState = function()
			return state
		end,
		getFieldOfViewDeg = getFieldOfViewDeg,
		getCameraCFrame = function(p: number)
			if state then
				return CameraMath.getCameraCFrame(state, getFieldOfViewDeg(), p) -- inferred equivalent call
			end

			return nil
		end
	}
end

return createCameraController
