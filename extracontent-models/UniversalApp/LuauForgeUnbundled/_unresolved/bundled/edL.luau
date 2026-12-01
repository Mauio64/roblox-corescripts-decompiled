local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dSk")

local module = require("@luauforge/bundled/edM")
local module2 = require("@luauforge/bundled/edN")
local module3 = require("@luauforge/bundled/edB")
local module4 = require("@luauforge/bundled/edA")
local module5 = require("@luauforge/bundled/dXk")

local module6 = require("@luauforge/bundled/dWT")

return Rodux.createReducer(module5.DefaultFilters.SelectedTopics, {
	[module2.name] = function(p2, p3)
		return p3.selectedTopics
	end,
	[module.name] = function(p2, p3)
		return module5.DefaultFilters.SelectedTopics
	end,
	[module3.name] = function(p2, p3)
		return p3.SelectedTopics or p2
	end,
	[module4.name] = function(p2, p3)
		return module5.DefaultFilters.SelectedTopics
	end,
	[module6.name] = function(p2, p3)
		return p3.topics or p2
	end
})
