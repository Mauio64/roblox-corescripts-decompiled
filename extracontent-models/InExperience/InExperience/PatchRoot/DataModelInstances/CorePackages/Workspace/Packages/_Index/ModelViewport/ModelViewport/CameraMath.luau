local Constants = require(script.Parent.Constants)
require(script.Parent.Types)

local CameraMath = {}

function CameraMath.getPartsBounds(items)
	local v = nil
	local v2 = nil

	for _, item in items do
		local cframe = item.CFrame
		local halfSize = item.Size / 2
		local v3 = (cframe.XVector * halfSize.X):Abs() + (cframe.YVector * halfSize.Y):Abs() + (cframe.ZVector * halfSize.Z):Abs()
		local v4 = cframe.Position - v3
		local v5 = cframe.Position + v3

		if v then
			v = v:Min(v4)
		else
			v = v4
		end

		if v2 then
			v2 = v2:Max(v5)
		else
			v2 = v5
		end
	end

	if v and v2 then
		return {
			cframe = CFrame.new((v + v2) / 2),
			size = v2 - v
		}
	end

	return nil
end

function CameraMath.getBoundsRadius(vector3: Vector3, p: number)
	return (vector3 / 2).Magnitude * p
end

function CameraMath.getFitDistance(p: number, p2: number, p3: number)
	local v = math.rad(p2) / 2
	return p / math.sin((math.min(v, (math.atan(math.tan(v) * p3)))))
end

function CameraMath.wrapDeg(p: number)
	local deg = p % 360

	if deg > 180 then
		deg -= 360
	end

	return deg
end

function CameraMath.clampYawDeg(value: number, p)
	if p then
		return (math.clamp(value, p.min, p.max))
	end

	return CameraMath.wrapDeg(value)
end

function CameraMath.clampPitchDeg(value: number, p)
	local pitchHardLimitDeg = Constants.PitchHardLimitDeg

	if p then
		value = math.clamp(value, p.min, p.max)
	end

	return (math.clamp(value, -pitchHardLimitDeg, pitchHardLimitDeg))
end

function CameraMath.clampPan(vector2: Vector2, p: number, p2: number)
	local v = p * p2

	if vector2.Magnitude <= v then
		return vector2
	end

	if v <= 0 then
		return Vector2.zero
	end

	return vector2.Unit * v
end

function CameraMath.applyZoomSteps(p: number, p2: number)
	return p * Constants.ZoomBasePerStep ^ (-p2)
end

function CameraMath.getStudsPerPixel(p, p2: number, p3: number, p4: number)
	return 2 * (CameraMath.getFitDistance(p.radius, p2, p3) * p.zoomScale) * math.tan(math.rad(p2) / 2) / p4
end

function CameraMath.getCameraCFrame(data, p: number, p2: number)
	local v = CameraMath.getFitDistance(data.radius, p, p2) * data.zoomScale
	return CFrame.new(data.target) * CFrame.Angles(0, math.rad(data.yawDeg) + 3.141592653589793, 0) * CFrame.Angles(math.rad(-data.pitchDeg), 0, 0) * CFrame.new(data.pan.X, data.pan.Y, v)
end

function CameraMath.lerpState(data, data2, p: number, flag: boolean)
	local v = data2.yawDeg - data.yawDeg

	if flag then
		v = CameraMath.wrapDeg(v)
	end

	local yawDeg = data.yawDeg + v * p
	local v2 = {
		target = data.target:Lerp(data2.target, p),
		radius = data.radius + (data2.radius - data.radius) * p,
		yawDeg = 0,
		pitchDeg = 0,
		zoomScale = 0,
		pan = 0
	}

	if flag then
		yawDeg = CameraMath.wrapDeg(yawDeg)
	end

	v2.yawDeg = yawDeg
	v2.pitchDeg = data.pitchDeg + (data2.pitchDeg - data.pitchDeg) * p
	v2.zoomScale = data.zoomScale + (data2.zoomScale - data.zoomScale) * p
	v2.pan = data.pan:Lerp(data2.pan, p)
	return v2
end

function CameraMath.fitCameraToBounds(cframe: CFrame, vector3: Vector3, data)
	local fieldOfViewDeg = data and data.fieldOfViewDeg or Constants.DefaultFieldOfViewDeg
	local aspectRatio = data and data.aspectRatio or 1
	local padding = data and data.padding or Constants.DefaultPadding
	local v = {
		target = cframe.Position,
		radius = CameraMath.getBoundsRadius(vector3, padding),
		yawDeg = data and data.yawDeg or 0,
		pitchDeg = data and data.pitchDeg or 0,
		zoomScale = 1,
		pan = Vector2.zero
	}

	local fitDistance = CameraMath.getFitDistance(v.radius, fieldOfViewDeg, aspectRatio)
	return CameraMath.getCameraCFrame(v, fieldOfViewDeg, aspectRatio), fitDistance
end

return CameraMath
