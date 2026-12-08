local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SignalsReact").useSignalState
local profileInsightsStore = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/DataHydration/ProfileInsights").ProfileInsightsStore
local GameGetGameInfoStore = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/DataHydration/GameGetGameInfoStore")

local function useFriendCoplayHistory(p2, p3)
	local v6 = useSignalState(React.useMemo(function()
		return profileInsightsStore.get().GetProfileInsight(p2, {
			rankingStrategy = "profile_info_boost",
			count = 3,
			skipFetch = not p3
		})
	end, { p2, p3 }).data)

	local v7 = not (v6 == nil) and (v6.isOfflineFrequents == true or v6.mostFrequentUniverseId ~= nil)
	local mostFrequentUniverseId = if v6 then v6.mostFrequentUniverseId else nil

	React.useEffect(function()
		if p3 and mostFrequentUniverseId ~= nil and mostFrequentUniverseId ~= "" then
			GameGetGameInfoStore(false).getAndFetchGameInfo(mostFrequentUniverseId)
		end
	end, { p3, mostFrequentUniverseId })

	return React.useMemo(function()
		return {
			hasCoplayHistory = v7,
			mostFrequentUniverseId = mostFrequentUniverseId
		}
	end, { v7, mostFrequentUniverseId })
end

return useFriendCoplayHistory
