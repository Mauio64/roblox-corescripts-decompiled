local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent
local HttpService = game:GetService("HttpService")

local React = require(parent.React)

local ChatConversationTelemetryEvents = require(script.Parent.Parent.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local Enums = require(AppChat.MessageData.Enums)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
require(script.Parent.ReactionTelemetryConstants)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useRecipientIds = require(AppChat.Hooks.useRecipientIds)
local createTelemetryEmitter = require(AppChat.Telemetry.createTelemetryEmitter)

local function encodeJson(p) -- 1 equivalent call inferred from this helper
	local success, result = pcall(HttpService.JSONEncode, HttpService, p)
	return if success then result else nil
end

local function useReactionTelemetry(p: string, message_id: string)
	local v = React.useContext(ChatConversationTelemetryLayer.Context)
	local recipient_ids = encodeJson(useRecipientIds(useGetConversationFromId(p))) or "[]" -- inferred equivalent call

	return React.useCallback(function(event_type, component, emoji_id: string?, p2)
		local message = GetConversationMessageStore(false).getMessage(message_id, false)
		local sender_user_id

		if message then
			sender_user_id = message.sender_user_id
		end

		local v2 = {
			event_id = HttpService:GenerateGUID(false),
			event_type = event_type,
			component = component,
			emoji_id = emoji_id,
			message_id = message_id,
			message_sender_user_id = 0,
			is_locked = 0,
			recipient_ids = 0,
			extra_json = 0
		}
		local message_sender_user_id

		if sender_user_id then
			message_sender_user_id = tostring(sender_user_id)
		end

		v2.message_sender_user_id = message_sender_user_id
		v2.is_locked = message ~= nil and message.visibility == Enums.MessageVisibility.Hidden
		v2.recipient_ids = recipient_ids
		local result

		if p2 then
			local success
			success, result = pcall(HttpService.JSONEncode, HttpService, p2)

			if not success then
				result = nil
			end
		end

		v2.extra_json = result

		createTelemetryEmitter(v).emit(ChatConversationTelemetryEvents.FriendsChatReaction, v2)
	end, { v, message_id, recipient_ids })
end

return useReactionTelemetry
