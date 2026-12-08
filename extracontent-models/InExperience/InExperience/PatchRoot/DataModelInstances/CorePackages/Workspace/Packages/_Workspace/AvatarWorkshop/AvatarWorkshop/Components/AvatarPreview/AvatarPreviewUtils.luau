local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

require(AvatarWorkshop.Stores.AvatarStateTypes)

local function getLayeredClothingKey(instance)
	local v = {}

	for _, v2 in instance:GetAccessories(false) do
		table.insert(v, `{v2.AssetId}:{v2.Order or 0}:{v2.Puffiness or 1}`)
	end

	for _, makeupDescription in instance:GetChildren() do
		if makeupDescription:IsA("MakeupDescription") then
			table.insert(
				v,
				`makeup:{makeupDescription.MakeupType.Name}:{makeupDescription.AssetId}:{makeupDescription.Order}`
			)
		end
	end

	table.sort(v)
	return table.concat(v, ",")
end

local function getBodyKey(data) -- 2 equivalent calls inferred from this helper
	return `{data.Head},{data.Torso},{data.LeftArm},{data.RightArm},{data.LeftLeg},{data.RightLeg},` .. `{data.BodyTypeScale},{data.DepthScale},{data.HeadScale},{data.HeightScale},{data.ProportionScale},{data.WidthScale}`
end

local AvatarPreviewUtils = {}

function AvatarPreviewUtils.needsClusterComposition(p, data): boolean
	if p.rigType ~= Enum.HumanoidRigType.R15 then
		return false
	end

	local humanoidDescription = p.humanoidDescription
	local layeredClothingKey = getLayeredClothingKey(humanoidDescription)

	if layeredClothingKey == "" then
		return false
	end

	return data == nil
		or getLayeredClothingKey(data) ~= layeredClothingKey
		or getBodyKey(data) ~= getBodyKey(humanoidDescription) -- inferred equivalent call
end

function AvatarPreviewUtils.disableChromeWindowDrag(instance)
	local screenGui = instance:FindFirstAncestorOfClass("ScreenGui")
	local inputWrapper = screenGui and screenGui:FindFirstChild("InputWrapper", true)

	if inputWrapper and inputWrapper:IsA("Frame") and inputWrapper.Interactable then
		inputWrapper.Interactable = false
		return inputWrapper
	end

	return nil
end

function AvatarPreviewUtils.playIdleAnimation(instance)
	local humanoid = instance:FindFirstChildOfClass("Humanoid")
	local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")

	if not animator then
		return nil
	end

	for _, v in animator:GetPlayingAnimationTracks() do
		v:Stop(0)

		if v.Name == "AvatarPreviewIdle" then
			v:Destroy()
		end
	end

	local animate = instance:FindFirstChild("Animate")
	local idle = animate and animate:FindFirstChild("idle")
	local animation = idle and idle:FindFirstChildOfClass("Animation")

	if not animation then
		return nil
	end

	local avatarPreviewIdle = animator:LoadAnimation(animation)
	avatarPreviewIdle.Name = "AvatarPreviewIdle"
	avatarPreviewIdle.Looped = true
	avatarPreviewIdle:Play()
	return avatarPreviewIdle
end

return AvatarPreviewUtils
