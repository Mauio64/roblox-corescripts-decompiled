local parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local ProfileInsights = require(parent.ProfileInsights)
local SocialCommon = require(parent.SocialCommon)
local getMutualFriendsText = SocialCommon.Utils.getMutualFriendsText

local getFriendRequestOriginText = ProfileInsights.Formatters.getFriendRequestOriginText
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local function getCandidateContextText(data, localized)
	local rankedInsightKeys

	if data then
		rankedInsightKeys = data.rankedInsightKeys
	end

	local v

	if rankedInsightKeys then
		v = rankedInsightKeys[1]
	end

	if data == nil or v == nil then
		return nil, nil
	end

	if v == "mutualFriends" then
		local count = #data.mutualFriends

		if count > 0 then
			return
				getMutualFriendsText({ mutualFriendsCount = count, localized = localized }),
				ContextualInfoTypes.MutualFriends
		end
	else
		local v2 = v == "friendRequestOriginSource"
			and getFriendRequestOriginText(data.friendRequestOriginSource, localized)

		if v2 then
			return v2, ContextualInfoTypes.FriendRequestOrigin
		end
	end

	return nil, nil
end

return getCandidateContextText
