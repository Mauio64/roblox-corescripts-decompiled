local Players = game:GetService("Players")

local fFlagFriendsCallingClientGate_DEV = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/FFlagFriendsCallingDebugTraceLua")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/FriendsCallingTelemetrySurface")

local getOtherParticipants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/getOtherParticipants")
local GetConversationStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationStore")
local ConversationRoduxSeed = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/ConversationRoduxSeed")
local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger")

local function toStartCallParams(p2)
	local conversation = GetConversationStore(false).getConversation(p2, false)

	if not ConversationRoduxSeed.isFriendsPlaceholderConversation(p2, conversation) then
		return { conversationId = p2 }
	end

	local userId = Players.LocalPlayer.UserId
	return {
		participantIds = { (tonumber(getOtherParticipants(conversation, userId)[1])) }
	}
end

local function startConversationCall(p2, p3)
	if not fFlagFriendsCallingClientGate_DEV then
		return
	end

	if FFlagFriendsCallingDebugTraceLua then
		logFriendsCallingTelemetry(p3 or FriendsCallingTelemetrySurface.Chat, FriendsCallingTelemetryEvent.UserStartCall, FriendsCallingTelemetryEventType.UserAction, nil, {
			conversationId = p2
		})
	end

	local FriendsCallingService = game:GetService("FriendsCallingService")
	local v5 = toStartCallParams(p2)
	local success, result = pcall(function()
		FriendsCallingService:StartCall(v5)
	end)

	if not success then
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(p3 or FriendsCallingTelemetrySurface.Chat, FriendsCallingTelemetryEvent.UserStartCallFailed, FriendsCallingTelemetryEventType.Error, nil, {
				conversationId = p2,
				error = tostring(result)
			})
		end

		Logger:debug(`FriendsCallingService:StartCall failed: {tostring(result)}`)
	end
end

return startConversationCall
