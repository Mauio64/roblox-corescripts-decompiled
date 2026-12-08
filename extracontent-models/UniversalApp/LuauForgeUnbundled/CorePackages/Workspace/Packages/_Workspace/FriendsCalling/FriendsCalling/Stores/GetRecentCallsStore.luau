local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Signals")

local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/getLocalUserId")
local createRecentCallsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetRecentCallsStore/createRecentCallsStore")

return Signals.createComputed(function()
	local getCalls = GetFriendsCallingStore(false).getCalls
	local CallingService = game:GetService("CallingService")
	return createRecentCallsStore(getCalls, CallingService, getLocalUserId)
end)
