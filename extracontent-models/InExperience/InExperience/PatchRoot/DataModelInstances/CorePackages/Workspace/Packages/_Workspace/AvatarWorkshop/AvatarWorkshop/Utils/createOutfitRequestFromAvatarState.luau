local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)

local function toHex(color: Color3) -- 6 equivalent calls inferred from this helper
	return "#" .. string.upper(color:ToHex())
end

local function roundToEndpointIncrement(p: number) -- 6 equivalent calls inferred from this helper
	return math.round(p * 100) / 100
end

local function toVector(vector3: Vector3?, vector3_2: Vector3) -- 3 equivalent calls inferred from this helper
	if vector3 == nil or vector3 == vector3_2 then
		return nil
	end

	return { X = vector3.X, Y = vector3.Y, Z = vector3.Z }
end

local function addAsset(list, id: number, meta) -- 6 equivalent calls inferred from this helper
	if id ~= 0 then
		table.insert(list, { id = id, meta = meta })
	end
end

local function getDynamicHeadMeta(humanoidDescription)
	local headShape = nil

	for _, bodyPartDescription in humanoidDescription:GetChildren() do
		if not (bodyPartDescription:IsA("BodyPartDescription") and bodyPartDescription.BodyPart == Enum.BodyPart.Head and bodyPartDescription.HeadShape ~= "" and bodyPartDescription.HeadShape ~= "Default") then
			continue
		end

		headShape = bodyPartDescription.HeadShape
	end

	local success, result = pcall(function()
		return humanoidDescription.StaticFacialAnimation
	end)

	local staticFacialAnimation = success and result == true and true or nil

	if headShape == nil and staticFacialAnimation == nil then
		return nil
	end

	return { version = 1, headShape = headShape, staticFacialAnimation = staticFacialAnimation }
end

local function getAccessoryMeta(data)
	local order

	if data.IsLayered then
		order = data.Order
	end

	local puffiness

	if data.IsLayered then
		puffiness = data.Puffiness
	end

	local v = {
		version = 1,
		order = order,
		puffiness = puffiness,
		position = toVector(data.Position, Vector3.new(0, 0, 0)), -- inferred equivalent call
		rotation = toVector(data.Rotation, Vector3.new(0, 0, 0)), -- inferred equivalent call
		scale = toVector(data.Scale, Vector3.new(1, 1, 1)) -- inferred equivalent call
	}

	if v.order == nil and v.puffiness == nil and v.position == nil and v.rotation == nil and v.scale == nil then
		return nil
	end

	return v
end

local function getAssets(p)
	local humanoidDescription = p.humanoidDescription
	local assets = {}

	addAsset(assets, humanoidDescription.Head, getDynamicHeadMeta(humanoidDescription)) -- inferred equivalent call

	for _, v in {
		humanoidDescription.Torso,
		humanoidDescription.LeftArm,
		humanoidDescription.RightArm,
		humanoidDescription.LeftLeg,
		humanoidDescription.RightLeg,
		humanoidDescription.Face,
		humanoidDescription.Shirt,
		humanoidDescription.Pants,
		humanoidDescription.GraphicTShirt,
		humanoidDescription.IdleAnimation,
		humanoidDescription.WalkAnimation,
		humanoidDescription.RunAnimation,
		humanoidDescription.JumpAnimation,
		humanoidDescription.FallAnimation,
		humanoidDescription.ClimbAnimation,
		humanoidDescription.SwimAnimation,
		humanoidDescription.MoodAnimation
	} do
		addAsset(assets, v) -- inferred equivalent call
	end

	for _, v in humanoidDescription:GetAccessories(true) do
		addAsset(assets, v.AssetId, getAccessoryMeta(v)) -- inferred equivalent call
	end

	for _, child in humanoidDescription:GetChildren() do
		if child:IsA("MakeupDescription") then
			addAsset(assets, child.AssetId, { version = 1, order = child.Order }) -- inferred equivalent call
		elseif child:IsA("AvatarEffectDescription") then
			addAsset(assets, child.AssetId) -- inferred equivalent call
		end
	end

	addAsset(assets, p.gearId or 0) -- inferred equivalent call

	return assets
end

local function createOutfitRequestFromAvatarState(p, name: string)
	local humanoidDescription = p.humanoidDescription
	return {
		outfitDefinition = {
			updateOutfitModel = {
				name = name,
				bodyColors = {
					headColor = toHex(humanoidDescription.HeadColor), -- inferred equivalent call
					torsoColor = toHex(humanoidDescription.TorsoColor), -- inferred equivalent call
					rightArmColor = toHex(humanoidDescription.RightArmColor), -- inferred equivalent call
					leftArmColor = toHex(humanoidDescription.LeftArmColor), -- inferred equivalent call
					rightLegColor = toHex(humanoidDescription.RightLegColor), -- inferred equivalent call
					leftLegColor = toHex(humanoidDescription.LeftLegColor) -- inferred equivalent call
				},
				assets = getAssets(p),
				scale = {
					height = roundToEndpointIncrement(humanoidDescription.HeightScale), -- inferred equivalent call
					width = roundToEndpointIncrement(humanoidDescription.WidthScale), -- inferred equivalent call
					head = roundToEndpointIncrement(humanoidDescription.HeadScale), -- inferred equivalent call
					depth = roundToEndpointIncrement(humanoidDescription.DepthScale), -- inferred equivalent call
					proportion = roundToEndpointIncrement(humanoidDescription.ProportionScale), -- inferred equivalent call
					bodyType = roundToEndpointIncrement(humanoidDescription.BodyTypeScale) -- inferred equivalent call
				},
				playerAvatarType = p.rigType == Enum.HumanoidRigType.R6 and 1 or 3
			}
		}
	}
end

return createOutfitRequestFromAvatarState
