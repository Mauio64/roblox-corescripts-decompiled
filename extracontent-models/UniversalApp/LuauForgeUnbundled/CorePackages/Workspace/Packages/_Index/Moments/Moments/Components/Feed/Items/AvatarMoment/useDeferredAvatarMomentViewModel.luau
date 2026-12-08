local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local fFlagMomentsDeferAvatarPostsHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags").FFlagMomentsDeferAvatarPostsHydration

local function useDeferredAvatarMomentViewModel(p2)
	if fFlagMomentsDeferAvatarPostsHydration then
		return (SignalsReact.useSignalState(p2.deferred.getLoadResult))
	end

	return nil
end

return useDeferredAvatarMomentViewModel
