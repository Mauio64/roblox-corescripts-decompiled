local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

require(parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local engineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")

local function toVector3(data) -- 3 equivalent calls inferred from this helper
	if data then
		return (Vector3.new(data.X, data.Y, data.Z))
	end

	return nil
end

local function applyHeadMeta(object, meta) -- 1 equivalent call inferred from this helper
	if engineFeature then
		local v

		if meta then
			v = meta.staticFacialAnimation
		end

		object.StaticFacialAnimation = v == true
	end

	local headShape

	if meta then
		headShape = meta.headShape
	end

	local headPartDescription = HumanoidDescriptionAssets.getHeadPartDescription(object)

	if headPartDescription then
		headPartDescription.HeadShape = (headShape == nil or headShape == "Default") and "" or headShape
	end
end

local function wearOutfitAssets(object, p)
	local accessories = HumanoidDescriptionAssets.getAccessories(object)
	local id = nil

	for _, asset in p.assets do
		local v = assetTypeFromId[asset.assetType.id]

		if v == nil then
			continue
		end

		if v == Enum.AvatarAssetType.Gear then
			id = asset.id
		else
			local meta = asset.meta
			local order

			if meta then
				order = meta.order
			end

			local accessoryInfo = HumanoidDescriptionAssets.createAccessoryInfo(asset.id, v, order)

			if accessoryInfo then
				if meta then
					accessoryInfo.Position = toVector3(meta.position) -- inferred equivalent call
					accessoryInfo.Rotation = toVector3(meta.rotation) -- inferred equivalent call
					accessoryInfo.Scale = toVector3(meta.scale) -- inferred equivalent call
				end

				table.insert(accessories, accessoryInfo)
			elseif HumanoidDescriptionAssets.setPropertyAsset(object, v, asset.id) then
				if v == Enum.AvatarAssetType.Head or v == Enum.AvatarAssetType.DynamicHead then
					applyHeadMeta(object, meta) -- inferred equivalent call
				end
			else
				HumanoidDescriptionAssets.addChildAsset(object, v, asset.id, order)
			end
		end
	end

	object:SetAccessories(accessories, true)
	return id
end

return wearOutfitAssets
