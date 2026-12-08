local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/eaN")

local module = require("@luauforge/bundled/enU")
local module2 = require("@luauforge/bundled/enV")
local module3 = require("@luauforge/bundled/enJ")
local module4 = require("@luauforge/bundled/enI")
local module5 = require("@luauforge/bundled/ehr")

local module6 = require("@luauforge/bundled/eha")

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
