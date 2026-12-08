local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eiB")
local module2 = require("@luauforge/bundled/eiE")
local module3 = require("@luauforge/bundled/eiG")
local module4 = require("@luauforge/bundled/eiI")
local module5 = require("@luauforge/bundled/eiK")
local module6 = require("@luauforge/bundled/ejj")
local module7 = require("@luauforge/bundled/ejz")
require("@luauforge/bundled/egP")

return Rodux.combineReducers({
	AvatarType = module,
	AvatarScales = module2,
	BodyColor3s = module4,
	BodyPartRangeIds = module3,
	EquippedAssets = module6,
	OwnedItemIdsBySubtype = module5,
	OutfitOrAsset = module7
})
