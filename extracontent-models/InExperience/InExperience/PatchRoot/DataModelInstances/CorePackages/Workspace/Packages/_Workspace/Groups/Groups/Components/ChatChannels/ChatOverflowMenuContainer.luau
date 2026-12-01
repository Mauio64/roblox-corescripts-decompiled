local parent = script:FindFirstAncestor("Groups").Parent

local React = require(parent.React)
local ChatOverflowMenuView = require(script.Parent.ChatOverflowMenuView)
local useChatOverflowMenuViewModel = require(script.Parent.useChatOverflowMenuViewModel)

local function ChatOverflowMenuContainer(p)
	local v = useChatOverflowMenuViewModel(p)
	return React.createElement(ChatOverflowMenuView, v)
end

return ChatOverflowMenuContainer
