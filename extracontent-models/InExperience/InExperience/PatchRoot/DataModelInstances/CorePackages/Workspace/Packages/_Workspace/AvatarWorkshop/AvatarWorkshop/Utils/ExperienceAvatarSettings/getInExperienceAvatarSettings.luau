local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

local AvatarSettingsEngineFeatures = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.AvatarSettingsEngineFeatures)
require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)

local v = {
	AvatarBodyRules = true,
	AvatarAnimationRules = true,
	AvatarCollisionRules = true,
	AvatarAccessoryRules = true,
	AvatarClothingRules = true,
	AvatarAbilityRules = true
}

local function readBodyOverrides(result)
	return {
		[Enum.AvatarAssetType.Head] = result.HeadOverride,
		[Enum.AvatarAssetType.Torso] = result.TorsoOverride,
		[Enum.AvatarAssetType.LeftArm] = result.LeftArmOverride,
		[Enum.AvatarAssetType.RightArm] = result.RightArmOverride,
		[Enum.AvatarAssetType.LeftLeg] = result.LeftLegOverride,
		[Enum.AvatarAssetType.RightLeg] = result.RightLegOverride
	}
end

local function readAccessoryOverrides(result)
	return {
		[Enum.AvatarAssetType.Hat] = result.HeadAccessoryOverride,
		[Enum.AvatarAssetType.HairAccessory] = result.HairAccessoryOverride,
		[Enum.AvatarAssetType.FaceAccessory] = result.FaceAccessoryOverride,
		[Enum.AvatarAssetType.NeckAccessory] = result.NeckAccessoryOverride,
		[Enum.AvatarAssetType.ShoulderAccessory] = result.ShoulderAccessoryOverride,
		[Enum.AvatarAssetType.FrontAccessory] = result.FrontAccessoryOverride,
		[Enum.AvatarAssetType.BackAccessory] = result.BackAccessoryOverride,
		[Enum.AvatarAssetType.WaistAccessory] = result.WaistAccessoryOverride
	}
end

local function readClothingOverrides(result)
	return {
		[Enum.AvatarAssetType.TShirtAccessory] = result.TShirtAccessoryOverride,
		[Enum.AvatarAssetType.ShirtAccessory] = result.ShirtAccessoryOverride,
		[Enum.AvatarAssetType.JacketAccessory] = result.JacketAccessoryOverride,
		[Enum.AvatarAssetType.SweaterAccessory] = result.SweaterAccessoryOverride,
		[Enum.AvatarAssetType.PantsAccessory] = result.PantsAccessoryOverride,
		[Enum.AvatarAssetType.ShortsAccessory] = result.ShortsAccessoryOverride,
		[Enum.AvatarAssetType.DressSkirtAccessory] = result.DressSkirtAccessoryOverride
	}
end

local function readRenamedClothingOverrides(result)
	return {
		[Enum.AvatarAssetType.LeftShoeAccessory] = result.LeftShoeAccessoryOverride,
		[Enum.AvatarAssetType.RightShoeAccessory] = result.RightShoeAccessoryOverride,
		[Enum.AvatarAssetType.Shirt] = result.ClassicShirtOverride,
		[Enum.AvatarAssetType.TShirt] = result.ClassicTShirtOverride,
		[Enum.AvatarAssetType.Pants] = result.ClassicPantsOverride
	}
end

local v2 = {
	{
		className = "AvatarBodyRules",
		modeProperty = "AppearanceMode",
		slots = {
			{ assetType = Enum.AvatarAssetType.Head, property = "CustomHead" },
			{ assetType = Enum.AvatarAssetType.Torso, property = "CustomTorso" },
			{ assetType = Enum.AvatarAssetType.LeftArm, property = "CustomLeftArm" },
			{ assetType = Enum.AvatarAssetType.RightArm, property = "CustomRightArm" },
			{ assetType = Enum.AvatarAssetType.LeftLeg, property = "CustomLeftLeg" },
			{ assetType = Enum.AvatarAssetType.RightLeg, property = "CustomRightLeg" }
		}
	},
	{
		className = "AvatarAccessoryRules",
		modeProperty = "CustomAccessoryMode",
		slots = {
			{ assetType = Enum.AvatarAssetType.Hat, property = "CustomHeadAccessory" },
			{ assetType = Enum.AvatarAssetType.HairAccessory, property = "CustomHairAccessory" },
			{ assetType = Enum.AvatarAssetType.FaceAccessory, property = "CustomFaceAccessory" },
			{ assetType = Enum.AvatarAssetType.NeckAccessory, property = "CustomNeckAccessory" },
			{
				assetType = Enum.AvatarAssetType.ShoulderAccessory,
				property = "CustomShoulderAccessory"
			},
			{ assetType = Enum.AvatarAssetType.FrontAccessory, property = "CustomFrontAccessory" },
			{ assetType = Enum.AvatarAssetType.BackAccessory, property = "CustomBackAccessory" },
			{ assetType = Enum.AvatarAssetType.WaistAccessory, property = "CustomWaistAccessory" }
		}
	},
	{
		className = "AvatarClothingRules",
		modeProperty = "CustomClothingMode",
		slots = {
			{ assetType = Enum.AvatarAssetType.TShirtAccessory, property = "CustomTShirtAccessory" },
			{ assetType = Enum.AvatarAssetType.ShirtAccessory, property = "CustomShirtAccessory" },
			{ assetType = Enum.AvatarAssetType.PantsAccessory, property = "CustomPantsAccessory" },
			{ assetType = Enum.AvatarAssetType.ShortsAccessory, property = "CustomShortsAccessory" },
			{
				assetType = Enum.AvatarAssetType.DressSkirtAccessory,
				property = "CustomDressSkirtAccessory"
			},
			{ assetType = Enum.AvatarAssetType.JacketAccessory, property = "CustomJacketAccessory" },
			{
				assetType = Enum.AvatarAssetType.SweaterAccessory,
				property = "CustomSweaterAccessory"
			},
			{
				assetType = Enum.AvatarAssetType.LeftShoeAccessory,
				property = "CustomLeftShoesAccessory"
			},
			{
				assetType = Enum.AvatarAssetType.RightShoeAccessory,
				property = "CustomRightShoesAccessory"
			},
			{ assetType = Enum.AvatarAssetType.Shirt, property = "CustomClassicShirtsAccessory" },
			{ assetType = Enum.AvatarAssetType.TShirt, property = "CustomClassicTShirtsAccessory" },
			{ assetType = Enum.AvatarAssetType.Pants, property = "CustomClassicPantsAccessory" }
		}
	}
}

local function asAvatarRules(avatarRules) -- 2 equivalent calls inferred from this helper
	if avatarRules and avatarRules:IsA("AvatarRules") then
		return avatarRules
	end

	return nil
end

local function isWellFormed(instance): boolean
	local classNameSet = {}

	for _, child in instance:GetChildren() do
		local className = child.ClassName

		if v[className] and not (classNameSet[className] or #child:GetChildren() > 0) then
			classNameSet[className] = true
		else
			return false
		end
	end

	return true
end

local function tryRead(callback)
	local success, result = pcall(callback)
	return if success then result else nil
end

local function readScaleLimits(result) -- 1 equivalent call inferred from this helper
	if result.BuildMode == Enum.AvatarSettingsBuildMode.CustomBuild then
		return {
			height = result.CustomBuildHeight,
			width = result.CustomBuildWidth,
			head = result.CustomBuildHead,
			bodyType = result.CustomBuildBodyType,
			proportion = result.CustomBuildProportions
		}
	end

	return nil
end

local function getInExperienceAvatarSettings(p, p2)
	local function getAvatarSettings() -- 2 equivalent calls inferred from this helper
		return p or game:GetService("AvatarSettings")
	end

	local function getStarterPlayer() -- 2 equivalent calls inferred from this helper
		return p2 or game:GetService("StarterPlayer")
	end

	local success, result = pcall(function()
		return asAvatarRules(getAvatarSettings():FindFirstChild("DefaultAvatarRules")) -- inferred equivalent call
	end)

	if not success then
		result = nil
	end

	local success2, result2 = pcall(function()
		if not AvatarSettingsEngineFeatures.isPlaceAvatarRulesSupported() then
			return nil
		end

		local avatarRules = asAvatarRules(getStarterPlayer().PlaceAvatarRules) -- inferred equivalent call

		if avatarRules and isWellFormed(avatarRules) then
			return avatarRules
		end

		return nil
	end)

	if not success2 then
		result2 = nil
	end

	local function resolveSubRules(className: string)
		local success3, result3 = pcall(function()
			return result2 and result2:FindFirstChildWhichIsA(className)
		end)

		if not success3 then
			result3 = nil
		end

		if result3 then
			return result3
		end

		local success4, result4 = pcall(function()
			return result and result:FindFirstChildWhichIsA(className)
		end)

		if success4 then
			return result4
		end

		result3 = nil
		return result3
	end

	local success3, result3 = pcall(function()
		if AvatarSettingsEngineFeatures.isOverridesSchemaSupported() then
			return getAvatarSettings().RulesSchemaVersion -- inferred equivalent call
		end

		return nil
	end)

	if not success3 then
		result3 = nil
	end

	local v3

	if result3 == nil then
		v3 = false
	else
		v3 = result3 >= 3
	end

	local v4 = "AvatarBodyRules"
	local success4, result4 = pcall(function()
		return result2 and result2:FindFirstChildWhichIsA(v4)
	end)

	if not success4 then
		result4 = nil
	end

	if not result4 then
		local v5 = "AvatarBodyRules"
		local success5
		success5, result4 = pcall(function()
			return result and result:FindFirstChildWhichIsA(v5)
		end)

		if not success5 then
			result4 = nil
		end
	end

	local v5 = "AvatarAnimationRules"
	local success5, result5 = pcall(function()
		return result2 and result2:FindFirstChildWhichIsA(v5)
	end)

	if not success5 then
		result5 = nil
	end

	if not result5 then
		local v6 = "AvatarAnimationRules"
		local success6
		success6, result5 = pcall(function()
			return result and result:FindFirstChildWhichIsA(v6)
		end)

		if not success6 then
			result5 = nil
		end
	end

	local success6, result6 = pcall(function()
		if v3 then
			return if result4 then result4.AvatarType else nil
		else
			return if result then result.AvatarType else nil
		end
	end)

	if not success6 then
		result6 = nil
	end

	local assetOverrides = {}
	local function addOverrides(items) -- 5 equivalent calls inferred from this helper
		if not items then
			return
		end

		for k, item in items do
			if item >= 0 then
				assetOverrides[k] = item
			end
		end
	end

	if v3 then
		local v6 = "AvatarAccessoryRules"
		local success7, result7 = pcall(function()
			return result2 and result2:FindFirstChildWhichIsA(v6)
		end)

		if not success7 then
			result7 = nil
		end

		if not result7 then
			local v7 = "AvatarAccessoryRules"
			local success8
			success8, result7 = pcall(function()
				return result and result:FindFirstChildWhichIsA(v7)
			end)

			if not success8 then
				result7 = nil
			end
		end

		local v7 = "AvatarClothingRules"
		local success8, result8 = pcall(function()
			return result2 and result2:FindFirstChildWhichIsA(v7)
		end)

		if not success8 then
			result8 = nil
		end

		if not result8 then
			local v8 = "AvatarClothingRules"
			local success9
			success9, result8 = pcall(function()
				return result and result:FindFirstChildWhichIsA(v8)
			end)

			if not success9 then
				result8 = nil
			end
		end

		local success9, result9 = pcall(function()
			if result4 then
				return readBodyOverrides(result4)
			end

			return nil
		end)

		if not success9 then
			result9 = nil
		end

		addOverrides(result9) -- inferred equivalent call
		local success10, result10 = pcall(function()
			if result7 then
				return readAccessoryOverrides(result7)
			end

			return nil
		end)

		if not success10 then
			result10 = nil
		end

		addOverrides(result10) -- inferred equivalent call
		local success11, result11 = pcall(function()
			if result8 then
				return readClothingOverrides(result8)
			end

			return nil
		end)

		if not success11 then
			result11 = nil
		end

		addOverrides(result11) -- inferred equivalent call
		local success12, result12 = pcall(function()
			if result8 and AvatarSettingsEngineFeatures.isClothingOverrideRenamesSupported() then
				return readRenamedClothingOverrides(result8)
			end

			return nil
		end)

		if not success12 then
			result12 = nil
		end

		addOverrides(result12) -- inferred equivalent call
	else
		for _, v6 in v2 do
			local className = v6.className
			local success7, result7 = pcall(function()
				return result2 and result2:FindFirstChildWhichIsA(className)
			end)

			if not success7 then
				result7 = nil
			end

			if not result7 then
				local success8
				success8, result7 = pcall(function()
					return result and result:FindFirstChildWhichIsA(className)
				end)

				if not success8 then
					result7 = nil
				end
			end

			local success8, result8 = pcall(function()
				if result7 then
					return result7[v6.modeProperty]
				end

				return nil
			end)

			if not success8 then
				result8 = nil
			end

			if not (result7 and result8 and result8.Name ~= "PlayerChoice") then
				continue
			end

			for _, slot in v6.slots do
				local v7 = result7
				local v8 = slot
				local success9, result9 = pcall(function()
					if v7[v8.property .. "Enabled"] == true then
						return v7[v8.property .. "Id"]
					end

					return nil
				end)

				if not success9 then
					result9 = nil
				end

				if result9 then
					addOverrides({ [slot.assetType] = result9 }) -- inferred equivalent call
				end
			end
		end
	end

	if not result6 then
		local success7
		success7, result6 = pcall(function()
			return getStarterPlayer().GameSettingsAvatar -- inferred equivalent call
		end)

		if not success7 then
			result6 = nil
		end
	end

	local v6 = {
		avatarType = result6,
		assetOverrides = assetOverrides,
		scaleLimits = 0,
		animationPacksMode = 0
	}
	local success7, result7 = pcall(function()
		if not result4 then
			return nil
		end

		return readScaleLimits(result4) -- inferred equivalent call
	end)

	if not success7 then
		result7 = nil
	end

	v6.scaleLimits = result7
	local success8, result8 = pcall(function()
		return if result5 then result5.AnimationPacksMode else nil
	end)

	if not success8 then
		result8 = nil
	end

	v6.animationPacksMode = result8
	return v6
end

return getInExperienceAvatarSettings
