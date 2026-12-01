local Behaviors = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Behaviors")
require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Corner")
local Geometry = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Geometry")
require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Stash")

local function freeSpot(p2, p3)
	return {
		center = p2,
		normalizedPosition = Geometry.normalizedCenter(p2, p3)
	}
end

local function cornerSpot(p2, p3, p4)
	return {
		center = Geometry.cornerTarget(p3, p4, p2),
		corner = p2,
		normalizedPosition = Geometry.normalizedCornerPosition(p2)
	}
end

local function cornerFor(data)
	return data.dock.corner or Geometry.nearestCorner(data.center, data.boundsSize)
end

return {
	[Behaviors.Contained] = {
		animateRelease = false,
		release = function(data)
			local clampCenter = Geometry.clampCenter(data.center, data.boundsSize, data.windowSize)
			local boundsSize = data.boundsSize
			return {
				center = clampCenter,
				normalizedPosition = Geometry.normalizedCenter(clampCenter, boundsSize)
			}
		end,
		rest = function(data)
			local clampCenter = Geometry.clampCenter(data.desiredCenter, data.boundsSize, data.windowSize)
			local boundsSize = data.boundsSize
			return {
				center = clampCenter,
				normalizedPosition = Geometry.normalizedCenter(clampCenter, boundsSize)
			}
		end
	},
	[Behaviors.CornerDock] = {
		animateRelease = true,
		release = function(data)
			local fixedAxisCorner = Geometry.fixedAxisCorner(
				data.center,
				data.boundsSize,
				data.windowSize,
				data.dock.corner or Geometry.nearestCorner(data.center, data.boundsSize)
			)
			local boundsSize = data.boundsSize
			local windowSize = data.windowSize
			return {
				center = Geometry.cornerTarget(boundsSize, windowSize, fixedAxisCorner),
				corner = fixedAxisCorner,
				normalizedPosition = Geometry.normalizedCornerPosition(fixedAxisCorner)
			}
		end,
		rest = function(data)
			local corner = data.dock.corner or Geometry.nearestCorner(data.center, data.boundsSize)

			local boundsSize = data.boundsSize
			local windowSize = data.windowSize
			return {
				center = Geometry.cornerTarget(boundsSize, windowSize, corner),
				corner = corner,
				normalizedPosition = Geometry.normalizedCornerPosition(corner)
			}
		end
	}
}
