local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eis")
local module2 = require("@luauforge/bundled/eiw")
local module3 = require("@luauforge/bundled/eix")
local module4 = require("@luauforge/bundled/eiy")

return Rodux.combineReducers({
	WidgetInfo = module,
	SearchPageWidgetInfo = module3,
	ContextWidgetInfo = module4,
	HydratedWidgetData = module2
})
