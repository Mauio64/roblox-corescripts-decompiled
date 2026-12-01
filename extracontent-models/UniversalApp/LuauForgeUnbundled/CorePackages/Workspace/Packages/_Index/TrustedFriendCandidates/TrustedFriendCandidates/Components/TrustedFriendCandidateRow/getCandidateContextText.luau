local ProfileInsights = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/ProfileInsights")
local SocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/SocialCommon")
local getMutualFriendsText = SocialCommon.Utils.getMutualFriendsText

local getFriendRequestOriginText = ProfileInsights.Formatters.getFriendRequestOriginText
local contextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local function getCandidateContextText(data, p2)
	local rankedInsightKeys = if data then data.rankedInsightKeys else nil
	local v5 = if rankedInsightKeys then rankedInsightKeys[1] else nil

	if data == nil or v5 == nil then
		return nil, nil
	end

	if v5 == "mutualFriends" then
		local count = #data.mutualFriends

		if count > 0 then
			return
				getMutualFriendsText({ mutualFriendsCount = count, localized = p2 }),
				contextualInfoTypes.MutualFriends
		end
	else
		local v6 = v5 == "friendRequestOriginSource"
			and getFriendRequestOriginText(data.friendRequestOriginSource, p2)

		if v6 then
			return v6, contextualInfoTypes.FriendRequestOrigin
		end
	end

	return nil, nil
end

return getCandidateContextText
