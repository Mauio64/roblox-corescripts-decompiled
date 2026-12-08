local GetConversationStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationStore")
local GetMessageReactionsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore")
local queueConversationDetailsFetch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/Networking/queueConversationDetailsFetch")
local queueMessageReactionsFetch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore/queueMessageReactionsFetch")

require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/EventReceivers/CommunicationChannelsTypes")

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
