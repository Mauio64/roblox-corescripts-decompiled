local CorePackages = game:GetService("CorePackages")

local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dSk")

local module = require("@luauforge/bundled/dXd")
local module2 = require("@luauforge/bundled/dZO")
local module3 = require("@luauforge/bundled/dZP")
local module4 = require("@luauforge/bundled/dZQ")
local module5 = require("@luauforge/bundled/dZR")

local module6 = require("@luauforge/bundled/dYI")

return Rodux.createReducer({}, {
	[module2.name] = function(p2, p3)
		return Cryo.Dictionary.join(p2, { [p3.assetTypeId] = true })
	end,
	[module3.name] = function(p2, p3)
		return Cryo.Dictionary.join(p2, { [p3.assetTypeId] = false })
	end,
	[module4.name] = function(p2, p3)
		if module6() then
			return Cryo.Dictionary.join(p2, { [p3.outfitType] = true })
		elseif p3.outfitType == module.OutfitTypes.DynamicHead then
			return Cryo.Dictionary.join(p2, {
				[module.NewDHOutfitNotificationKey] = true
			})
		else
			return Cryo.Dictionary.join(p2, { [module.NewOutfitNotificationKey] = true })
		end
	end,
	[module5.name] = function(p2, p3)
		if module6() then
			return Cryo.Dictionary.join(p2, { [p3.outfitType] = false })
		elseif p3.outfitType == module.OutfitTypes.DynamicHead then
			return Cryo.Dictionary.join(p2, {
				[module.NewDHOutfitNotificationKey] = false
			})
		else
			return Cryo.Dictionary.join(p2, {
				[module.NewOutfitNotificationKey] = false
			})
		end
	end
})
