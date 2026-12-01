local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dSk")

local module = require("@luauforge/bundled/edI")
local module2 = require("@luauforge/bundled/edA")
local module3 = require("@luauforge/bundled/edB")
local module4 = require("@luauforge/bundled/dXk")

local module5 = require("@luauforge/bundled/dWT")

return Rodux.createReducer(module4.DefaultFilters.CreatorFilter, {
	[module.name] = function(p2, p3)
		return p3.creatorFilter
	end,
	[module2.name] = function(p2, p3)
		return module4.DefaultFilters.CreatorFilter
	end,
	[module3.name] = function(p2, p3)
		return p3.CreatorFilter or p2
	end,
	[module5.name] = function(p2, p3)
		return p3.creatorFilter or p2
	end
})
