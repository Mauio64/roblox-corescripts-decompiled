local Players = game:GetService("Players")

local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLua = require(parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local logFriendsCallingTelemetry = require(parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(parent.FriendsCalling.FriendsCallingTelemetrySurface)

local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local Logger = require(AppChat.Logger)

local function toStartCallParams(conversationId: string)
	local conversation = GetConversationStore(false).getConversation(conversationId, false)

	if not ConversationRoduxSeed.isFriendsPlaceholderConversation(conversationId, conversation) then
		return { conversationId = conversationId }
	end

	local userId = Players.LocalPlayer.UserId
	return {
		participantIds = { (tonumber(getOtherParticipants(conversation, userId)[1])) }
	}
end

local function startConversationCall(conversationId: string, p)
	if not FFlagFriendsCallingClientGate_DEV then
		return
	end

	if FFlagFriendsCallingDebugTraceLua then
		logFriendsCallingTelemetry(
			p or FriendsCallingTelemetrySurface.Chat,
			FriendsCallingTelemetryEvent.UserStartCall,
			FriendsCallingTelemetryEventType.UserAction,
			nil,
			{ conversationId = conversationId }
		)
	end

	local FriendsCallingService = game:GetService("FriendsCallingService")
	local v = toStartCallParams(conversationId)
	local success, result = pcall(function()
		FriendsCallingService:StartCall(v)
	end)

	if not success then
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				p or FriendsCallingTelemetrySurface.Chat,
				FriendsCallingTelemetryEvent.UserStartCallFailed,
				FriendsCallingTelemetryEventType.Error,
				nil,
				{ conversationId = conversationId, error = tostring(result) }
			)
		end

		Logger:debug(`FriendsCallingService:StartCall failed: {tostring(result)}`)
	end
end

return startConversationCall
