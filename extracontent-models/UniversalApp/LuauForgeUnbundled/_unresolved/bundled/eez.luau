local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eeA")

return Rodux.createReducer(nil, {
	[module.name] = function(p2, p3)
		return p3.selectedAccessory
	end
})
