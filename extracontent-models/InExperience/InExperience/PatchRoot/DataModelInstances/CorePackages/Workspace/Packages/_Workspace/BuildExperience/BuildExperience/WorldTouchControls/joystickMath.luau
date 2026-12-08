local JoystickMath = {}

function JoystickMath.getMoveVector(vector2: Vector2, vector2_2: Vector2, p: number, value: number)
	if p <= 0 then
		return Vector2.zero
	end

	local v = vector2_2 - vector2
	local magnitude = v.Magnitude
	local v2 = p * math.clamp(value, 0, 0.99)

	if magnitude <= v2 then
		return Vector2.zero
	end

	local v3 = math.min(1, (magnitude - v2) / (p - v2))
	local v4 = v / magnitude
	return Vector2.new(v4.X, -v4.Y) * v3
end

function JoystickMath.getKnobOffset(vector2: Vector2, vector2_2: Vector2, p: number)
	local v = vector2_2 - vector2
	local magnitude = v.Magnitude

	if magnitude <= p or magnitude == 0 then
		return v
	end

	return v * (p / magnitude)
end

function JoystickMath.combineMove(vector2: Vector2, vector2_2: Vector2)
	local v = vector2 + vector2_2
	return if v.Magnitude > 1 then v.Unit else v
end

return JoystickMath
