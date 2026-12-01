local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/dYu")
local module2 = require("@luauforge/bundled/dYx")
local module3 = require("@luauforge/bundled/dYz")
local module4 = require("@luauforge/bundled/dYB")
local module5 = require("@luauforge/bundled/dYD")
local module6 = require("@luauforge/bundled/dZc")
local module7 = require("@luauforge/bundled/dZs")
require("@luauforge/bundled/dWI")

return Rodux.combineReducers({
	AvatarType = module,
	AvatarScales = module2,
	BodyColor3s = module4,
	BodyPartRangeIds = module3,
	EquippedAssets = module6,
	OwnedItemIdsBySubtype = module5,
	OutfitOrAsset = module7
})
