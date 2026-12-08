local parent = script.Parent.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local MessageList = require(parent.ChatUIPrimitives.MessageList)
local useMessageListViewModel = require(script.Parent.useMessageListViewModel)

local function MessageListContainer(p)
	local v = useMessageListViewModel(p)
	return React.createElement(
		Foundation.View,
		{ tag = "size-full", padding = p.contentPadding, testId = "--social-exp-chat-message-list" },
		{
			MessageList = React.createElement(MessageList, v)
		}
	)
end

return React.memo(MessageListContainer)
