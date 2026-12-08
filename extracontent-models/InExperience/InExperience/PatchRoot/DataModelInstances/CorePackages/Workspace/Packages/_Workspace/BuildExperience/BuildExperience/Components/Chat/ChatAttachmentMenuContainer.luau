local parent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(parent.React)

local ChatAttachmentMenuView = require(script.Parent.ChatAttachmentMenuView)
local useChatAttachmentMenuViewModel = require(script.Parent.useChatAttachmentMenuViewModel)

local function ChatAttachmentMenuContainer(p)
	local v = useChatAttachmentMenuViewModel(p)
	return React.createElement(ChatAttachmentMenuView, v)
end

return ChatAttachmentMenuContainer
