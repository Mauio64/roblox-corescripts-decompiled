local BuildExperience = script:FindFirstAncestor("BuildExperience")

local v = game:DefineFastFlag("BuildChatAttachTextFiles", false)

if v then
	local FFlagBuildChatAttachmentMenu = require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
	return FFlagBuildChatAttachmentMenu and require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
end

return v
