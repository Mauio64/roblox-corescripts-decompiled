local parent = script:FindFirstAncestor("Groups").Parent

local React = require(parent.React)
local ChatParticipantView = require(script.Parent.ChatParticipantView)
local useChatParticipantViewModel = require(script.Parent.useChatParticipantViewModel)

local function ChatParticipantContainer(p)
	local v = useChatParticipantViewModel(p)
	return React.createElement(ChatParticipantView, v)
end

return ChatParticipantContainer
