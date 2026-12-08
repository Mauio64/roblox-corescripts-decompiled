local module = require("@luauforge/bundled/ehk")
require("@luauforge/bundled/egP")
local isMakeupAssetType = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Utils.isMakeupAssetType

local assetTypeIdStrings = module.AssetTypeIdStrings
local itemType = module.ItemType
local bundleTypeIdStrings = module.BundleTypeIdStrings

local set = {
	[assetTypeIdStrings.EmoteAnimation] = true,
	[assetTypeIdStrings.IdleAnimation] = true,
	[assetTypeIdStrings.WalkAnimation] = true,
	[assetTypeIdStrings.RunAnimation] = true,
	[assetTypeIdStrings.JumpAnimation] = true,
	[assetTypeIdStrings.FallAnimation] = true,
	[assetTypeIdStrings.ClimbAnimation] = true,
	[assetTypeIdStrings.SwimAnimation] = true
}

local set2 = {
	[assetTypeIdStrings.Head] = true,
	[assetTypeIdStrings.Face] = true,
	[assetTypeIdStrings.Torso] = true,
	[assetTypeIdStrings.RightArm] = true,
	[assetTypeIdStrings.LeftArm] = true,
	[assetTypeIdStrings.LeftLeg] = true,
	[assetTypeIdStrings.RightLeg] = true,
	[assetTypeIdStrings.DynamicHead] = true
}

local set3 = {
	[assetTypeIdStrings.EyebrowAccessory] = true,
	[assetTypeIdStrings.EyelashAccessory] = true
}

local set4 = {
	[assetTypeIdStrings.TShirt] = true,
	[assetTypeIdStrings.Shirt] = true,
	[assetTypeIdStrings.Pants] = true
}

local function getBundleItems(p2, p3)
	local ids = {}
	local items = p2.items

	if items then
		for k, item in items do
			if item.type == p3 and item.id then
				table.insert(ids, item.id)
			end
		end
	end

	return ids
end

local function getAssetPreview(p2, assetType)
	if set[assetType] then
		return {
			kind = "Emote",
			assetIds = { p2 }
		}
	end

	if set3[assetType] or isMakeupAssetType(assetType) then
		return nil
	end

	if set2[assetType] then
		return { kind = "BodyPart", assetId = p2, assetTypeId = assetType }
	end

	if set4[assetType] then
		return { kind = "Wearable", assetId = p2, assetTypeId = assetType }
	end

	if module.AssetTypeIdToAccessoryTypeEnum[assetType] then
		return { kind = "Accessory", assetId = p2, assetTypeId = assetType }
	end

	return nil
end

local function getBundlePreview(p2, p3)
	local bundleType = p3.bundleType

	if bundleType == bundleTypeIdStrings.Animations or bundleType == bundleTypeIdStrings.Shoes then
		local bundleItems = getBundleItems(p3, itemType.Asset)

		if bundleType == bundleTypeIdStrings.Shoes then
			if not (#bundleItems > 0) then
				bundleItems = nil
			end

			return { kind = "Accessories", bundleId = p2, assetIds = bundleItems }
		elseif #bundleItems > 0 then
			return { kind = "AnimationPack", assetIds = bundleItems }
		else
			return nil
		end
	else
		local v5 = not (bundleTypeIdStrings.Avatars == nil) and bundleType == bundleTypeIdStrings.Avatars

		if
			bundleType == bundleTypeIdStrings.BodyParts
			or bundleType == bundleTypeIdStrings.DynamicHead
			or v5
		then
			return {
				kind = "Bundle",
				bundleId = p2,
				outfitId = getBundleItems(p3, itemType.Outfit)[1],
				headOnly = bundleType == bundleTypeIdStrings.DynamicHead
			}
		end

		return nil
	end
end

local function getAutoplayPreview(p2, p3, p4, p5)
	if p2 == nil then
		return nil
	end

	if p3 == itemType.Look then
		if p5 == nil or p5.failedToHydrate or p5.lookType == nil or p5.lookType == "Makeup" then
			return nil
		end

		return { kind = "Look", lookData = p5 }
	end

	if p4 == nil then
		return nil
	end

	if p3 == itemType.Asset then
		if p4.assetType then
			return getAssetPreview(p2, p4.assetType)
		end

		return nil
	elseif p3 == itemType.Bundle then
		return getBundlePreview(p2, p4)
	else
		return nil
	end
end

return getAutoplayPreview
