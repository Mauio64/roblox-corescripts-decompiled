require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Corner")
local Edge = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Edge")
local Geometry = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Geometry")
require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Types")

local v5 = {}

local function hiddenFractionPastEdge(p2, p3, p4, p5)
	local v6 = p4 / 2

	if p5 == Edge.Left then
		return (v6.X - p2.X) / p4.X
	end

	return (p2.X + v6.X - p3.X) / p4.X
end

function v5.resolveEdge(p2, p3, p4, p5)
	local v6 = p5.minimumHiddenFraction
	local edge = nil

	for k, edge2 in p5.edges do
		local v7 = p4 / 2
		local v8 = if edge2 == Edge.Left then (v7.X - p2.X) / p4.X else (p2.X + v7.X - p3.X) / p4.X

		if not (v6 < v8) then
			continue
		end

		edge = edge2
		v6 = v8
	end

	return edge
end

function v5.target(p2, p3, p4, p5, p6, p7)
	local clampCenter = Geometry.clampCenter(p2, p3, p4)
	local v6 = p4 / 2

	if p6 == Edge.Left then
		return Vector2.new(p5.visiblePixels - v6.X - p7, clampCenter.Y)
	end

	return Vector2.new(p3.X + v6.X - p5.visiblePixels + p7, clampCenter.Y)
end

function v5.clampCenter(p2, p3, p4, p5)
	local centerLimits = Geometry.centerLimits(p3, p4)

	if table.find(p5.edges, Edge.Left) ~= nil then
		centerLimits.left = -1e999
	end

	if table.find(p5.edges, Edge.Right) ~= nil then
		centerLimits.right = 1e999
	end

	return Geometry.clampToLimits(p2, centerLimits)
end

local function stashedSpot(p2, data, p3, edge)
	local target = v5.target(
		data.center,
		data.boundsSize,
		data.windowSize,
		p3,
		edge,
		data.screenInset(edge)
	)
	local normalizedCenter = Geometry.normalizedCenter(target, data.boundsSize)
	return {
		center = target,
		corner = p2.corner,
		edge = edge,
		normalizedPosition = Vector2.new(edge == Edge.Left and 0 or 1, normalizedCenter.Y)
	}
end

local function allowedEdge(p2, p3)
	if p2 == nil or table.find(p3.edges, p2) == nil then
		return nil
	end

	return p2
end

function v5.follow(data, p2)
	local edge = data.dock.edge

	if edge == nil or table.find(p2.edges, edge) == nil then
		edge = nil
	end

	if edge == nil then
		return v5.clampCenter(data.center, data.boundsSize, data.windowSize, p2)
	end

	return v5.target(data.center, data.boundsSize, data.windowSize, p2, edge, data.screenInset(edge))
end

function v5.release(p2, data, p3)
	local edge = v5.resolveEdge(data.center, data.boundsSize, data.windowSize, p3)

	if edge == nil then
		return p2
	end

	return stashedSpot(p2, data, p3, edge)
end

function v5.rest(p2, p3, p4)
	local edge = p3.dock.edge

	if edge == nil or table.find(p4.edges, edge) == nil then
		edge = nil
	end

	if edge == nil then
		return p2
	end

	return stashedSpot(p2, p3, p4, edge)
end

return v5
