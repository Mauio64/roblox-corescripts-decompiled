local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/dSk")

local module2 = require("@luauforge/bundled/dXb")
local module3 = require("@luauforge/bundled/dXK")
local module4 = require("@luauforge/bundled/dXQ")
local module5 = require("@luauforge/bundled/dYf")
local itemDetailsPeekView = module.Reducers.ItemDetailsPeekView
local avatarExperienceLoaded = module.Reducers.AvatarExperienceLoaded
local module6 = require("@luauforge/bundled/dYh")
local module7 = require("@luauforge/bundled/dYj")
local module8 = require("@luauforge/bundled/dYk")
require("@luauforge/bundled/dWI")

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
