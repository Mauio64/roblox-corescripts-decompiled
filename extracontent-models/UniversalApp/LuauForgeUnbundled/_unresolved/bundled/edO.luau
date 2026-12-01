local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dSk")

local module = require("@luauforge/bundled/edP")
local module2 = require("@luauforge/bundled/edA")
local module3 = require("@luauforge/bundled/edB")
local module4 = require("@luauforge/bundled/dXk")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local module5 = require("@luauforge/bundled/dWT")

return Rodux.createReducer(module4.DefaultFilters.WearTimeFilter, {
	[module.name] = function(p2, p3)
		return p3.wearTimeFilter
	end,
	[module2.name] = function(p2, p3)
		return module4.DefaultFilters.WearTimeFilter
	end,
	[module3.name] = function(p2, p3)
		return p3.WearTimeFilter or p2
	end,
	[module5.name] = function(p2, p3)
		return p3.wearTimeFilter or p2
	end
})
