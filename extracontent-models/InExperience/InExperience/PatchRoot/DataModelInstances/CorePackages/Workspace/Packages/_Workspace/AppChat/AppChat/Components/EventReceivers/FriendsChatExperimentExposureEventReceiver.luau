local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local SharedFlags = require(parent.SharedFlags)
local FStringAppChatFriendsTabIxpLayer = require(AppChat.Flags.FStringAppChatFriendsTabIxpLayer)

local FFlagFriendsChatUseViewRecyclerConversationList = require(AppChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlags.FFlagExpChatFriendsTabRequireDefaultChannels
local FFlagFriendsChatHasFriendsGate = SharedFlags.FFlagFriendsChatHasFriendsGate

local Players = game:GetService("Players")

local v = SharedFlags.FFlagFriendsChatSuggestedUsers and FFlagFriendsChatUseViewRecyclerConversationList

local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local GetAppPolicyStore = UniversalAppPolicy.GetAppPolicyStore
local v2

if FFlagFriendsChatHasFriendsGate then
	local DataHydration = require(parent.DataHydration)
	v2 = DataHydration.Friends.FriendsStore.get()
else
	v2 = nil
end

local exposureHandler = IXPNavigationUtils.createExposureHandler(FStringAppChatFriendsTabIxpLayer)

local function FriendsChatExperimentExposureEventReceiver(): nil
	local friendsChatSettingsStore = GetFriendsChatSettingsStore(false)

	local v3 = React.useMemo(function()
		local TextChatService = game:GetService("TextChatService")
		return TextChatService.CreateDefaultTextChannels
	end, {})
	local v4 = React.useMemo(function()
		return Signals.createComputed(function(p)
			local canSeeFriendsTab = GetAppPolicyStore(false).getAppPolicy(p).getCanSeeFriendsTab()
			local v4

			if FFlagFriendsChatHasFriendsGate then
				local localPlayer = Players.LocalPlayer

				if localPlayer then
					local friendsCount = v2.GetFriendsCountByUserId((tostring(localPlayer.UserId)))
					local v5

					if friendsCount then
						v5 = friendsCount.data(p)
					end

					if v5 == nil then
						v4 = false
					else
						v4 = v or v5 > 0
					end
				else
					v4 = false
				end
			else
				v4 = true
			end

			local v5 = canSeeFriendsTab and v4 and friendsChatSettingsStore.getChatEnabled(p)

			if v5 then
				if friendsChatSettingsStore.getChatUserMessagesEnabled(p) == false then
					return false
				end

				return not FFlagExpChatFriendsTabRequireDefaultChannels or v3
			end

			return v5
		end)
	end, { friendsChatSettingsStore, v3 })
	local v5 = SignalsReact.useSignalState(v4)

	React.useEffect(function()
		if v5 then
			exposureHandler()
		end
	end, { v5 })

	return nil
end

return FriendsChatExperimentExposureEventReceiver
