local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local FFlagFriendsCallingCallPip = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)

local useSignalState = SignalsReact.useSignalState

local signal = Signals.createSignal(false)

local function useIsCallPipShown()
	local v

	if FFlagFriendsCallingCallPip then
		v = GetFriendsCallingStore(false).getHasCall
	else
		v = signal
	end

	return useSignalState(v)
end

return useIsCallPipShown
