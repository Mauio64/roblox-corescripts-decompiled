local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)

local v = {
	[Enum.GameAvatarType.R6] = Enum.HumanoidRigType.R6,
	[Enum.GameAvatarType.R15] = Enum.HumanoidRigType.R15
}

local v2 = {}

for k, v3 in AvatarAssetTypeMappings.assetTypeToAccessoryType do
	v2[v3] = k
end

local v3 = {
	Enum.AvatarAssetType.Hat,
	Enum.AvatarAssetType.HairAccessory,
	Enum.AvatarAssetType.FaceAccessory,
	Enum.AvatarAssetType.NeckAccessory,
	Enum.AvatarAssetType.ShoulderAccessory,
	Enum.AvatarAssetType.FrontAccessory,
	Enum.AvatarAssetType.BackAccessory,
	Enum.AvatarAssetType.WaistAccessory
}

local v4 = {
	Enum.AvatarAssetType.TShirtAccessory,
	Enum.AvatarAssetType.ShirtAccessory,
	Enum.AvatarAssetType.PantsAccessory,
	Enum.AvatarAssetType.DressSkirtAccessory,
	Enum.AvatarAssetType.JacketAccessory,
	Enum.AvatarAssetType.SweaterAccessory,
	Enum.AvatarAssetType.LeftShoeAccessory,
	Enum.AvatarAssetType.RightShoeAccessory,
	Enum.AvatarAssetType.ShortsAccessory
}

local v5 = {
	[Enum.AvatarAssetType.TShirtAccessory] = "Tops",
	[Enum.AvatarAssetType.ShirtAccessory] = "Tops",
	[Enum.AvatarAssetType.PantsAccessory] = "Bottoms",
	[Enum.AvatarAssetType.ShortsAccessory] = "Bottoms",
	[Enum.AvatarAssetType.DressSkirtAccessory] = "Bottoms",
	[Enum.AvatarAssetType.JacketAccessory] = "Outerwear",
	[Enum.AvatarAssetType.SweaterAccessory] = "Outerwear",
	[Enum.AvatarAssetType.LeftShoeAccessory] = "LeftShoes",
	[Enum.AvatarAssetType.RightShoeAccessory] = "RightShoes"
}

local v6 = {
	Tops = 7,
	Bottoms = 6,
	Outerwear = 8,
	LeftShoes = 5,
	RightShoes = 5
}

local v7 = {
	[Enum.AvatarAssetType.Head] = function(p, head)
		p.Head = head
	end,
	[Enum.AvatarAssetType.Torso] = function(p, torso)
		p.Torso = torso
	end,
	[Enum.AvatarAssetType.LeftArm] = function(p, leftArm)
		p.LeftArm = leftArm
	end,
	[Enum.AvatarAssetType.RightArm] = function(p, rightArm)
		p.RightArm = rightArm
	end,
	[Enum.AvatarAssetType.LeftLeg] = function(p, leftLeg)
		p.LeftLeg = leftLeg
	end,
	[Enum.AvatarAssetType.RightLeg] = function(p, rightLeg)
		p.RightLeg = rightLeg
	end,
	[Enum.AvatarAssetType.Shirt] = function(p, shirt)
		p.Shirt = shirt
	end,
	[Enum.AvatarAssetType.Pants] = function(p, pants)
		p.Pants = pants
	end,
	[Enum.AvatarAssetType.TShirt] = function(p, graphicTShirt)
		p.GraphicTShirt = graphicTShirt
	end
}

local function applyDescriptionPropertyOverrides(humanoidDescription, assetOverrides) -- 1 equivalent call inferred from this helper
	for k, item in assetOverrides do
		local v8 = v7[k]

		if v8 then
			v8(humanoidDescription, item)
		end
	end
end

local function clearAnimationPacks(humanoidDescription) -- 1 equivalent call inferred from this helper
	humanoidDescription.RunAnimation = 0
	humanoidDescription.WalkAnimation = 0
	humanoidDescription.FallAnimation = 0
	humanoidDescription.JumpAnimation = 0
	humanoidDescription.IdleAnimation = 0
	humanoidDescription.SwimAnimation = 0
	humanoidDescription.ClimbAnimation = 0
end

local function applyAccessoryOverrides(humanoidDescription, assetOverrides, flag: boolean)
	local v8 = {}
	local flag2 = false

	for _, v9 in humanoidDescription:GetAccessories(true) do
		local v10 = v2[v9.AccessoryType]
		local v11

		if v10 == nil or assetOverrides[v10] == nil then
			v11 = false
		else
			v11 = flag or v5[v10] == nil
		end

		if v9.AssetId == 0 or v11 then
			flag2 = true
		else
			table.insert(v8, v9)
		end
	end

	for _, v9 in v3 do
		local assetId = assetOverrides[v9]

		if not (assetId and assetId > 0) then
			continue
		end

		table.insert(v8, {
			AssetId = assetId,
			AccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType[v9],
			IsLayered = false
		})
		flag2 = true
	end

	local set = {}

	for _, v9 in not flag and {} or v4 do
		local assetId = assetOverrides[v9]
		local v10 = v5[v9]

		if not assetId or not (assetId > 0) or set[v10] then
			continue
		end

		set[v10] = true
		table.insert(v8, {
			AssetId = assetId,
			AccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType[v9],
			IsLayered = true,
			Order = v6[v10],
			Puffiness = 1
		})
		flag2 = true
	end

	if flag2 then
		humanoidDescription:SetAccessories(v8, true)
	end
end

local function clampScales(humanoidDescription, scaleLimits)
	local function clamp(value: number, range: NumberRange) -- 5 equivalent calls inferred from this helper
		return (math.clamp(value, range.Min, range.Max))
	end

	humanoidDescription.HeightScale = clamp(humanoidDescription.HeightScale, scaleLimits.height) -- inferred equivalent call
	humanoidDescription.WidthScale = clamp(humanoidDescription.WidthScale, scaleLimits.width) -- inferred equivalent call
	humanoidDescription.HeadScale = clamp(humanoidDescription.HeadScale, scaleLimits.head) -- inferred equivalent call
	humanoidDescription.BodyTypeScale = clamp(humanoidDescription.BodyTypeScale, scaleLimits.bodyType) -- inferred equivalent call
	humanoidDescription.ProportionScale = clamp(humanoidDescription.ProportionScale, scaleLimits.proportion) -- inferred equivalent call
end

local function createAvatarSettingsFilter(data)
	local v8

	if data.avatarType then
		v8 = v[data.avatarType]
	else
		v8 = nil
	end

	local animationPacksMode = data.animationPacksMode
	local v9

	if animationPacksMode == nil then
		v9 = false
	else
		v9 = animationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR15
			or animationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6
	end

	return function(data2)
		local rigType = v8 or data2.rigType
		local humanoidDescription = data2.humanoidDescription

		local v10 = rigType == Enum.HumanoidRigType.R15

		applyDescriptionPropertyOverrides(humanoidDescription, data.assetOverrides) -- inferred equivalent call
		applyAccessoryOverrides(humanoidDescription, data.assetOverrides, v10)

		if data.scaleLimits then
			clampScales(humanoidDescription, data.scaleLimits)
		end

		if v10 and v9 then
			clearAnimationPacks(humanoidDescription) -- inferred equivalent call
		end

		return {
			humanoidDescription = humanoidDescription,
			rigType = rigType,
			gearId = data2.gearId
		}
	end
end

return createAvatarSettingsFilter
