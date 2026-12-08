local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/React")
local FriendsMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/FriendsMenu")

local hidePresenceInOtherExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/hidePresenceInOtherExperience")

local friendsMenuFriendsList = FriendsMenu.FriendsMenuFriendsList
local friendsListContext = FriendsMenu.FriendsListContext

local function GameInvitePresenceHiddenFriendsList(p2)
	local v5 = React.useContext(friendsListContext)
	local friends = v5.friends

	local v6 = React.useMemo(function()
		return hidePresenceInOtherExperience(friends, (tostring(game.GameId)))
	end, { friends })

	local v7 = React.useMemo(function()
		local clone = table.clone(v5)
		clone.friends = v6
		return clone
	end, { v5, v6 })

	return React.createElement(friendsListContext.Provider, { value = v7 }, {
		FriendsList = React.createElement(friendsMenuFriendsList, p2)
	})
end

return GameInvitePresenceHiddenFriendsList
