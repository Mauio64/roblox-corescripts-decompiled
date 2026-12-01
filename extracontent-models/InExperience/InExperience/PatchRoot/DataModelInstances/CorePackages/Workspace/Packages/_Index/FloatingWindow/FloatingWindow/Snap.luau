local Behaviors = require(script.Parent.Behaviors)
require(script.Parent.Corner)
local Geometry = require(script.Parent.Geometry)
require(script.Parent.Stash)

local function freeSpot(center: Vector2, boundsSize: Vector2) -- 2 equivalent calls inferred from this helper
	return {
		center = center,
		normalizedPosition = Geometry.normalizedCenter(center, boundsSize)
	}
end

local function cornerSpot(corner, boundsSize: Vector2, windowSize: Vector2) -- 2 equivalent calls inferred from this helper
	return {
		center = Geometry.cornerTarget(boundsSize, windowSize, corner),
		corner = corner,
		normalizedPosition = Geometry.normalizedCornerPosition(corner)
	}
end

local function cornerFor(data) -- 2 equivalent calls inferred from this helper
	return data.dock.corner or Geometry.nearestCorner(data.center, data.boundsSize)
end

return {
	[Behaviors.Contained] = {
		animateRelease = false,
		release = function(data)
			return freeSpot(Geometry.clampCenter(data.center, data.boundsSize, data.windowSize), data.boundsSize) -- inferred equivalent call
		end,
		rest = function(data)
			return freeSpot(Geometry.clampCenter(data.desiredCenter, data.boundsSize, data.windowSize), data.boundsSize) -- inferred equivalent call
		end
	},
	[Behaviors.CornerDock] = {
		animateRelease = true,
		release = function(data)
			return cornerSpot( -- inferred equivalent call
				Geometry.fixedAxisCorner(data.center, data.boundsSize, data.windowSize, cornerFor(data)), -- inferred equivalent call
				data.boundsSize,
				data.windowSize
			)
		end,
		rest = function(data)
			return cornerSpot(cornerFor(data), data.boundsSize, data.windowSize) -- inferred equivalent call
		end
	}
}
