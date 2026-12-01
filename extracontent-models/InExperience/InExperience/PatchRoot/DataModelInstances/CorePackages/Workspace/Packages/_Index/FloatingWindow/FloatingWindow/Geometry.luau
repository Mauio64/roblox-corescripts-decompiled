local Corner = require(script.Parent.Corner)

local Geometry = {}

function Geometry.hasPositiveSize(vector2: Vector2): boolean
	return vector2.X > 0 and vector2.Y > 0
end

function Geometry.resolveCenter(udim: UDim2, vector2: Vector2)
	return Vector2.new(udim.X.Scale * vector2.X + udim.X.Offset, udim.Y.Scale * vector2.Y + udim.Y.Offset)
end

function Geometry.centerLimits(vector2: Vector2, vector2_2: Vector2)
	local halfVector2_2 = vector2_2 / 2
	return {
		left = halfVector2_2.X,
		right = vector2.X - halfVector2_2.X,
		top = halfVector2_2.Y,
		bottom = vector2.Y - halfVector2_2.Y
	}
end

local function clampAxis(value: number, min: number, max: number) -- 2 equivalent calls inferred from this helper
	if max <= min then
		return (min + max) / 2
	end

	return (math.clamp(value, min, max))
end

function Geometry.clampToLimits(vector2: Vector2, data)
	return Vector2.new(clampAxis(vector2.X, data.left, data.right), clampAxis(vector2.Y, data.top, data.bottom)) -- inferred equivalent call
end

function Geometry.clampCenter(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2)
	return Geometry.clampToLimits(vector2, Geometry.centerLimits(vector2_2, vector2_3))
end

local function cornerFromSides(flag: boolean, flag2: boolean) -- 2 equivalent calls inferred from this helper
	if flag then
		return if flag2 then Corner.TopLeft else Corner.BottomLeft
	else
		return if flag2 then Corner.TopRight else Corner.BottomRight
	end
end

local function isLeftCorner(p): boolean -- 3 equivalent calls inferred from this helper
	return p == Corner.TopLeft or p == Corner.BottomLeft
end

local function isTopCorner(p): boolean -- 3 equivalent calls inferred from this helper
	return p == Corner.TopLeft or p == Corner.TopRight
end

function Geometry.nearestCorner(vector2: Vector2, vector2_2: Vector2)
	local v = vector2.X < vector2_2.X / 2
	local v2 = vector2.Y <= vector2_2.Y / 2

	if v then
		return if v2 then Corner.TopLeft else Corner.BottomLeft
	end

	return cornerFromSides(false, v2) -- inferred equivalent call
end

function Geometry.fixedAxisCorner(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, p)
	local v = Geometry.nearestCorner(vector2, vector2_2)
	local centerLimits = Geometry.centerLimits(vector2_2, vector2_3)
	local v2 = centerLimits.left < centerLimits.right
	local v3 = centerLimits.top < centerLimits.bottom
	local v4 = if v2 then v else p
	local leftCorner = isLeftCorner(v4) -- inferred equivalent call

	if not v3 then
		v = p
	end

	local topCorner = isTopCorner(v) -- inferred equivalent call

	if leftCorner then
		return if topCorner then Corner.TopLeft else Corner.BottomLeft
	end

	return cornerFromSides(false, topCorner) -- inferred equivalent call
end

function Geometry.cornerTarget(vector2: Vector2, vector2_2: Vector2, p)
	local centerLimits = Geometry.centerLimits(vector2, vector2_2)
	local v

	if isLeftCorner(p) then -- inferred equivalent call
		v = centerLimits.left
	else
		v = centerLimits.right
	end

	local v2

	if isTopCorner(p) then -- inferred equivalent call
		v2 = centerLimits.top
	else
		v2 = centerLimits.bottom
	end

	return Geometry.clampToLimits(Vector2.new(v, v2), centerLimits)
end

function Geometry.normalizedCenter(vector2: Vector2, vector2_2: Vector2)
	local v = math.clamp(vector2.X / vector2_2.X, 0, 1)
	local v2 = math.clamp(vector2.Y / vector2_2.Y, 0, 1)
	return Vector2.new(v, v2)
end

function Geometry.normalizedCornerPosition(p)
	local v = isLeftCorner(p) and 0 or 1 -- inferred equivalent call
	return Vector2.new(v, isTopCorner(p) and 0 or 1) -- inferred equivalent call
end

return Geometry
