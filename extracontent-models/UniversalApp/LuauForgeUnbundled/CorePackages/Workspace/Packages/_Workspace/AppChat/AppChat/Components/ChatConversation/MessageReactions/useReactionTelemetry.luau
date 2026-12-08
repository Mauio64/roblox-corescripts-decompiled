local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")

local ChatConversationTelemetryEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ChatConversationTelemetryEvents")
local ChatDetailsTelemetryLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/Layers/ChatDetailsTelemetryLayer")
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/MessageData/Enums")
local GetConversationMessageStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationMessageStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/ReactionTelemetryConstants")
local useGetConversationFromId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useGetConversationFromId")
local useRecipientIds = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useRecipientIds")
local createTelemetryEmitter = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/createTelemetryEmitter")

local function encodeJson(p2)
	local success, result = pcall(HttpService.JSONEncode, HttpService, p2)

	if success then
		return result
	end

	return nil
end

local function useReactionTelemetry(p2, p3)
	local v5 = React.useContext(ChatDetailsTelemetryLayer.Context)
	local v6 = useRecipientIds(useGetConversationFromId(p2))
	local success, result = pcall(HttpService.JSONEncode, HttpService, v6)

	if not success then
		result = nil
	end

	local v7 = result or "[]"

	return React.useCallback(function(p4, p5, p6, p7)
		local message = GetConversationMessageStore(false).getMessage(p3, false)
		local sender_user_id = if message then message.sender_user_id else nil
		local v8 = {
			event_id = HttpService:GenerateGUID(false),
			event_type = p4,
			component = p5,
			emoji_id = p6,
			message_id = p3,
			message_sender_user_id = 0,
			is_locked = 0,
			recipient_ids = 0,
			extra_json = 0
		}

		local v9 = if sender_user_id then tostring(sender_user_id) else nil
		v8.message_sender_user_id = v9
		v8.is_locked = message ~= nil and message.visibility == Enums.MessageVisibility.Hidden
		v8.recipient_ids = v7
		local result2

		if p7 then
			local success2
			success2, result2 = pcall(HttpService.JSONEncode, HttpService, p7)

			if not success2 then
				result2 = nil
			end
		end

		v8.extra_json = result2

		createTelemetryEmitter(v5).emit(ChatConversationTelemetryEvents.FriendsChatReaction, v8)
	end, { v5, p3, v7 })
end

return useReactionTelemetry
