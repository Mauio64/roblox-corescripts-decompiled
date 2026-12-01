local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/dYl")
local module2 = require("@luauforge/bundled/dYp")
local module3 = require("@luauforge/bundled/dYq")
local module4 = require("@luauforge/bundled/dYr")

return Rodux.combineReducers({
	WidgetInfo = module,
	SearchPageWidgetInfo = module3,
	ContextWidgetInfo = module4,
	HydratedWidgetData = module2
})
