local roduxFriends = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/dependencies").RoduxFriends
local module = require("@luauforge/bundled/ifj")
local friendsActionAdaptor = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/installReducer/friendsActionAdaptor")

local v5 = {
	countsByUserId = {},
	byUserId = {},
	requests = { receivedCount = 0 }
}

return function(p2)
	return module(roduxFriends.installReducer(), friendsActionAdaptor(p2), v5)
end
