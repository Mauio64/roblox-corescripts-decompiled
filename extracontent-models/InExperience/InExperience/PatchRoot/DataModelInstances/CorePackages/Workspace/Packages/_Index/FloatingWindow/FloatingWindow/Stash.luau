require(script.Parent.Corner)
local Edge = require(script.Parent.Edge)
local Geometry = require(script.Parent.Geometry)
require(script.Parent.Types)

local Stash = {}

local function hiddenFractionPastEdge(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, edge) -- 1 equivalent call inferred from this helper
	local halfVector2_3 = vector2_3 / 2

	if edge == Edge.Left then
		return (halfVector2_3.X - vector2.X) / vector2_3.X
	end

	return (vector2.X + halfVector2_3.X - vector2_2.X) / vector2_3.X
end

function Stash.resolveEdge(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, p)
	local v = p.minimumHiddenFraction
	local edge = nil

	for _, edge2 in p.edges do
		local v2 = hiddenFractionPastEdge(vector2, vector2_2, vector2_3, edge2) -- inferred equivalent call

		if not (v < v2) then
			continue
		end

		edge = edge2
		v = v2
	end

	return edge
end

function Stash.target(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, p, p2, p3: number)
	local clampCenter = Geometry.clampCenter(vector2, vector2_2, vector2_3)
	local halfVector2_3 = vector2_3 / 2

	if p2 == Edge.Left then
		return Vector2.new(p.visiblePixels - halfVector2_3.X - p3, clampCenter.Y)
	end

	return Vector2.new(vector2_2.X + halfVector2_3.X - p.visiblePixels + p3, clampCenter.Y)
end

function Stash.clampCenter(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, p)
	local centerLimits = Geometry.centerLimits(vector2_2, vector2_3)

	if table.find(p.edges, Edge.Left) ~= nil then
		centerLimits.left = -1e999
	end

	if table.find(p.edges, Edge.Right) ~= nil then
		centerLimits.right = 1e999
	end

	return Geometry.clampToLimits(vector2, centerLimits)
end

local function stashedSpot(p, data, p2, edge)
	local target = Stash.target(data.center, data.boundsSize, data.windowSize, p2, edge, data.screenInset(edge))
	local normalizedCenter = Geometry.normalizedCenter(target, data.boundsSize)
	return {
		center = target,
		corner = p.corner,
		edge = edge,
		normalizedPosition = Vector2.new(edge == Edge.Left and 0 or 1, normalizedCenter.Y)
	}
end

local function allowedEdge(edge, p) -- 2 equivalent calls inferred from this helper
	if edge == nil or table.find(p.edges, edge) == nil then
		return nil
	end

	return edge
end

function Stash.follow(data, p)
	local v = allowedEdge(data.dock.edge, p) -- inferred equivalent call

	if v == nil then
		return Stash.clampCenter(data.center, data.boundsSize, data.windowSize, p)
	end

	return Stash.target(data.center, data.boundsSize, data.windowSize, p, v, data.screenInset(v))
end

function Stash.release(p, data, p2)
	local edge = Stash.resolveEdge(data.center, data.boundsSize, data.windowSize, p2)

	if edge == nil then
		return p
	end

	return stashedSpot(p, data, p2, edge)
end

function Stash.rest(p, p2, p3)
	local edge = allowedEdge(p2.dock.edge, p3) -- inferred equivalent call

	if edge == nil then
		return p
	end

	return stashedSpot(p, p2, p3, edge)
end

return Stash
