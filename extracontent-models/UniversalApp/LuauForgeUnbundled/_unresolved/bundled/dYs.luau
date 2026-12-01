local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/dYt")
local module2 = require("@luauforge/bundled/dZu")
local module3 = require("@luauforge/bundled/dZw")
local module4 = require("@luauforge/bundled/dZy")
local module5 = require("@luauforge/bundled/dZB")
local module6 = require("@luauforge/bundled/dZD")
local module7 = require("@luauforge/bundled/dZF")
local module8 = require("@luauforge/bundled/dZH")
local module9 = require("@luauforge/bundled/dZJ")
local module10 = require("@luauforge/bundled/dZL")
local module11 = require("@luauforge/bundled/dZN")
local module12 = require("@luauforge/bundled/dZS")
local module13 = require("@luauforge/bundled/dZX")
local module14 = require("@luauforge/bundled/dZY")
local module15 = require("@luauforge/bundled/eab")
local module16 = require("@luauforge/bundled/ead")
require("@luauforge/bundled/dSk")
require("@luauforge/bundled/dWI")

local module17 = require("@luauforge/bundled/dYH")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXUseSignalsForBodyColorPickerSettings = AvatarExperienceFlags.FFlagAXUseSignalsForBodyColorPickerSettings
local fFlagAXUseSignalsForAvatarSettings = AvatarExperienceFlags.FFlagAXUseSignalsForAvatarSettings
local module19 = require("@luauforge/bundled/eae")

local combineReducers = Rodux.combineReducers

if fFlagAXUseSignalsForAvatarSettings then
	module5 = nil
end

if not module19() then
	module9 = nil
end

if fFlagAXUseSignalsForBodyColorPickerSettings then
	module12 = nil
end

if not module17() then
	module16 = nil
end

return combineReducers({
	Character = module,
	Categories = module2,
	EquippedEmotes = module3,
	OutfitInfos = module4,
	AvatarSettings = module5,
	DefaultBodyColorRanges = module6,
	PageFinished = module7,
	RecommendedItems = module8,
	UprankedItems = module9,
	PageLoaded = module10,
	NewItemNotifications = module11,
	BodyColorPickerSettings = module12,
	HasAvatarData = module13,
	UserInventoryRecommendations = module14,
	UserInventoryRecommendationsFetchStatus = module15,
	GrantedItems = module16
})
