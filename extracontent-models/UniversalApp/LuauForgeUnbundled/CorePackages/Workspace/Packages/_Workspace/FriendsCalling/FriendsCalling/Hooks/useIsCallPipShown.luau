local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/SignalsReact")

local FFlagFriendsCallingCallPip = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingCallPip")
local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")

local useSignalState = SignalsReact.useSignalState

local signal = Signals.createSignal(false)

local function useIsCallPipShown()
	local v5 = if FFlagFriendsCallingCallPip then GetFriendsCallingStore(false).getHasCall else signal

	return useSignalState(v5)
end

return useIsCallPipShown
