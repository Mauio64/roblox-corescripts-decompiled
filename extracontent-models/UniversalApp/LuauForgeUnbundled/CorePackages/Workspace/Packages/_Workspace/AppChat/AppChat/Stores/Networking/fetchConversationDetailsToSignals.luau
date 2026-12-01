local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")

local GetConversationStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationStore")
local getResponseBody = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/Ingestion/getResponseBody")
local ingestConversationListPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/Ingestion/ingestConversationListPage")

local function fetchConversationDetailsToSignals(p2)
	return AppChatNetworking.http.GetConversations(nil, p2):andThen(function(p3)
		local v5 = GetConversationStore(false)
		local v6 = getResponseBody(p3)
		ingestConversationListPage.ingestConversationResponses(v5, v6)
		return p3
	end)
end

return fetchConversationDetailsToSignals
