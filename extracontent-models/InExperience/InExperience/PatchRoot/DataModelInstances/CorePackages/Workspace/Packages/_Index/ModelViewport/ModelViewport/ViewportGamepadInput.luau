local function rescaleAxis(p: number, p2: number) -- 3 equivalent calls inferred from this helper
	return math.max(math.abs(p) - p2, 0) / (1 - p2) * math.sign(p)
end

local ViewportGamepadInput = {}

function ViewportGamepadInput.applyStickDeadzone(vector2: Vector2, p: number)
	if vector2.Magnitude < p then
		return Vector2.zero
	end

	local v = math.atan2(vector2.Y, vector2.X)
	local v2 = math.abs(math.cos(v) * p)
	local v3 = math.abs(math.sin(v) * p)
	return Vector2.new(rescaleAxis(vector2.X, v2), rescaleAxis(vector2.Y, v3)) -- inferred equivalent call
end

function ViewportGamepadInput.applyTriggerDeadzone(p: number, p2: number)
	if p < p2 then
		return 0
	end

	return rescaleAxis(p, p2) -- inferred equivalent call
end

return ViewportGamepadInput
