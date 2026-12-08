local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Promise")
local getFFlagIsSquadEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").GetFFlagIsSquadEnabled

local FIntAppChatReactionsRefetchDebounceMs = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FIntAppChatReactionsRefetchDebounceMs")
local GetConversationStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationStore")
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger"):new("queueConversationDetailsFetch")
local getResponseBody = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/Ingestion/getResponseBody")
local ingestConversationListPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/Ingestion/ingestConversationListPage")
local searchIntroducedConversationIds = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/searchIntroducedConversationIds")
local getUnixTimestampMillis = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/getUnixTimestampMillis")

local v6 = {}

local function queueConversationDetailsFetch(p2)
	local v7 = v6[p2]

	if v7 ~= nil then
		return v7
	end

	local v8 = Promise.new(function(callback)
		task.delay(FIntAppChatReactionsRefetchDebounceMs / 1000, callback)
	end):andThen(function()
		v6[p2] = nil

		if GetConversationStore(false).getConversation(p2, false) == nil then
			return nil
		end

		local v9 = { check_for_group_up = getFFlagIsSquadEnabled() }
		return AppChatNetworking.http.GetConversations(nil, p2, v9):andThen(function(p3)
			local v10 = GetConversationStore(false)
			local conversation = v10.getConversation(p2, false)

			if conversation == nil then
				return
			end

			local v11 = getResponseBody(p3)
			local v12 = if not (v11 == nil or v11.conversations == nil) then v11.conversations[1] else nil

			local v14 = if v12 ~= nil then v12.updated_at else nil
			local v15 = getUnixTimestampMillis(v14) or 0

			local v16 = getUnixTimestampMillis(conversation.lastUpdated) or 0

			if searchIntroducedConversationIds.has(p2) and v15 <= v16 then
				return
			end

			ingestConversationListPage.ingestConversationResponses(v10, v11)
		end)
	end):catch(function(p3)
		v5:warning(
			"Failed to fetch conversation details for conversationId: {}, error: {}",
			p2,
			(tostring(p3))
		)
	end)
	v6[p2] = v8
	return v8
end

return queueConversationDetailsFetch
