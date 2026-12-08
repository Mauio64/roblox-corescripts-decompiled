local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eiA")
local module2 = require("@luauforge/bundled/ejB")
local module3 = require("@luauforge/bundled/ejD")
local module4 = require("@luauforge/bundled/ejF")
local module5 = require("@luauforge/bundled/ejI")
local module6 = require("@luauforge/bundled/ejK")
local module7 = require("@luauforge/bundled/ejM")
local module8 = require("@luauforge/bundled/ejO")
local module9 = require("@luauforge/bundled/ejQ")
local module10 = require("@luauforge/bundled/ejS")
local module11 = require("@luauforge/bundled/ejU")
local module12 = require("@luauforge/bundled/ejZ")
local module13 = require("@luauforge/bundled/eke")
local module14 = require("@luauforge/bundled/ekf")
local report = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/reducer/report")
local module16 = require("@luauforge/bundled/ekk")
require("@luauforge/bundled/eaN")
require("@luauforge/bundled/egP")

local module17 = require("@luauforge/bundled/eiO")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXUseSignalsForBodyColorPickerSettings = AvatarExperienceFlags.FFlagAXUseSignalsForBodyColorPickerSettings
local fFlagAXUseSignalsForAvatarSettings = AvatarExperienceFlags.FFlagAXUseSignalsForAvatarSettings
local module19 = require("@luauforge/bundled/ekl")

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
	UserInventoryRecommendationsFetchStatus = report,
	GrantedItems = module16
})
