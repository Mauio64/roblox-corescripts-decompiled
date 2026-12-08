local AvatarEditorService = game:GetService("AvatarEditorService")

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

require(AvatarWorkshop.Stores.AvatarStateTypes)

local frozen = table.freeze({
	BodyColors = true,
	AvatarType = true,
	Scales = true,
	Assets = true,
	Emotes = true
})

local function saveAvatar(data)
	local success, result, v = pcall(function()
		local function startSave() -- 1 equivalent call inferred from this helper
			return AvatarEditorService:NoPromptSaveAvatar(data.humanoidDescription, data.rigType, frozen, data.gearId)
		end

		while not startSave() do -- inferred equivalent call
			AvatarEditorService.PromptSaveAvatarCompleted:Wait()
		end

		return AvatarEditorService.PromptSaveAvatarCompleted:Wait()
	end)

	if not success then
		warn("AvatarWorkshop: couldn't save the avatar:", result)
		return false, nil
	end

	if result == Enum.AvatarPromptResult.Success then
		return true, v
	end

	warn("AvatarWorkshop: the avatar wasn't saved:", result)
	return false, v
end

return saveAvatar
