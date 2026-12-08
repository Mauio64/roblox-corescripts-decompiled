local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local localUserIdStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/LocalUserIdStore").LocalUserIdStore
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Promise")
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger"):new("sendMessageReaction")

local GetMessageReactionsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore")
local applyPendingReaction = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsViewModelStore/applyPendingReaction")
local queueMessageReactionsFetch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore/queueMessageReactionsFetch")

local v6 = {}

local function getStoredEmoteId(p2)
	local messageReactions = GetMessageReactionsStore(false).getMessageReactions(p2, false)

	if messageReactions == nil then
		return nil
	end

	for k, reaction in messageReactions.reactions do
		if reaction.has_user_reacted then
			return reaction.emote_id
		end
	end

	return nil
end

local function sendRequest(conversationId, p2, sentEmoteId)
	local messageReactions = GetMessageReactionsStore(false).getMessageReactions(p2, false)
	local emote_id

	if messageReactions ~= nil then
		local flag = true

		for k, reaction in messageReactions.reactions do
			if reaction.has_user_reacted then
				emote_id = reaction.emote_id
				flag = false
				break
			end
		end

		if flag then
			emote_id = nil
		end
	end

	if sentEmoteId == nil then
		return AppChatNetworking.http.RemoveMessagesReactions(nil, conversationId, p2, emote_id)
	end

	return AppChatNetworking.http.SetMessagesReactions(nil, conversationId, p2, sentEmoteId, emote_id)
end

local function clearPendingAfterRefetch(p2, p3)
	queueMessageReactionsFetch(p3.conversationId, p2):finally(function()
		if v6[p2] ~= p3 then
			return
		end

		v6[p2] = nil

		GetMessageReactionsStore(false).setPendingReaction(p2, nil)
	end)
end

local fn

local function onRequestFinished(p2, state, p3)
	state.isSending = false

	local v7 = GetMessageReactionsStore(false)
	local messageReactions = v7.getMessageReactions(p2, false)
	local pending = if messageReactions then messageReactions.pending else nil

	if messageReactions == nil or pending == nil then
		v6[p2] = nil
		return
	end

	if p3 then
		local v8 = tonumber(localUserIdStore.getCurrentUserId(false))
		local v9 = {
			reactions = messageReactions.reactions,
			pending = { emoteId = state.sentEmoteId }
		}
		v7.setConfirmedReactions(p2, applyPendingReaction(v9, v8))
	end

	if pending.emoteId ~= state.sentEmoteId then
		fn(p2, state, pending.emoteId)
		return
	end

	if p3 then
		queueMessageReactionsFetch(state.conversationId, p2):finally(function()
			if v6[p2] ~= state then
				return
			end

			v6[p2] = nil

			GetMessageReactionsStore(false).setPendingReaction(p2, nil)
		end)
		return
	end

	v6[p2] = nil
	v7.setPendingReaction(p2, nil)
	queueMessageReactionsFetch(state.conversationId, p2)
end

fn = function(p2, p3, sentEmoteId)
	p3.isSending = true
	p3.sentEmoteId = sentEmoteId
	Promise.try(function()
		return sendRequest(p3.conversationId, p2, sentEmoteId)
	end):andThen(function()
		onRequestFinished(p2, p3, true)
	end, function(p4)
		v5:warning(
			"Failed to update reaction for conversationId: {}, messageId: {}, emoteId: {}, error: {}",
			p3.conversationId,
			p2,
			sentEmoteId,
			(tostring(p4))
		)

		local v7 = p2
		local v8 = p3
		v8.isSending = false

		local v9 = GetMessageReactionsStore(false)
		local messageReactions = v9.getMessageReactions(v7, false)
		local pending = if messageReactions then messageReactions.pending else nil

		if messageReactions == nil or pending == nil then
			v6[v7] = nil
			return
		end

		if pending.emoteId ~= v8.sentEmoteId then
			fn(v7, v8, pending.emoteId)
			return
		end

		v6[v7] = nil
		v9.setPendingReaction(v7, nil)
		queueMessageReactionsFetch(v8.conversationId, v7)
	end)
end

local function sendMessageReaction(p2, p3, p4)
	GetMessageReactionsStore(false).setPendingReaction(p3, { emoteId = p4 })

	local v7 = v6[p3]

	if v7 and v7.isSending then
		return
	end

	local v8 = { conversationId = p2, isSending = false, sentEmoteId = nil }

	v6[p3] = v8
	fn(p3, v8, p4)
end

return sendMessageReaction
