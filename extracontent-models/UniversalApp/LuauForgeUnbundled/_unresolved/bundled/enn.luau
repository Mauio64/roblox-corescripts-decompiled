local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eno")
local module2 = require("@luauforge/bundled/ens")

return Rodux.combineReducers({
	AvailableToSellAssets = module,
	CurrentlySellingAssets = module2
})
