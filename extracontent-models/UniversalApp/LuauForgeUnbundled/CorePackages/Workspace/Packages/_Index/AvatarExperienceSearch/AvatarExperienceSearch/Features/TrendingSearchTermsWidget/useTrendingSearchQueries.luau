local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceCommon")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/SignalsReact")

local module4 = require("@luauforge/bundled/edh")

local useNetworking = AvatarExperienceCommon.Hooks.useNetworking
local useSignalState = SignalsReact.useSignalState

local function useTrendingSearchQueries()
	local v5 = useNetworking()
	local v6 = module4(false)

	React.useEffect(function()
		return v6.fetchQueriesIfNeeded(v5)
	end, { v5, v6 })

	return useSignalState(v6.getQueries)
end

return useTrendingSearchQueries
