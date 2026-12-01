local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local AvatarExperienceModel = require(parent.AvatarExperienceModel)
require(parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

local InventoryOutfitType = AvatarExperienceModel.Enums.InventoryOutfitType
local InventoryTypeIdToInventoryOutfitType = AvatarExperienceModel.Constants.InventoryTypeIdToInventoryOutfitType
local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local v = {
	Enum.AvatarAssetType.Torso,
	Enum.AvatarAssetType.LeftArm,
	Enum.AvatarAssetType.RightArm,
	Enum.AvatarAssetType.LeftLeg,
	Enum.AvatarAssetType.RightLeg
}

local function isFullyQualifiedOutfit(p): boolean
	local set = {}

	for _, asset in p.assets do
		local v2 = assetTypeFromId[asset.assetType.id]

		if v2 then
			set[v2] = true
		end
	end

	for _, v2 in v do
		if not set[v2] then
			return false
		end
	end

	for k in set do
		local v2 = assetTypeToAccessoryType[k]

		if v2 and v2 ~= Enum.AccessoryType.Hair or k == Enum.AvatarAssetType.Gear then
			return true
		end
	end

	return false
end

local function getOutfitKind(p: number, p2): string
	local inventoryOutfitType = InventoryTypeIdToInventoryOutfitType[tostring(p)]

	if inventoryOutfitType == InventoryOutfitType.Avatar then
		return "EditableAvatar"
	end

	if isFullyQualifiedOutfit(p2) then
		return "FullyQualifiedOutfit"
	end

	if inventoryOutfitType == InventoryOutfitType.DynamicHead then
		return "DynamicHead"
	end

	if inventoryOutfitType == InventoryOutfitType.Shoes then
		return "Shoes"
	end

	if inventoryOutfitType == InventoryOutfitType.Animations then
		return "Animations"
	end

	if
		inventoryOutfitType == InventoryOutfitType.PurchasedMakeup
		or inventoryOutfitType == InventoryOutfitType.CreatedMakeup
	then
		return "Makeup"
	end

	return "Other"
end

return getOutfitKind
