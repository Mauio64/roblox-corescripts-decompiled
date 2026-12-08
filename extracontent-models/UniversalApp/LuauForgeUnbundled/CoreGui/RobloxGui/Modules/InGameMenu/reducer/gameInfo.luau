local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)

local SetGameNameAndDescription = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Actions/SetGameNameAndDescription")

return Rodux.createReducer({ obtainedCatalogMetadata = false }, {
	[SetGameNameAndDescription.name] = function(p2, p3)
		return Cryo.Dictionary.join({ obtainedCatalogMetadata = true }, p3.metadata)
	end
})
