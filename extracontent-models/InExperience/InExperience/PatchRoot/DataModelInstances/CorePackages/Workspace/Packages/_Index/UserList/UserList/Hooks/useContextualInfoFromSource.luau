local UserList = script:FindFirstAncestor("UserList")
local parent = UserList.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local SocialCommon = require(parent.SocialCommon)
local Enums = require(UserList.Common.Enums)
require(UserList.Common.Types)
local TextKeys = require(UserList.Common.TextKeys)
local escapeRichText = require(UserList.Common.escapeRichText)

local useLocalization = Localization.Hooks.useLocalization
local getMutualFriendsText = SocialCommon.Utils.getMutualFriendsText
local ContextInfoTypes = Enums.ContextInfoTypes

local function isEmpty(p: string?): boolean -- 2 equivalent calls inferred from this helper
	return p == nil or p == ""
end

local v = {
	[ContextInfoTypes.MutualFriends] = function(p)
		return {
			TextKeys.MutualFriends,
			numConnections = p.mutualFriendsCount or 0
		}
	end,
	[ContextInfoTypes.HaveContact] = function(p)
		if isEmpty(p.contactName) then -- inferred equivalent call
			return nil
		end

		return {
			TextKeys.FromContactName,
			contactName = escapeRichText(p.contactName)
		}
	end,
	[ContextInfoTypes.FromCI] = function()
		return TextKeys.FoundFromContactImporter
	end,
	[ContextInfoTypes.FromQR] = function()
		return TextKeys.FoundThroughQRCode
	end,
	[ContextInfoTypes.FromExperience] = function(p)
		if isEmpty(p.sentFromExperienceName) then -- inferred equivalent call
			return nil
		end

		return {
			TextKeys.SentFromExperience,
			gameName = escapeRichText(p.sentFromExperienceName)
		}
	end,
	[ContextInfoTypes.OffNetworkFriendRequest] = function()
		return TextKeys.ConnectionRequest
	end,
	[ContextInfoTypes.NewFriend] = function()
		return TextKeys.NewFriend
	end,
	[ContextInfoTypes.SchoolMemberList] = function()
		return TextKeys.Classmates
	end,
	[ContextInfoTypes.FollowingUser] = function()
		return TextKeys.YouAreFollowing
	end,
	[ContextInfoTypes.FollowingMe] = function()
		return TextKeys.FollowsYou
	end
}

local function useContextualInfoFromSource(p)
	local kind

	if p then
		kind = p.type
	end

	local v2

	if kind then
		v2 = v[kind]
	end

	local v3 = kind == ContextInfoTypes.MutualFriends
	local mutualFriendsCount = p and p.mutualFriendsCount or 0
	local text

	if p and v2 then
		text = v2(p)
	end

	local singularMutualFriend

	if v3 then
		singularMutualFriend = TextKeys.MutualFriend
	end

	local v4 = useLocalization({ text = text, singularMutualFriend = singularMutualFriend })
	local text2

	if v3 then
		text2 = getMutualFriendsText({
			mutualFriendsCount = mutualFriendsCount,
			localized = {
				mutualConnections = v4.text,
				singularMutualConnection = v4.singularMutualFriend
			}
		})
	else
		text2 = v4.text
	end

	return React.useMemo(function()
		if text2 == nil or text2 == "" then
			return nil
		end

		return { text = text2 }
	end, { text2 })
end

return useContextualInfoFromSource
