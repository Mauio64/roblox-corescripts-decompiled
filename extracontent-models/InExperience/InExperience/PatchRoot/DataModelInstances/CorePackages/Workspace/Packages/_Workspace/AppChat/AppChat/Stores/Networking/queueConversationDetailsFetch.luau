local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local AppChatNetworking = require(parent.AppChatNetworking)
local Promise = require(parent.Promise)
local SharedFlags = require(parent.SharedFlags)
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled

local FIntAppChatReactionsRefetchDebounceMs = require(AppChat.Flags.FIntAppChatReactionsRefetchDebounceMs)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local Logger = require(AppChat.Logger)
local v = Logger:new(script.Name)
local getResponseBody = require(AppChat.Stores.Ingestion.getResponseBody)
local ingestConversationListPage = require(AppChat.Stores.Ingestion.ingestConversationListPage)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local getUnixTimestampMillis = require(AppChat.Utils.getUnixTimestampMillis)

local v2 = {}

local function queueConversationDetailsFetch(p: string)
	local v3 = v2[p]

	if v3 ~= nil then
		return v3
	end

	local v4 = Promise.new(function(callback)
		task.delay(FIntAppChatReactionsRefetchDebounceMs / 1000, callback)
	end):andThen(function()
		v2[p] = nil

		if GetConversationStore(false).getConversation(p, false) == nil then
			return nil
		end

		local v4 = { check_for_group_up = GetFFlagIsSquadEnabled() }
		return AppChatNetworking.http.GetConversations(nil, p, v4):andThen(function(p2)
			local conversationStore = GetConversationStore(false)
			local conversation = conversationStore.getConversation(p, false)

			if conversation == nil then
				return
			end

			local responseBody = getResponseBody(p2)
			local v5

			if not (responseBody == nil or responseBody.conversations == nil) then
				v5 = responseBody.conversations[1]
			end

			local v6

			if v5 ~= nil then
				v6 = v5.updated_at
			end

			local v7 = getUnixTimestampMillis(v6) or 0

			local v8 = getUnixTimestampMillis(conversation.lastUpdated) or 0

			if searchIntroducedConversationIds.has(p) and v7 <= v8 then
				return
			end

			ingestConversationListPage.ingestConversationResponses(conversationStore, responseBody)
		end)
	end):catch(function(p2)
		v:warning("Failed to fetch conversation details for conversationId: {}, error: {}", p, (tostring(p2)))
	end)
	v2[p] = v4
	return v4
end

return queueConversationDetailsFetch
