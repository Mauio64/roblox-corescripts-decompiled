local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Foundation = require(parent.Foundation)

require(AvatarWorkshop.Stores.AvatarStateTypes)
local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local InventorySlotsData = require(AvatarWorkshop.Constants.InventorySlotsData)
require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)
local BodyPartColors = require(script.Parent.BodyPartColors)
local getEquippedAssetIdsOfTypes = require(script.Parent.getEquippedAssetIdsOfTypes)

local CirclePlus = Foundation.Enums.IconName.CirclePlus

local function getSlotAssetIds(p: string, p2)
	local v = InventorySlotsData[p]
	local v2 = InventoryPagesData[p]
	local equippedAssetTypes = v and v.equippedAssetTypes or v2 and v2.assetTypes

	if equippedAssetTypes == nil then
		return {}
	end

	local result = {}

	for _, v3 in getEquippedAssetIdsOfTypes(p2, equippedAssetTypes) do
		local v4 = tonumber(v3)

		if v4 then
			table.insert(result, v4)
		end
	end

	return result
end

local function getInventorySlots(p: string, p2)
	local v = InventorySlotsData[p]
	local placeholderIcon = if v then v.placeholderIcon else CirclePlus
	local v2 = {
		slotType = "Asset",
		content = { placeholderIcon = placeholderIcon }
	}

	if p2 == nil then
		return { v2 }
	end

	if v and v.showsBody then
		local humanoidDescription = p2.humanoidDescription
		return {
			{
				slotType = "Body",
				content = {
					head = humanoidDescription.Head,
					torso = humanoidDescription.Torso,
					rightArm = humanoidDescription.RightArm,
					leftArm = humanoidDescription.LeftArm,
					rightLeg = humanoidDescription.RightLeg,
					leftLeg = humanoidDescription.LeftLeg
				}
			}
		}
	end

	if v and v.showsSkinColors then
		return {
			{
				slotType = "SkinColor",
				content = {
					skinColors = BodyPartColors.getColors(p2.humanoidDescription)
				}
			}
		}
	end

	local slotAssetIds = getSlotAssetIds(p, p2)

	if #slotAssetIds == 0 then
		return { v2 }
	end

	local result = {}

	for _, slotAssetId in slotAssetIds do
		table.insert(result, {
			slotType = "Asset",
			content = { assetId = slotAssetId, placeholderIcon = placeholderIcon }
		})
	end

	return result
end

return getInventorySlots
