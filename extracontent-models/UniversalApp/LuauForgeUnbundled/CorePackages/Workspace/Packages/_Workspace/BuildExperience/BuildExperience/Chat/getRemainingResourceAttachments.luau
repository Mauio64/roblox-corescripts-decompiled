local FIntBuildChatMaxResourceAttachments = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildChatMaxResourceAttachments")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

local function getRemainingResourceAttachments(list, p2)
	return (math.max(0, FIntBuildChatMaxResourceAttachments - #list - p2))
end

return getRemainingResourceAttachments
