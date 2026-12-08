local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/eaN")

local module = require("@luauforge/bundled/enS")
local module2 = require("@luauforge/bundled/enI")
local module3 = require("@luauforge/bundled/enJ")
require("@luauforge/bundled/ehb")
local module4 = require("@luauforge/bundled/ehr")

local module5 = require("@luauforge/bundled/eha")

return Rodux.createReducer(module4.DefaultFilters.UnavailableItemFilter, {
	[module.name] = function(p2, p3)
		return p3.unavailableItemFilter
	end,
	[module2.name] = function(p2, p3)
		return module4.DefaultFilters.UnavailableItemFilter
	end,
	[module3.name] = function(p2, p3)
		return p3.UnavailableItemFilter or p2
	end,
	[module5.name] = function(p2, p3)
		return p3.unavailableItemFilter or p2
	end
})
