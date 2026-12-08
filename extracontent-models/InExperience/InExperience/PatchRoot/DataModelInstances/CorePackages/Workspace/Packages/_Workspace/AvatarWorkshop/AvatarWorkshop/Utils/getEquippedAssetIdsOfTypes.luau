local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssets = require(script.Parent.HumanoidDescriptionAssets)

local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local assetTypeToMakeupType = AvatarAssetTypeMappings.assetTypeToMakeupType
local getPropertyAsset = HumanoidDescriptionAssets.getPropertyAsset

local function getEquippedEmoteIds(humanoidDescription)
	local emotes = humanoidDescription:GetEmotes()
	local equippedEmotes = humanoidDescription:GetEquippedEmotes()
	table.sort(equippedEmotes, function(a, b): boolean
		return a.Slot < b.Slot
	end)

	local equippedEmoteIds = {}

	for _, equippedEmote in equippedEmotes do
		local emote = emotes[equippedEmote.Name]

		if not emote then
			continue
		end

		for _, v in emote do
			table.insert(equippedEmoteIds, v)
		end
	end

	return equippedEmoteIds
end

local function getEquippedMakeupIds(humanoidDescription, set, assetIds)
	local makeupDescriptions = {}

	for _, makeupDescription in humanoidDescription:GetChildren() do
		if makeupDescription:IsA("MakeupDescription") and set[makeupDescription.MakeupType] then
			table.insert(makeupDescriptions, makeupDescription)
		end
	end

	table.sort(makeupDescriptions, function(a, b): boolean
		if a.Order == b.Order then
			return a.AssetId < b.AssetId
		end

		return a.Order < b.Order
	end)

	for _, v in makeupDescriptions do
		table.insert(assetIds, (tostring(v.AssetId)))
	end

	return assetIds
end

local function getEquippedAssetIdsOfTypes(p, items)
	local humanoidDescription = p.humanoidDescription

	local set = {}
	local set2 = {}
	local equippedAssetIdsOfTypes = {}

	for _, item in items do
		local v = assetTypeToAccessoryType[item]

		if v then
			set[v] = true
		end

		local v2 = assetTypeToMakeupType[item]

		if v2 then
			set2[v2] = true
		end
	end

	if next(set) ~= nil then
		for _, v in humanoidDescription:GetAccessories(true) do
			if set[v.AccessoryType] then
				table.insert(equippedAssetIdsOfTypes, (tostring(v.AssetId)))
			end
		end
	end

	if next(set2) ~= nil then
		equippedAssetIdsOfTypes = getEquippedMakeupIds(humanoidDescription, set2, equippedAssetIdsOfTypes)
	end

	for _, item in items do
		if item == Enum.AvatarAssetType.Gear then
			if p.gearId then
				table.insert(equippedAssetIdsOfTypes, (tostring(p.gearId)))
			end
		elseif item == Enum.AvatarAssetType.EmoteAnimation then
			for _, v in getEquippedEmoteIds(humanoidDescription) do
				table.insert(equippedAssetIdsOfTypes, (tostring(v)))
			end
		else
			local propertyAsset = getPropertyAsset(humanoidDescription, item)

			if
				propertyAsset
				and propertyAsset ~= 0
				and not table.find(equippedAssetIdsOfTypes, (tostring(propertyAsset)))
			then
				table.insert(equippedAssetIdsOfTypes, (tostring(propertyAsset)))
			end
		end
	end

	return equippedAssetIdsOfTypes
end

return getEquippedAssetIdsOfTypes
