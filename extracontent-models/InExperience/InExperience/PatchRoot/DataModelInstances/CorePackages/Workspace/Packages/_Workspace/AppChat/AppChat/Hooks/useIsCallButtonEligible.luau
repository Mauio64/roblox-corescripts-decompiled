local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local ConversationChannels = require(AppChat.Models.ConversationChannels)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local fetchConversationDetailsToSignals = require(AppChat.Stores.Networking.fetchConversationDetailsToSignals)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local Logger = require(AppChat.Logger)

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV

local function useIsCallButtonEligible(p: string?)
	if not FFlagFriendsCallingClientGate_DEV then
		return false
	end

	local v = React.useMemo(function()
		return Signals.createComputed(function(p2): boolean
			if p == nil then
				return false
			end

			local conversation = GetConversationStore(false).getConversation(p, p2)

			if conversation == nil or conversation.id ~= p then
				conversation = nil
			end

			if conversation == nil then
				return false
			end

			return conversation.callButtonEligibility == ConversationChannels.CallButtonEligibility.Eligible
		end)
	end, { p or false })
	local v2 = React.useMemo(function()
		return Signals.createComputed(function(p2): boolean
			if p == nil then
				return false
			end

			local conversation = GetConversationStore(false).getConversation(p, p2)

			if conversation == nil or conversation.id ~= p then
				conversation = nil
			end

			if ConversationRoduxSeed.isFriendsPlaceholderConversation(p, conversation) then
				return false
			end

			return not conversation or conversation.callButtonEligibility == nil
		end)
	end, { p or false })
	local v3 = SignalsReact.useSignalState(v)
	local v4 = SignalsReact.useSignalState(v2)

	React.useEffect(function()
		if v4 and p then
			fetchConversationDetailsToSignals(p):catch(function(p2)
				Logger:warning(`Failed to fetch call button eligibility for {p}: {tostring(p2)}`)
			end)
		end
	end, { p or false, v4 })

	return v3
end

return useIsCallButtonEligible
