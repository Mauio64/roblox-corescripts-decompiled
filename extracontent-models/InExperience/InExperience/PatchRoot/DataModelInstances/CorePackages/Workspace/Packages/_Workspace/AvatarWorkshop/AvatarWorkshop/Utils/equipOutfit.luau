local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

require(parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
require(AvatarWorkshop.Utils.getOutfitKind)
local wearOutfitAssets = require(AvatarWorkshop.Utils.wearOutfitAssets)

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local v = {
	Enum.AvatarAssetType.Head,
	Enum.AvatarAssetType.DynamicHead,
	Enum.AvatarAssetType.EyebrowAccessory,
	Enum.AvatarAssetType.EyelashAccessory,
	Enum.AvatarAssetType.MoodAnimation
}

local v2 = {
	Enum.AvatarAssetType.EyebrowAccessory,
	Enum.AvatarAssetType.EyelashAccessory,
	Enum.AvatarAssetType.FaceMakeup,
	Enum.AvatarAssetType.EyeMakeup,
	Enum.AvatarAssetType.LipMakeup
}

local function equipWithFullReset(p, p2, p3)
	local avatarStateFromOutfitDetail = createAvatarStateFromOutfitDetail(p2)
	local humanoidDescription = avatarStateFromOutfitDetail.humanoidDescription
	local humanoidDescription2 = p.humanoidDescription
	humanoidDescription:SetEmotes(humanoidDescription2:GetEmotes())
	humanoidDescription:SetEquippedEmotes(humanoidDescription2:GetEquippedEmotes())
	local spawnEffect = HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription2)

	if spawnEffect and HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) == nil then
		local clone = spawnEffect:Clone()
		clone.Parent = humanoidDescription
	end

	if p3 ~= "FullyQualifiedOutfit" then
		return avatarStateFromOutfitDetail
	end

	humanoidDescription.HeadColor = humanoidDescription2.HeadColor
	humanoidDescription.TorsoColor = humanoidDescription2.TorsoColor
	humanoidDescription.LeftArmColor = humanoidDescription2.LeftArmColor
	humanoidDescription.RightArmColor = humanoidDescription2.RightArmColor
	humanoidDescription.LeftLegColor = humanoidDescription2.LeftLegColor
	humanoidDescription.RightLegColor = humanoidDescription2.RightLegColor

	return avatarStateFromOutfitDetail
end

local function mergeOutfit(data, p, p2)
	local v3 = {}
	local v4 = false

	for _, asset in p.assets do
		local v5 = assetTypeFromId[asset.assetType.id]

		if not v5 then
			continue
		end

		table.insert(v3, v5)

		if v5 == Enum.AvatarAssetType.Head or v5 == Enum.AvatarAssetType.DynamicHead then
			v4 = true
		end
	end

	if v4 or p2 == "DynamicHead" then
		table.move(v, 1, #v, #v3 + 1, v3)
	end

	if p2 == "DynamicHead" then
		table.insert(v3, Enum.AvatarAssetType.Face)
	elseif p2 == "Makeup" then
		table.move(v2, 1, #v2, #v3 + 1, v3)
	end

	local clone = data.humanoidDescription:Clone()
	HumanoidDescriptionAssets.clearAssetTypes(clone, v3)
	local v5 = wearOutfitAssets(clone, p)
	return {
		humanoidDescription = clone,
		rigType = data.rigType,
		gearId = v5 or data.gearId
	}
end

local function equipOutfit(p, p2, p3)
	if p3 == "EditableAvatar" or p3 == "FullyQualifiedOutfit" then
		return equipWithFullReset(p, p2, p3)
	end

	return mergeOutfit(p, p2, p3)
end

return equipOutfit
