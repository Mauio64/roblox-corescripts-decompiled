local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local v = game:DefineFastFlag("BuildChatAttachmentsInComposer", false)
	and require(BuildExperience.Flags.FFlagBuildExperienceUseCommonTextArea)

if v then
	local SharedFlags = require(parent.SharedFlags)
	return SharedFlags.FFlagComposerHeader
end

return v
