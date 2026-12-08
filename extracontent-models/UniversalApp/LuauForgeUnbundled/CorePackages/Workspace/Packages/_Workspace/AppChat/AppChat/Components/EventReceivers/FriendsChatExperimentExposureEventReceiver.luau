local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local FStringAppChatFriendsTabIxpLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FStringAppChatFriendsTabIxpLayer")

local FFlagFriendsChatUseViewRecyclerConversationList = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagFriendsChatUseViewRecyclerConversationList")
local GetFriendsChatSettingsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetFriendsChatSettingsStore")
local IXPNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/IXPNavigationUtils")
local fFlagExpChatFriendsTabRequireDefaultChannels = SharedFlags.FFlagExpChatFriendsTabRequireDefaultChannels
local fFlagFriendsChatHasFriendsGate = SharedFlags.FFlagFriendsChatHasFriendsGate

local Players = game:GetService("Players")

local v5 = SharedFlags.FFlagFriendsChatSuggestedUsers and FFlagFriendsChatUseViewRecyclerConversationList

local getAppPolicyStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UniversalAppPolicy").GetAppPolicyStore
local v6

if fFlagFriendsChatHasFriendsGate then
	v6 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/DataHydration").Friends.FriendsStore.get()
else
	v6 = nil
end

local exposureHandler = IXPNavigationUtils.createExposureHandler(FStringAppChatFriendsTabIxpLayer)

local function FriendsChatExperimentExposureEventReceiver(): nil
	local v7 = GetFriendsChatSettingsStore(false)

	local v8 = React.useMemo(function()
		local TextChatService = game:GetService("TextChatService")
		return TextChatService.CreateDefaultTextChannels
	end, {})
	local v9 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			local canSeeFriendsTab = getAppPolicyStore(false).getAppPolicy(p2).getCanSeeFriendsTab()
			local v10

			if fFlagFriendsChatHasFriendsGate then
				local localPlayer = Players.LocalPlayer

				if localPlayer then
					local friendsCount = v6.GetFriendsCountByUserId((tostring(localPlayer.UserId)))
					local v11 = if friendsCount then friendsCount.data(p2) else nil
					v10 = not (v11 == nil) and (v5 or v11 > 0)
				else
					v10 = false
				end
			else
				v10 = true
			end

			local v11 = canSeeFriendsTab and v10 and v7.getChatEnabled(p2)

			if v11 then
				if v7.getChatUserMessagesEnabled(p2) == false then
					v11 = false
				else
					v11 = not fFlagExpChatFriendsTabRequireDefaultChannels or v8
				end
			end

			return v11
		end)
	end, { v7, v8 })
	local v10 = SignalsReact.useSignalState(v9)

	React.useEffect(function()
		if v10 then
			exposureHandler()
		end
	end, { v10 })

	return nil
end

return FriendsChatExperimentExposureEventReceiver
