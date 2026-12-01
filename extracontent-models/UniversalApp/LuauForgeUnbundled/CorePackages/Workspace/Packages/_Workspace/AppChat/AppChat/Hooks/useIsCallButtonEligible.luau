local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")

local ConversationChannels = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/ConversationChannels")
local GetConversationStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationStore")
local fetchConversationDetailsToSignals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/Networking/fetchConversationDetailsToSignals")
local ConversationRoduxSeed = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/ConversationRoduxSeed")
local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger")

local fFlagFriendsCallingClientGate_DEV = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagFriendsCallingClientGate_DEV

local function useIsCallButtonEligible(p2)
	if not fFlagFriendsCallingClientGate_DEV then
		return false
	end

	local v5 = React.useMemo(function()
		return Signals.createComputed(function(p3): boolean
			if p2 == nil then
				return false
			end

			local conversation = GetConversationStore(false).getConversation(p2, p3)

			if conversation == nil or conversation.id ~= p2 then
				conversation = nil
			end

			if conversation == nil then
				return false
			end

			return conversation.callButtonEligibility == ConversationChannels.CallButtonEligibility.Eligible
		end)
	end, { p2 or false })
	local v6 = React.useMemo(function()
		return Signals.createComputed(function(p3): boolean
			if p2 == nil then
				return false
			end

			local conversation = GetConversationStore(false).getConversation(p2, p3)

			if conversation == nil or conversation.id ~= p2 then
				conversation = nil
			end

			if ConversationRoduxSeed.isFriendsPlaceholderConversation(p2, conversation) then
				return false
			end

			if conversation then
				return conversation.callButtonEligibility == nil
			end

			return true
		end)
	end, { p2 or false })
	local v7 = SignalsReact.useSignalState(v5)
	local v8 = SignalsReact.useSignalState(v6)

	React.useEffect(function()
		if v8 and p2 then
			fetchConversationDetailsToSignals(p2):catch(function(p3)
				Logger:warning(`Failed to fetch call button eligibility for {p2}: {tostring(p3)}`)
			end)
		end
	end, { p2 or false, v8 })

	return v7
end

return useIsCallButtonEligible
