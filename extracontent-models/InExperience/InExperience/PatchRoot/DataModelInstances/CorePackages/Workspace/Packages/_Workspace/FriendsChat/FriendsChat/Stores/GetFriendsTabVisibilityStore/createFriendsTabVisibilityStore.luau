local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local DataHydration = require(parent.DataHydration)
local Signals = require(parent.Signals)
local SharedFlags = require(parent.SharedFlags)

local GetFriendsChatSettingsStore = require(parent.AppChat.GetFriendsChatSettingsStore)
local getLocalUserId = require(script.Parent.Parent.Parent.Utils.getLocalUserId)
local FFlagExpChatFriendsRespectWindowEnabled = require(FriendsChat.Flags.FFlagExpChatFriendsRespectWindowEnabled)
local FFlagFriendsChatSuggestedUsers = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsers)

local FIntFriendsChatSuggestedUsersFriendCountThreshold = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendCountThreshold)

local FFlagExpChatCanShowFriendsTab = SharedFlags.FFlagExpChatCanShowFriendsTab
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlags.FFlagExpChatFriendsTabRequireDefaultChannels
local FFlagFriendsChatHasFriendsGate = SharedFlags.FFlagFriendsChatHasFriendsGate
local FFlagExpChatFriendsTabFewFriendsUserExposure = SharedFlags.FFlagExpChatFriendsTabFewFriendsUserExposure

local TextChatService = game:GetService("TextChatService")

local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local GetAppPolicyStore = UniversalAppPolicy.GetAppPolicyStore
local v

if FFlagFriendsChatHasFriendsGate then
	local DataHydration2 = require(parent.DataHydration)
	v = DataHydration2.Friends.FriendsStore.get()
else
	v = nil
end

local function getLocalUserFriendsCount(p, p2) -- 1 equivalent call inferred from this helper
	if p == nil then
		return nil
	end

	local localUserId = getLocalUserId()

	if localUserId == nil then
		return nil
	end

	local friendsCount = p.GetFriendsCountByUserId((tostring(localUserId)))

	if friendsCount then
		return (friendsCount.data(p2))
	end

	return nil
end

local function createFriendsTabVisibilityStore()
	local friendsChatSettingsStore = GetFriendsChatSettingsStore(false)

	local createDefaultTextChannels = TextChatService.CreateDefaultTextChannels

	local enabledChangedConnection = nil
	local v2

	if FFlagExpChatFriendsRespectWindowEnabled then
		local chatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
		local v3
		v2, v3 = Signals.createSignal(chatWindowConfiguration == nil or chatWindowConfiguration.Enabled)

		if chatWindowConfiguration then
			enabledChangedConnection = chatWindowConfiguration:GetPropertyChangedSignal("Enabled"):Connect(function()
				v3(chatWindowConfiguration.Enabled)
			end)
		end
	else
		v2 = nil
	end

	local getIsFriendsTabVisible = Signals.createComputed(function(p)
		if FFlagExpChatFriendsRespectWindowEnabled and not v2(p) then
			return false
		end

		local canSeeFriendsTab = GetAppPolicyStore(false).getAppPolicy(p).getCanSeeFriendsTab()
		local v3

		if FFlagFriendsChatHasFriendsGate and FFlagExpChatCanShowFriendsTab then
			local localUserId = getLocalUserId()

			if localUserId == nil then
				v3 = false
			else
				local friendsCount = v.GetFriendsCountByUserId((tostring(localUserId)))
				local v4

				if friendsCount then
					v4 = friendsCount.data(p)
				end

				if v4 == nil then
					v3 = false
				else
					v3 = FFlagFriendsChatSuggestedUsers or v4 > 0
				end
			end
		else
			v3 = true
		end

		local v4 = FFlagExpChatCanShowFriendsTab
			and canSeeFriendsTab
			and v3
			and friendsChatSettingsStore.getChatEnabled(p)

		if v4 then
			if friendsChatSettingsStore.getChatUserMessagesEnabled(p) == false then
				return false
			end

			return not FFlagExpChatFriendsTabRequireDefaultChannels or createDefaultTextChannels
		end

		return v4
	end)

	local function isFriendsTabEligible(p, p2, fn)
		if FFlagExpChatFriendsRespectWindowEnabled and not v2(p) then
			return false
		end

		local canSeeFriendsTab = GetAppPolicyStore(false).getAppPolicy(p).getCanSeeFriendsTab()

		local v3 = fn == nil or fn(getLocalUserFriendsCount(p2, p)) -- inferred equivalent call

		local v4 = FFlagExpChatCanShowFriendsTab
			and canSeeFriendsTab
			and v3
			and friendsChatSettingsStore.getChatEnabled(p)

		if v4 then
			if friendsChatSettingsStore.getChatUserMessagesEnabled(p) == false then
				return false
			end

			return not FFlagExpChatFriendsTabRequireDefaultChannels or createDefaultTextChannels
		end

		return v4
	end

	if FFlagExpChatFriendsTabFewFriendsUserExposure then
		getIsFriendsTabVisible = Signals.createComputed(function(p)
			return isFriendsTabEligible(
				p,
				v,
				FFlagFriendsChatHasFriendsGate and FFlagExpChatCanShowFriendsTab and function(p2: number?)
					return p2 ~= nil and (FFlagFriendsChatSuggestedUsers or p2 > 0)
				end or nil
			)
		end)
	end

	return {
		getIsFriendsTabVisible = getIsFriendsTabVisible,
		getIsEligibleForFewFriendsUserExposure = Signals.createComputed(function(p)
			return isFriendsTabEligible(p, v or DataHydration.Friends.FriendsStore.get(), function(p2: number?): boolean
				return p2 ~= nil and p2 < FIntFriendsChatSuggestedUsersFriendCountThreshold
			end)
		end),
		dispose = function()
			if enabledChangedConnection then
				enabledChangedConnection:Disconnect()
				enabledChangedConnection = nil
			end
		end
	}
end

return createFriendsTabVisibilityStore
