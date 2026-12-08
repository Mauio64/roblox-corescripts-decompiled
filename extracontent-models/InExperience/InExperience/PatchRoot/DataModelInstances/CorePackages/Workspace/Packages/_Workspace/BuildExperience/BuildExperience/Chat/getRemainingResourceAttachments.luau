local BuildExperience = script:FindFirstAncestor("BuildExperience")

local FIntBuildChatMaxResourceAttachments = require(BuildExperience.Flags.FIntBuildChatMaxResourceAttachments)
require(script.Parent.chatTypes)

local function getRemainingResourceAttachments(list, p: number)
	return (math.max(0, FIntBuildChatMaxResourceAttachments - #list - p))
end

return getRemainingResourceAttachments
