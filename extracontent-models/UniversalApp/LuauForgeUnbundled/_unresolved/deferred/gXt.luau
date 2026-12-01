local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local module = require("@luauforge/deferred/gXu")

local module2 = require("@luauforge/deferred/haf")
local module3 = require("@luauforge/deferred/hau")
local module4 = require("@luauforge/deferred/haE")

local module5 = require("@luauforge/deferred/haK")
local module6 = require("@luauforge/deferred/haN")
local module7 = require("@luauforge/deferred/haT")
local module8 = require("@luauforge/deferred/hbU")

local module9 = require("@luauforge/deferred/hdR")

local module10 = require("@luauforge/deferred/hab")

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

local components = require("@luauforge/deferred/gZC").Components
local module11 = require("@luauforge/deferred/hdS")

v5[avatarScreen.SendGiftRecipientPicker] = module11(components.AvatarItemGiftRecipientPicker)
v5[avatarScreen.SendGiftReview] = module11(components.AvatarItemGiftReviewSheet)

return v5
