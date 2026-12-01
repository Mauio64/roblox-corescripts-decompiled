local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger"):new("fetchMessageReactions")

local GetMessageReactionsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore")

local function fetchMessageReactions(p2, list)
	return AppChatNetworking.http.GetMessages(nil, p2, list, { include_reactions = true }):andThen(function(p3)
		if p3.responseBody then
			GetMessageReactionsStore(false).ingestMessageReactions(p3.responseBody.messages)
		end
	end):catch(function(p3)
		v5:warning(
			"Failed to fetch reactions for conversationId: {}, messageIds: {}, error: {}",
			p2,
			table.concat(list, ","),
			(tostring(p3))
		)
	end)
end

return fetchMessageReactions
