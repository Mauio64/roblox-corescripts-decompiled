local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

local useIsCallPipShown = require(FriendsCalling.Hooks.useIsCallPipShown)

local function useIsCallButtonDisabled()
	return useIsCallPipShown()
end

return useIsCallButtonDisabled
