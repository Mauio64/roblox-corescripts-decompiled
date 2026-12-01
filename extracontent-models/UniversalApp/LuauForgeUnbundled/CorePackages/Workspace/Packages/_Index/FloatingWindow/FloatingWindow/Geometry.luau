local Corner = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Corner")

local v5 = {}

function v5.hasPositiveSize(p2): boolean
	return p2.X > 0 and p2.Y > 0
end

function v5.resolveCenter(p2, p3)
	return Vector2.new(p2.X.Scale * p3.X + p2.X.Offset, p2.Y.Scale * p3.Y + p2.Y.Offset)
end

function v5.centerLimits(p2, p3)
	local v6 = p3 / 2
	return {
		left = v6.X,
		right = p2.X - v6.X,
		top = v6.Y,
		bottom = p2.Y - v6.Y
	}
end

local function clampAxis(value, min, max)
	if max <= min then
		return (min + max) / 2
	end

	return (math.clamp(value, min, max))
end

function v5.clampToLimits(p2, data)
	local newVector2 = Vector2.new
	local x = p2.X
	local left = data.left
	local right = data.right
	local v6 = if right <= left then (left + right) / 2 else math.clamp(x, left, right)

	local y = p2.Y
	local top = data.top
	local bottom = data.bottom
	local v7 = if bottom <= top then (top + bottom) / 2 else math.clamp(y, top, bottom)

	return newVector2(v6, v7)
end

function v5.clampCenter(p2, p3, p4)
	return v5.clampToLimits(p2, v5.centerLimits(p3, p4))
end

local function cornerFromSides(p2, p3)
	if p2 then
		if p3 then
			return Corner.TopLeft
		end

		return Corner.BottomLeft
	elseif p3 then
		return Corner.TopRight
	else
		return Corner.BottomRight
	end
end

local function isLeftCorner(p2): boolean
	return p2 == Corner.TopLeft or p2 == Corner.BottomLeft
end

local function isTopCorner(p2): boolean
	return p2 == Corner.TopLeft or p2 == Corner.TopRight
end

function v5.nearestCorner(p2, p3)
	local v6 = p2.X < p3.X / 2
	local v7 = p2.Y <= p3.Y / 2

	if v6 then
		if v7 then
			return Corner.TopLeft
		end

		return Corner.BottomLeft
	elseif v7 then
		return Corner.TopRight
	else
		return Corner.BottomRight
	end
end

function v5.fixedAxisCorner(p2, p3, p4, p5)
	local v6 = v5.nearestCorner(p2, p3)
	local centerLimits = v5.centerLimits(p3, p4)
	local v7 = centerLimits.left < centerLimits.right
	local v8 = centerLimits.top < centerLimits.bottom
	local v9 = if v7 then v6 else p5
	local v10 = v9 == Corner.TopLeft or v9 == Corner.BottomLeft

	if not v8 then
		v6 = p5
	end

	local v11 = v6 == Corner.TopLeft or v6 == Corner.TopRight

	if v10 then
		if v11 then
			return Corner.TopLeft
		end

		return Corner.BottomLeft
	elseif v11 then
		return Corner.TopRight
	else
		return Corner.BottomRight
	end
end

function v5.cornerTarget(p2, p3, p4)
	local centerLimits = v5.centerLimits(p2, p3)
	local v6

	if p4 == Corner.TopLeft or p4 == Corner.BottomLeft then
		v6 = centerLimits.left
	else
		v6 = centerLimits.right
	end

	local v7

	if p4 == Corner.TopLeft or p4 == Corner.TopRight then
		v7 = centerLimits.top
	else
		v7 = centerLimits.bottom
	end

	return v5.clampToLimits(Vector2.new(v6, v7), centerLimits)
end

function v5.normalizedCenter(p2, p3)
	local v6 = math.clamp(p2.X / p3.X, 0, 1)
	local v7 = math.clamp(p2.Y / p3.Y, 0, 1)
	return Vector2.new(v6, v7)
end

function v5.normalizedCornerPosition(p2)
	local v6 = (p2 == Corner.TopLeft or p2 == Corner.BottomLeft) and 0 or 1

	local v7 = p2 == Corner.TopLeft or p2 == Corner.TopRight

	return Vector2.new(v6, v7 and 0 or 1)
end

return v5
