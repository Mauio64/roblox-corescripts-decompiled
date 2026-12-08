local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local ChatAttachmentMenuView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentMenuView")
local useChatAttachmentMenuViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useChatAttachmentMenuViewModel")

local function ChatAttachmentMenuContainer(p2)
	local v5 = useChatAttachmentMenuViewModel(p2)
	return React.createElement(ChatAttachmentMenuView, v5)
end

return ChatAttachmentMenuContainer
