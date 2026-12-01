local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local FFlagFriendsCallingCallPip = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local isCallPipShown = require(FriendsCalling.Utils.isCallPipShown)

local useSignalState = SignalsReact.useSignalState

local signal = Signals.createSignal(nil)

local function useIsCallPipShown()
	local v

	if FFlagFriendsCallingCallPip then
		v = GetFriendsCallingStore(false).getCall
	else
		v = signal
	end

	return (useSignalState((React.useMemo(function()
		return Signals.createComputed(function(p)
			return isCallPipShown(v(p))
		end)
	end, { v }))))
end

return useIsCallPipShown
