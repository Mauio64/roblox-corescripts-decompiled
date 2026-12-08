local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local module = require("@luauforge/bundled/hfF")

local module2 = require("@luauforge/bundled/hip")
local module3 = require("@luauforge/bundled/hiE")
local module4 = require("@luauforge/bundled/hiO")

local module5 = require("@luauforge/bundled/hiU")
local module6 = require("@luauforge/bundled/hiX")
local module7 = require("@luauforge/deferred/hjd")
local module8 = require("@luauforge/bundled/hkf")

local module9 = require("@luauforge/deferred/hmd")

local module10 = require("@luauforge/bundled/him")

local fFlagAXGifting = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXGifting

local v5 = {
	[avatarScreen.ItemDetails] = module,
	[avatarScreen.ResellersPage] = module3,
	[avatarScreen.SellItemPage] = module4,
	[avatarScreen.TryOnItem] = module7,
	[avatarScreen.ItemOwnershipPage] = module5,
	[avatarScreen.SellItemPeekView] = module6,
	[avatarScreen.AvatarBackground] = module10(module8),
	[avatarScreen.OutfitDetails] = module2,
	[avatarScreen.AppCatalogContextMenuHost] = module9
}

if not fFlagAXGifting then
	return v5
end

local components = require("@luauforge/bundled/hhN").Components
local module11 = require("@luauforge/deferred/hme")

v5[avatarScreen.SendGiftRecipientPicker] = module11(components.AvatarItemGiftRecipientPicker)
v5[avatarScreen.SendGiftReview] = module11(components.AvatarItemGiftReviewSheet)

return v5
