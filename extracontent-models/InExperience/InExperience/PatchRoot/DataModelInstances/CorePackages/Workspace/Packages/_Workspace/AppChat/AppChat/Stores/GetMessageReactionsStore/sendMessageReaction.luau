local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local AppChatNetworking = require(parent.AppChatNetworking)
local LocalUserIdStore = require(parent.LocalUserIdStore)
local localUserIdStore = LocalUserIdStore.LocalUserIdStore
local Promise = require(parent.Promise)
local Logger = require(AppChat.Logger)
local v = Logger:new(script.Name)

local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local applyPendingReaction = require(AppChat.Stores.GetMessageReactionsViewModelStore.applyPendingReaction)
local queueMessageReactionsFetch = require(script.Parent.queueMessageReactionsFetch)

local v2 = {}

local function getStoredEmoteId(p: string) -- 1 equivalent call inferred from this helper
	local messageReactions = GetMessageReactionsStore(false).getMessageReactions(p, false)

	if messageReactions == nil then
		return nil
	end

	for _, reaction in messageReactions.reactions do
		if reaction.has_user_reacted then
			return reaction.emote_id
		end
	end

	return nil
end

local function sendRequest(conversationId: string, p: string, sentEmoteId: string?)
	local v3
	v3 = getStoredEmoteId(p) -- inferred equivalent call

	if sentEmoteId == nil then
		return AppChatNetworking.http.RemoveMessagesReactions(nil, conversationId, p, v3)
	end

	return AppChatNetworking.http.SetMessagesReactions(nil, conversationId, p, sentEmoteId, v3)
end

local function clearPendingAfterRefetch(p: string, state) -- 1 equivalent call inferred from this helper
	queueMessageReactionsFetch(state.conversationId, p):finally(function()
		if v2[p] ~= state then
			return
		end

		v2[p] = nil

		GetMessageReactionsStore(false).setPendingReaction(p, nil)
	end)
end

local fn

local function onRequestFinished(p: string, state, flag: boolean) -- 1 equivalent call inferred from this helper
	state.isSending = false

	local messageReactionsStore = GetMessageReactionsStore(false)
	local messageReactions = messageReactionsStore.getMessageReactions(p, false)
	local pending

	if messageReactions then
		pending = messageReactions.pending
	end

	if messageReactions == nil or pending == nil then
		v2[p] = nil
		return
	end

	if flag then
		local v3 = tonumber(localUserIdStore.getCurrentUserId(false))
		local v4 = {
			reactions = messageReactions.reactions,
			pending = { emoteId = state.sentEmoteId }
		}
		messageReactionsStore.setConfirmedReactions(p, applyPendingReaction(v4, v3))
	end

	if pending.emoteId ~= state.sentEmoteId then
		fn(p, state, pending.emoteId)
		return
	end

	if flag then
		clearPendingAfterRefetch(p, state) -- inferred equivalent call
		return
	end

	v2[p] = nil
	messageReactionsStore.setPendingReaction(p, nil)
	queueMessageReactionsFetch(state.conversationId, p)
end

fn = function(p: string, state, sentEmoteId: string?)
	state.isSending = true
	state.sentEmoteId = sentEmoteId
	Promise.try(function()
		return sendRequest(state.conversationId, p, sentEmoteId)
	end):andThen(function()
		onRequestFinished(p, state, true)
	end, function(p2)
		v:warning(
			"Failed to update reaction for conversationId: {}, messageId: {}, emoteId: {}, error: {}",
			state.conversationId,
			p,
			sentEmoteId,
			(tostring(p2))
		)
		onRequestFinished(p, state, false) -- inferred equivalent call
	end)
end

local function sendMessageReaction(conversationId: string, p: string, emoteId: string?)
	GetMessageReactionsStore(false).setPendingReaction(p, { emoteId = emoteId })

	local v3 = v2[p]

	if v3 and v3.isSending then
		return
	end

	local v4 = { conversationId = conversationId, isSending = false, sentEmoteId = nil }

	v2[p] = v4
	fn(p, v4, emoteId)
end

return sendMessageReaction
