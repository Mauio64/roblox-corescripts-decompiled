local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/React")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/Localization")
local SocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SocialCommon")
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Enums")
require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Types")
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/TextKeys")
local escapeRichText = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/escapeRichText")

local useLocalization = Localization.Hooks.useLocalization
local getMutualFriendsText = SocialCommon.Utils.getMutualFriendsText
local contextInfoTypes = Enums.ContextInfoTypes

local function isEmpty(p2): boolean
	return p2 == nil or p2 == ""
end

local v5 = {
	[contextInfoTypes.MutualFriends] = function(p2)
		return {
			TextKeys.MutualFriends,
			numConnections = p2.mutualFriendsCount or 0
		}
	end,
	[contextInfoTypes.HaveContact] = function(p2)
		local contactName = p2.contactName

		if contactName == nil or contactName == "" then
			return nil
		end

		return {
			TextKeys.FromContactName,
			contactName = escapeRichText(p2.contactName)
		}
	end,
	[contextInfoTypes.FromCI] = function()
		return TextKeys.FoundFromContactImporter
	end,
	[contextInfoTypes.FromQR] = function()
		return TextKeys.FoundThroughQRCode
	end,
	[contextInfoTypes.FromExperience] = function(p2)
		local sentFromExperienceName = p2.sentFromExperienceName

		if sentFromExperienceName == nil or sentFromExperienceName == "" then
			return nil
		end

		return {
			TextKeys.SentFromExperience,
			gameName = escapeRichText(p2.sentFromExperienceName)
		}
	end,
	[contextInfoTypes.OffNetworkFriendRequest] = function()
		return TextKeys.ConnectionRequest
	end,
	[contextInfoTypes.NewFriend] = function()
		return TextKeys.NewFriend
	end,
	[contextInfoTypes.SchoolMemberList] = function()
		return TextKeys.Classmates
	end,
	[contextInfoTypes.FollowingUser] = function()
		return TextKeys.YouAreFollowing
	end,
	[contextInfoTypes.FollowingMe] = function()
		return TextKeys.FollowsYou
	end
}

local function useContextualInfoFromSource(p2)
	local kind = if p2 then p2.type else nil
	local v6 = if kind then v5[kind] else nil
	local v7 = kind == contextInfoTypes.MutualFriends
	local mutualFriendsCount = p2 and p2.mutualFriendsCount or 0

	local v10 = if p2 and v6 then v6(p2) else nil
	local v11 = if v7 then TextKeys.MutualFriend else nil
	local v12 = useLocalization({ text = v10, singularMutualFriend = v11 })
	local v13

	if v7 then
		v13 = getMutualFriendsText({
			mutualFriendsCount = mutualFriendsCount,
			localized = {
				mutualConnections = v12.text,
				singularMutualConnection = v12.singularMutualFriend
			}
		})
	else
		v13 = v12.text
	end

	return React.useMemo(function()
		if v13 == nil or v13 == "" then
			return nil
		end

		return { text = v13 }
	end, { v13 })
end

return useContextualInfoFromSource
