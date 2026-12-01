local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/dXR")

local CollectibleResellableInstances = require("@game/CoreGui/RobloxGui/Modules/InspectAndBuy/Reducers/CollectibleResellableInstances")

local module3 = require("@luauforge/bundled/dYa")
local module4 = require("@luauforge/bundled/dYd")

return Rodux.combineReducers({
	CollectiblesItemInfo = module,
	CollectiblesResellableInstances = CollectibleResellableInstances,
	CollectiblesMarketplaceResaleParameters = module3,
	CollectiblesResellersInstances = module4
})
