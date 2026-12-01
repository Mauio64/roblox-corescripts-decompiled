local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
require(AvatarWorkshop.Utils.getOutfitKind)

local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType

local engineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")

local set = {
	[assetTypeToAccessoryType[Enum.AvatarAssetType.EyebrowAccessory]] = true,
	[assetTypeToAccessoryType[Enum.AvatarAssetType.EyelashAccessory]] = true
}

local function isSameNumber(p: number?, p2: number?): boolean -- 16 equivalent calls inferred from this helper
	if p == nil or p2 == nil then
		return p == p2
	end

	return math.abs(p - p2) < 0.001
end

local function isSameVector(vector3: Vector3?, vector3_2: Vector3?)
	if vector3 == nil or vector3_2 == nil then
		return vector3 == vector3_2
	end

	local v = isSameNumber(vector3.X, vector3_2.X) -- inferred equivalent call

	if not v then
		return v
	end

	v = isSameNumber(vector3.Y, vector3_2.Y) -- inferred equivalent call

	if not v then
		return v
	end

	local z = vector3.Z
	local z2 = vector3_2.Z

	if z == nil or z2 == nil then
		return z == z2
	end

	return math.abs(z - z2) < 0.001
end

local function isSameAdjustment(accessory, accessory2) -- 1 equivalent call inferred from this helper
	local position = accessory.Position
	local position2 = accessory2.Position
	local v

	if position == nil or position2 == nil then
		v = position == position2
	else
		v = isSameNumber(position.X, position2.X) -- inferred equivalent call

		if v then
			v = isSameNumber(position.Y, position2.Y) and isSameNumber(position.Z, position2.Z) -- inferred equivalent call
		end
	end

	if not v then
		return v
	end

	local rotation = accessory.Rotation
	local rotation2 = accessory2.Rotation

	if rotation == nil or rotation2 == nil then
		v = rotation == rotation2
	else
		v = isSameNumber(rotation.X, rotation2.X) -- inferred equivalent call

		if v then
			v = isSameNumber(rotation.Y, rotation2.Y) and isSameNumber(rotation.Z, rotation2.Z) -- inferred equivalent call
		end
	end

	if not v then
		return v
	end

	local scale = accessory.Scale
	local scale2 = accessory2.Scale

	if scale == nil or scale2 == nil then
		return scale == scale2
	end

	v = isSameNumber(scale.X, scale2.X) -- inferred equivalent call

	if not v then
		return v
	end

	v = isSameNumber(scale.Y, scale2.Y) -- inferred equivalent call

	if not v then
		return v
	end

	local z = scale.Z
	local z2 = scale2.Z

	if z == nil or z2 == nil then
		return z == z2
	end

	return math.abs(z - z2) < 0.001
end

local function getWornAssetIds(p) -- 2 equivalent calls inferred from this helper
	local wornAssetIds = {}

	for _, v in HumanoidDescriptionAssets.getEquippedAssetIds(p.humanoidDescription) do
		wornAssetIds[v] = true
	end

	if p.gearId then
		wornAssetIds[p.gearId] = true
	end

	return wornAssetIds
end

local function getAccessoriesById(humanoidDescription) -- 2 equivalent calls inferred from this helper
	local accessories = {}

	for _, v in HumanoidDescriptionAssets.getAccessories(humanoidDescription) do
		accessories[v.AssetId] = v
	end

	return accessories
end

local function getLayeredClothingOrders(accessoriesById)
	local orders = {}

	for k, item in accessoriesById do
		if item.IsLayered and item.Order then
			orders[k] = item.Order
		end
	end

	return orders
end

local function getMakeupOrders(instance)
	local ordersByAssetId = {}

	for _, makeupDescription in instance:GetChildren() do
		if makeupDescription:IsA("MakeupDescription") then
			ordersByAssetId[makeupDescription.AssetId] = makeupDescription.Order
		end
	end

	return ordersByAssetId
end

local function getMakeupIds(humanoidDescription, accessoriesById)
	local makeupIds = {}

	for k in getMakeupOrders(humanoidDescription) do
		table.insert(makeupIds, k)
	end

	for k, item in accessoriesById do
		if set[item.AccessoryType] then
			table.insert(makeupIds, k)
		end
	end

	return makeupIds
end

local function getHeadShape(humanoidDescription) -- 2 equivalent calls inferred from this helper
	local headPartDescription = HumanoidDescriptionAssets.getHeadPartDescription(humanoidDescription)

	if headPartDescription then
		return headPartDescription.HeadShape
	end

	return nil
end

local function keepsOrder(items, p): boolean
	for k, item in items do
		local v = p[k]

		if v == nil then
			continue
		end

		for k2, item2 in items do
			local v2 = p[k2]

			if v2 ~= nil and item < item2 and v2 < v then
				return false
			end
		end
	end

	return true
end

local function isWearingOutfit(p, p2, p3): boolean
	local humanoidDescription = p.humanoidDescription
	local humanoidDescription2 = p3.humanoidDescription
	local wornAssetIds = getWornAssetIds(p) -- inferred equivalent call
	local wornAssetIds2 = getWornAssetIds(p3) -- inferred equivalent call

	for k in wornAssetIds do
		if not wornAssetIds2[k] then
			return false
		end
	end

	if p2 == "DynamicHead" then
		return humanoidDescription.Head ~= 0
	end

	local accessoriesById = getAccessoriesById(humanoidDescription) -- inferred equivalent call
	local accessoriesById2 = getAccessoriesById(humanoidDescription2) -- inferred equivalent call

	for k, accessory in accessoriesById do
		local accessory2 = accessoriesById2[k]

		if accessory2 ~= nil and isSameAdjustment(accessory, accessory2) then -- inferred equivalent call
			continue
		end

		return false
	end

	if
		humanoidDescription.Head ~= 0
		and (getHeadShape(humanoidDescription) ~= getHeadShape(humanoidDescription2) or engineFeature and humanoidDescription.StaticFacialAnimation ~= humanoidDescription2.StaticFacialAnimation) -- inferred equivalent call
	then
		return false
	end

	if not (keepsOrder(getLayeredClothingOrders(accessoriesById), getLayeredClothingOrders(accessoriesById2)) and keepsOrder(
		getMakeupOrders(humanoidDescription),
		getMakeupOrders(humanoidDescription2)
	)) then
		return false
	end

	if p2 == "EditableAvatar" or p2 == "FullyQualifiedOutfit" then
		if p3.rigType ~= p.rigType then
			return false
		end

		if not (isSameNumber(humanoidDescription2.HeightScale, humanoidDescription.HeightScale) and isSameNumber( -- inferred equivalent call
			humanoidDescription2.WidthScale,
			humanoidDescription.WidthScale
		) and isSameNumber(humanoidDescription2.HeadScale, humanoidDescription.HeadScale) and isSameNumber( -- inferred equivalent call
			humanoidDescription2.DepthScale,
			humanoidDescription.DepthScale
		) and isSameNumber(humanoidDescription2.ProportionScale, humanoidDescription.ProportionScale) and isSameNumber( -- inferred equivalent call
			humanoidDescription2.BodyTypeScale,
			humanoidDescription.BodyTypeScale
		)) then
			return false
		end

		if
			p2 == "EditableAvatar"
			and (humanoidDescription2.HeadColor:ToHex() ~= humanoidDescription.HeadColor:ToHex() or humanoidDescription2.TorsoColor:ToHex() ~= humanoidDescription.TorsoColor:ToHex() or humanoidDescription2.LeftArmColor:ToHex() ~= humanoidDescription.LeftArmColor:ToHex() or humanoidDescription2.RightArmColor:ToHex() ~= humanoidDescription.RightArmColor:ToHex() or humanoidDescription2.LeftLegColor:ToHex() ~= humanoidDescription.LeftLegColor:ToHex() or humanoidDescription2.RightLegColor:ToHex() ~= humanoidDescription.RightLegColor:ToHex())
		then
			return false
		end

		local v

		if not HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) then
			v = HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription2)
		end

		for k in wornAssetIds2 do
			if not wornAssetIds[k] and (not v or k ~= v.AssetId) then
				return false
			end
		end

		return true
	end

	if p2 == "Makeup" then
		for _, v in getMakeupIds(humanoidDescription2, accessoriesById2) do
			if not wornAssetIds[v] then
				return false
			end
		end
	end

	return true
end

return isWearingOutfit
