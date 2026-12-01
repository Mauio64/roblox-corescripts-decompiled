local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dSk")

local module = require("@luauforge/bundled/edz")
local module2 = require("@luauforge/bundled/edA")
local module3 = require("@luauforge/bundled/edB")
require("@luauforge/bundled/dWX")
local module4 = require("@luauforge/bundled/dXk")

local module5 = require("@luauforge/bundled/dWT")

return Rodux.createReducer(module4.DefaultFilters.CatalogSortAggregation, {
	[module.name] = function(p2, p3)
		return p3.sortAggregation
	end,
	[module2.name] = function(p2, p3)
		return module4.DefaultFilters.CatalogSortAggregation
	end,
	[module3.name] = function(p2, p3)
		return p3.CatalogSortAggregation or p2
	end,
	[module5.name] = function(p2, p3)
		return p3.sortAggregation or p2
	end
})
