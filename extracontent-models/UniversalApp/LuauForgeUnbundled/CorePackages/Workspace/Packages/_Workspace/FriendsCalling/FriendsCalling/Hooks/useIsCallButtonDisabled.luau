local useIsCallPipShown = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Hooks/useIsCallPipShown")

local function useIsCallButtonDisabled()
	return useIsCallPipShown()
end

return useIsCallButtonDisabled
