local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
local module = require("@luauforge/bundled/dJT")
local module2 = require("@luauforge/bundled/ejR")
require("@luauforge/bundled/egP")

return Rodux.createReducer({}, {
	[module2.name] = function(p2, p3)
		module.isType(p3.uprankedItems, "table", "items data must be a table.")
		return p3.uprankedItems
	end
})
