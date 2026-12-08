local AppChat = script:FindFirstAncestor("AppChat")

local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local queueConversationDetailsFetch = require(AppChat.Stores.Networking.queueConversationDetailsFetch)
local queueMessageReactionsFetch = require(AppChat.Stores.GetMessageReactionsStore.queueMessageReactionsFetch)

require(script.Parent.CommunicationChannelsTypes)

local function handleMessageUpdated(data)
	if not table.find(data.Updated, "Reactions") then
		return
	end

	if GetConversationStore(false).getConversation(data.ChannelId, false) ~= nil then
		queueConversationDetailsFetch(data.ChannelId)
	end

	if GetMessageReactionsStore(false).hasMessageReactions(data.MessageId) then
		queueMessageReactionsFetch(data.ChannelId, data.MessageId)
	end
end

return handleMessageUpdated
