local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger"):new("refreshConversationUnfilteredThreadsDetails")
local getDeepValue2 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/getDeepValue2")
local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/ConversationChannels")
local getOtherParticipants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/getOtherParticipants")
local seedConversationTopModalFromRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Sdui/seedConversationTopModalFromRequest")

return function(p2, p3)
	return function(object)
		local state = object:getState()

		local v6 = getDeepValue2(state, `ChatAppReducer.Conversations.{p2}`)

		if not v6 then
			v5:warning(`refreshConversationUnfilteredThreadsDetails: Conversation {p2} not found`)
			return
		end

		local v7 = p2
		local localUserId = state.LocalUserId

		if v6.source == "friends" then
			local v8 = getOtherParticipants(v6, localUserId)

			if #v8 == 1 then
				v7 = v8[1]
			else
				v5:warning(`refreshConversationUnfilteredThreadsDetails: Friends Conversation {p2} has invalid number of participants {#v8}`)

				return
			end
		end

		if v6.source ~= "channels" and v6.source ~= "friends" then
			v5:warning(`refreshConversationUnfilteredThreadsDetails: Conversation {p2} has invalid source {v6.source}`)

			return
		end

		local api = AppChatNetworking.rodux.GetModalSequence.API
		local v8 = {
			modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationTopModal,
			isInExperience = p3,
			conversationId = 0,
			friendId = 0
		}

		local v9 = if v6.source == "channels" then v7 else nil
		v8.conversationId = v9
		local v10 = if v6.source == "friends" then v7 else nil
		v8.friendId = v10
		seedConversationTopModalFromRequest(object:dispatch(api(v8)), p2):catch(function(p4)
			v5:warning(`refreshConversationUnfilteredThreadsDetails: Error in GetModalSequence -> conversationTopModal request. Error: {tostring(p4)}`)
		end)

		local api2 = AppChatNetworking.rodux.GetModalSequence.API
		local v12 = {
			modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationOverlay,
			isInExperience = p3,
			conversationId = 0,
			friendId = 0
		}

		local v13 = if v6.source == "channels" then v7 else nil
		v12.conversationId = v13

		if v6.source ~= "friends" then
			v7 = nil
		end

		v12.friendId = v7
		object:dispatch(api2(v12)):catch(function(p4)
			v5:warning(`refreshConversationUnfilteredThreadsDetails: Error in GetModalSequence -> conversationOverlay request. Error: {tostring(p4)}`)
		end)
	end
end
