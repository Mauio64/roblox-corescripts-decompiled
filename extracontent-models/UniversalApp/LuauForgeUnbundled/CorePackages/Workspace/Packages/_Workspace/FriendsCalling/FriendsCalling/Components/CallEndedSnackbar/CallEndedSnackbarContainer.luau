local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/SignalsReact")

local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local CallEndedSnackbar = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallEndedSnackbar/CallEndedSnackbar")
local getCallEndedMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallEndedSnackbar/getCallEndedMessage")

local useSignalState = SignalsReact.useSignalState

local function CallEndedSnackbarContainer(p2)
	local v5 = GetFriendsCallingStore(false)

	useSignalState(v5.getCallEndedReason)
	local callEndedReason = v5.getCallEndedReason(false)
	local v6 = if callEndedReason ~= nil then getCallEndedMessage(callEndedReason) else nil

	React.useEffect(function()
		if v6 == nil then
			return
		end

		local thread = task.delay(4, v5.clearCallEndedReason)
		return function()
			task.cancel(thread)
		end
	end, { v6, v5 })

	if v6 == nil or callEndedReason == nil then
		return nil
	end

	return React.createElement("ScreenGui", {
		DisplayOrder = p2.displayOrder,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		[React.Tag] = "data-testid=friends-calling-call-ended-screen"
	}, {
		Snackbar = React.createElement(CallEndedSnackbar, { endReason = callEndedReason })
	})
end

return CallEndedSnackbarContainer
