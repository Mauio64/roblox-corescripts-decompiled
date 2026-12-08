local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent

local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local SignalsReact = require(parent.SignalsReact)
local SocialExperiments = require(parent.SocialExperiments)

local ExpChatOpenChatWindowHasChatAccessExperimentation = SocialExperiments.ExpChatOpenChatWindowHasChatAccessExperimentation
local ExpChatFriendsTabFewFriendsUserExperimentation = SocialExperiments.ExpChatFriendsTabFewFriendsUserExperimentation
local GetFriendsTabVisibilityStore = require(parent.FriendsChat.GetFriendsTabVisibilityStore)

local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)

local FFlagExpChatOpenChatWindowHasChatAccessExposure = require(ExpChat.Flags.FFlagExpChatOpenChatWindowHasChatAccessExposure)

local SharedFlags = require(parent.SharedFlags)
local FFlagExpChatFriendsTabFewFriendsUserExposure = SharedFlags.FFlagExpChatFriendsTabFewFriendsUserExposure

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function selectIsChatWindowVisible(p)
	return p.ChatVisibility.isChatWindowEnabled.value
end

local function OpenChatWindowHasChatAccessExposureLogger(): nil
	local v = useSelector(selectIsChatWindowVisible)
	local userChatEnabled = isUserChatEnabled((SignalsReact.useSignalState(GetChatStatusStore(false).getChatStatus)))
	local v2

	if FFlagExpChatFriendsTabFewFriendsUserExposure then
		v2 = SignalsReact.useSignalState(GetFriendsTabVisibilityStore(false).getIsEligibleForFewFriendsUserExposure)
	else
		v2 = false
	end

	React.useEffect(function()
		if v and userChatEnabled then
			if FFlagExpChatOpenChatWindowHasChatAccessExposure then
				ExpChatOpenChatWindowHasChatAccessExperimentation.logExposure()
			end

			if v2 then
				ExpChatFriendsTabFewFriendsUserExperimentation.logExposure()
			end
		end
	end, { v, userChatEnabled, v2 })

	return nil
end

return OpenChatWindowHasChatAccessExposureLogger
