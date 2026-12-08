local parent = script:FindFirstAncestor("ExpChatIntegration").Parent

local SignalsReact = require(parent.SignalsReact)
local useChatPlatform = require(script.Parent.useChatPlatform)

local function useChatWindowWidth()
	local getChatWindowWidth = useChatPlatform().getChatWindowWidth
	assert(getChatWindowWidth, "useChatWindowWidth requires the chat-window width feature to be enabled")
	return SignalsReact.useSignalState(getChatWindowWidth)
end

return useChatWindowWidth
