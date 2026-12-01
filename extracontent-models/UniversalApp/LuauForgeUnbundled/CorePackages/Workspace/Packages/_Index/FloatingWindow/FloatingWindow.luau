local module = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Behaviors")
local module2 = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Corner")
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Edge")
local module4 = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/PlacementKind")
require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Types")
return {
	Behaviors = module,
	Corner = module2,
	Edge = module3,
	PlacementKind = module4,
	Window = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Window")
}
