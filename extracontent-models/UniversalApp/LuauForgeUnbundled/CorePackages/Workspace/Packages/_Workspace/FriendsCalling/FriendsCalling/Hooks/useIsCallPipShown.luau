local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/SignalsReact")

local FFlagFriendsCallingCallPip = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingCallPip")
local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local isCallPipShown = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/isCallPipShown")

local useSignalState = SignalsReact.useSignalState

local signal = Signals.createSignal(nil)

local function useIsCallPipShown()
	local v5 = if FFlagFriendsCallingCallPip then GetFriendsCallingStore(false).getCall else signal

	return (useSignalState((React.useMemo(function()
		return Signals.createComputed(function(p2)
			return isCallPipShown(v5(p2))
		end)
	end, { v5 }))))
end

return useIsCallPipShown
