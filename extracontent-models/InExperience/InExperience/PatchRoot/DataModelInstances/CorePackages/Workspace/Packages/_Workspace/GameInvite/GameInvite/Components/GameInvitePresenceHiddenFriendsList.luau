local GameInvite = script:FindFirstAncestor("GameInvite")
local parent = GameInvite.Parent

local React = require(parent.React)
local FriendsMenu = require(parent.FriendsMenu)

local hidePresenceInOtherExperience = require(GameInvite.utils.hidePresenceInOtherExperience)

local FriendsMenuFriendsList = FriendsMenu.FriendsMenuFriendsList
local FriendsListContext = FriendsMenu.FriendsListContext

local function GameInvitePresenceHiddenFriendsList(p)
	local v = React.useContext(FriendsListContext)
	local friends = v.friends

	local friends2 = React.useMemo(function()
		return hidePresenceInOtherExperience(friends, (tostring(game.GameId)))
	end, { friends })

	local v2 = React.useMemo(function()
		local clone = table.clone(v)
		clone.friends = friends2
		return clone
	end, { v, friends2 })

	return React.createElement(FriendsListContext.Provider, { value = v2 }, {
		FriendsList = React.createElement(FriendsMenuFriendsList, p)
	})
end

return GameInvitePresenceHiddenFriendsList
