local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Signals = require(parent.Signals)

local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)
local createRecentCallsStore = require(script.createRecentCallsStore)

return Signals.createComputed(function()
	local getCalls = GetFriendsCallingStore(false).getCalls
	local CallingService = game:GetService("CallingService")
	return createRecentCallsStore(getCalls, CallingService, getLocalUserId)
end)
