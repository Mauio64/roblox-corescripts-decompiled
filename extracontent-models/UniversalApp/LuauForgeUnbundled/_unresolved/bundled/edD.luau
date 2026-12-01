local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/edE")
local module2 = require("@luauforge/bundled/edA")
local module3 = require("@luauforge/bundled/edB")
local module4 = require("@luauforge/bundled/dXk")
require("@luauforge/bundled/dWI")

local module5 = require("@luauforge/bundled/dWT")

return Rodux.createReducer(module4.DefaultFilters.PriceRange, {
	[module.name] = function(p2, p3)
		return p3.priceRange
	end,
	[module2.name] = function(p2, p3)
		return module4.DefaultFilters.PriceRange
	end,
	[module3.name] = function(p2, p3)
		return p3.PriceRange or p2
	end,
	[module5.name] = function(p2, p3)
		return p3.priceRange or p2
	end
})
