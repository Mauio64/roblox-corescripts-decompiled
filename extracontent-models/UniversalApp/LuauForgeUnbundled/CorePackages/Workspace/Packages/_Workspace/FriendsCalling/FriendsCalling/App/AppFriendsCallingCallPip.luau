local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")

local CallPip = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallPip/CallPip")
local v5 = {
	displayOrder = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/CallPipDisplayOrder").InApp,
	isInExperience = false,
	followsAppColorMode = true
}

local function AppFriendsCallingCallPip()
	return React.createElement(CallPip, { host = v5 })
end

return AppFriendsCallingCallPip
