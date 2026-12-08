local parent = script:FindFirstAncestor("SocialCarousel").Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local ProfileInsights = require(parent.DataHydration.ProfileInsights)
local ProfileInsightsStore = ProfileInsights.ProfileInsightsStore
local GameGetGameInfoStore = require(parent.DataHydration.GameGetGameInfoStore)

local function useFriendCoplayHistory(p: string, flag: boolean)
	local v = useSignalState(React.useMemo(function()
		return ProfileInsightsStore.get().GetProfileInsight(p, {
			rankingStrategy = "profile_info_boost",
			count = 3,
			skipFetch = not flag
		})
	end, { p, flag }).data)
	local hasCoplayHistory

	if v == nil then
		hasCoplayHistory = false
	else
		hasCoplayHistory = v.isOfflineFrequents == true or v.mostFrequentUniverseId ~= nil
	end

	local mostFrequentUniverseId

	if v then
		mostFrequentUniverseId = v.mostFrequentUniverseId
	else
		mostFrequentUniverseId = nil
	end

	React.useEffect(function()
		if flag and mostFrequentUniverseId ~= nil and mostFrequentUniverseId ~= "" then
			GameGetGameInfoStore(false).getAndFetchGameInfo(mostFrequentUniverseId)
		end
	end, { flag, mostFrequentUniverseId })

	return React.useMemo(function()
		return {
			hasCoplayHistory = hasCoplayHistory,
			mostFrequentUniverseId = mostFrequentUniverseId
		}
	end, { hasCoplayHistory, mostFrequentUniverseId })
end

return useFriendCoplayHistory
