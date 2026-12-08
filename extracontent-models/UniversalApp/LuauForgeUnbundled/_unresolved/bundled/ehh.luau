local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eaN")

local module2 = require("@luauforge/bundled/ehi")
local module3 = require("@luauforge/bundled/ehR")
local module4 = require("@luauforge/bundled/ehX")
local module5 = require("@luauforge/bundled/eim")
local itemDetailsPeekView = module.Reducers.ItemDetailsPeekView
local avatarExperienceLoaded = module.Reducers.AvatarExperienceLoaded
local module6 = require("@luauforge/bundled/eio")
local module7 = require("@luauforge/bundled/eiq")
local module8 = require("@luauforge/bundled/eir")
require("@luauforge/bundled/egP")

return Rodux.combineReducers({
	AssetInfos = module2,
	BundleInfos = module3,
	Collectibles = module4,
	ItemDetailsExpanded = module5,
	ItemDetailsPeekView = itemDetailsPeekView,
	AvatarExperienceLoaded = avatarExperienceLoaded,
	PlayEmoteInBackground = module6,
	FullView = module7,
	Widgets = module8
})
