local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/edg")
local module2 = require("@luauforge/bundled/edk")

return Rodux.combineReducers({
	AvailableToSellAssets = module,
	CurrentlySellingAssets = module2
})
