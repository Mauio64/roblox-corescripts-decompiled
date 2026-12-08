local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local CallEndedSnackbar = require(script.Parent.CallEndedSnackbar)
local getCallEndedMessage = require(script.Parent.getCallEndedMessage)

local useSignalState = SignalsReact.useSignalState

local function CallEndedSnackbarContainer(p)
	local friendsCallingStore = GetFriendsCallingStore(false)

	useSignalState(friendsCallingStore.getCallEndedReason)
	local callEndedReason = friendsCallingStore.getCallEndedReason(false)
	local v

	if callEndedReason == nil then
		v = nil
	else
		v = getCallEndedMessage(callEndedReason)
	end

	React.useEffect(function()
		if v == nil then
			return
		end

		local thread = task.delay(4, friendsCallingStore.clearCallEndedReason)
		return function()
			task.cancel(thread)
		end
	end, { v, friendsCallingStore })

	if v == nil or callEndedReason == nil then
		return nil
	end

	return React.createElement("ScreenGui", {
		DisplayOrder = p.displayOrder,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		[React.Tag] = "data-testid=friends-calling-call-ended-screen"
	}, {
		Snackbar = React.createElement(CallEndedSnackbar, { endReason = callEndedReason })
	})
end

return CallEndedSnackbarContainer
