local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

require(parent.DataHydration.AvatarInventory)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local wearOutfitAssets = require(AvatarWorkshop.Utils.wearOutfitAssets)

local function toColor(p: string?, color: Color3) -- 6 equivalent calls inferred from this helper
	if p then
		return (Color3.fromHex(p))
	end

	return color
end

local function createAvatarStateFromOutfitDetail(data)
	local humanoidDescription = Instance.new("HumanoidDescription")

	local bodyColor3s = data.bodyColor3s
	humanoidDescription.HeadColor = toColor(bodyColor3s.headColor3, humanoidDescription.HeadColor) -- inferred equivalent call
	humanoidDescription.TorsoColor = toColor(bodyColor3s.torsoColor3, humanoidDescription.TorsoColor) -- inferred equivalent call
	humanoidDescription.LeftArmColor = toColor(bodyColor3s.leftArmColor3, humanoidDescription.LeftArmColor) -- inferred equivalent call
	humanoidDescription.RightArmColor = toColor(bodyColor3s.rightArmColor3, humanoidDescription.RightArmColor) -- inferred equivalent call
	humanoidDescription.LeftLegColor = toColor(bodyColor3s.leftLegColor3, humanoidDescription.LeftLegColor) -- inferred equivalent call
	humanoidDescription.RightLegColor = toColor(bodyColor3s.rightLegColor3, humanoidDescription.RightLegColor) -- inferred equivalent call

	local scales = data.scales
	humanoidDescription.HeightScale = scales.height or humanoidDescription.HeightScale
	humanoidDescription.WidthScale = scales.width or humanoidDescription.WidthScale
	humanoidDescription.HeadScale = scales.head or humanoidDescription.HeadScale
	humanoidDescription.DepthScale = scales.depth or humanoidDescription.DepthScale
	humanoidDescription.ProportionScale = scales.proportion or humanoidDescription.ProportionScale
	humanoidDescription.BodyTypeScale = scales.bodyType or humanoidDescription.BodyTypeScale

	local gearId = wearOutfitAssets(humanoidDescription, data)
	local rigType

	if data.playerAvatarType == "R6" then
		rigType = Enum.HumanoidRigType.R6
	else
		rigType = Enum.HumanoidRigType.R15
	end

	return { humanoidDescription = humanoidDescription, rigType = rigType, gearId = gearId }
end

return createAvatarStateFromOutfitDetail
