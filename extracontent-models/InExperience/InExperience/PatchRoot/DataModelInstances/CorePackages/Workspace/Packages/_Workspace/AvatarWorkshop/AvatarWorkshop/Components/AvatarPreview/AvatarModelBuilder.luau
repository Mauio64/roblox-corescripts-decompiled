local AvatarEditorService = game:GetService("AvatarEditorService")
local Players = game:GetService("Players")
local AvatarModelBuilder = {}

function AvatarModelBuilder.applyDefaultClothing(p)
	local success, result = pcall(function()
		return AvatarEditorService:CheckApplyDefaultClothingAsync(p)
	end)

	if success then
		return result or p
	end

	warn("AvatarPreview could not check for default clothing:", result)
	return p
end

function AvatarModelBuilder.createModel(p, p2)
	return Players:CreateHumanoidModelFromDescriptionAsync(p, p2)
end

function AvatarModelBuilder.applyDescription(object, p)
	object:ApplyDescriptionAsync(p)
end

return AvatarModelBuilder
