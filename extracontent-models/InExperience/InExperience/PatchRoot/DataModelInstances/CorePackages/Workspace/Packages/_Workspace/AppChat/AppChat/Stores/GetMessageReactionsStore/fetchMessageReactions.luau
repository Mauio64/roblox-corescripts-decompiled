local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local AppChatNetworking = require(parent.AppChatNetworking)
local Logger = require(AppChat.Logger)
local v = Logger:new(script.Name)

local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)

local function fetchMessageReactions(p: string, list)
	return AppChatNetworking.http.GetMessages(nil, p, list, { include_reactions = true }):andThen(function(p2)
		if p2.responseBody then
			GetMessageReactionsStore(false).ingestMessageReactions(p2.responseBody.messages)
		end
	end):catch(function(p2)
		v:warning(
			"Failed to fetch reactions for conversationId: {}, messageIds: {}, error: {}",
			p,
			table.concat(list, ","),
			(tostring(p2))
		)
	end)
end

return fetchMessageReactions
