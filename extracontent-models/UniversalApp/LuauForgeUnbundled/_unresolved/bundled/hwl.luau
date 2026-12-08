local memoize = require("@game/CorePackages/Workspace/Packages/AppCommonLib").memoize
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module3 = require("@luauforge/bundled/fRd")
local module4 = require("@luauforge/bundled/ehk")
local module5 = require("@luauforge/bundled/fRy")
require("@luauforge/bundled/egP")
require("@luauforge/bundled/eaM")

local module6 = require("@luauforge/bundled/ejy")
local fFlagAXBackgroundsOutfitHighlight = AvatarExperienceFlags.FFlagAXBackgroundsOutfitHighlight

local inventoryItemType = module3.Enums.InventoryItemType

local function isWearingSearchResult(p2, p3, items, p4, p5, p6, p7, p8, p9)
	local itemId = p2.itemId

	if p3.PageType == module4.PageType.Emotes then
		local v5 = p8.slotInfo[p8.selectedSlot]
		return v5 ~= nil and v5.assetId == itemId
	end

	if not items then
		return false
	end

	if p2.inventoryItemType == inventoryItemType.Outfit then
		local v5 = p7[itemId]

		return v5 ~= nil
			and module5.isWearingOutfitNoState(v5, p6, p4, items, p5, module6() and true or nil, nil, p9)
	end

	for k, item in items do
		if item[itemId] then
			return true
		end
	end

	return false
end

local v5 = memoize(function(options, p2, p3, p4, p5, p6, p7, p8, p9)
	local result = {}

	for k, v6 in options or {} do
		if v6.itemId and v6.inventoryItemType then
			result[v6.inventoryItemType .. ":" .. v6.itemId] = isWearingSearchResult(v6, p2, p3, p4, p5, p6, p7, p8, p9)
		end
	end

	return result
end)
return {
	selectSearchResultIsWearing = function(p2, p3, p4)
		local equippedAssets = p2.AvatarExperience.AvatarEditor.Character.EquippedAssets
		local bodyColor3s = p2.AvatarExperience.AvatarEditor.Character.BodyColor3s
		local avatarScales = p2.AvatarExperience.AvatarEditor.Character.AvatarScales
		local avatarType = p2.AvatarExperience.AvatarEditor.Character.AvatarType
		local outfitInfos = p2.AvatarExperience.AvatarEditor.OutfitInfos
		local equippedEmotes = p2.AvatarExperience.AvatarEditor.EquippedEmotes

		local v7 = if fFlagAXBackgroundsOutfitHighlight then AvatarExperienceCommon.Backgrounds.selectActiveBackground(p2) else nil
		return v5(
			p3,
			p4,
			equippedAssets,
			bodyColor3s,
			avatarScales,
			avatarType,
			outfitInfos,
			equippedEmotes,
			v7
		)
	end,
	getSearchResultKey = function(p2, p3)
		return p2 .. ":" .. p3
	end
}
