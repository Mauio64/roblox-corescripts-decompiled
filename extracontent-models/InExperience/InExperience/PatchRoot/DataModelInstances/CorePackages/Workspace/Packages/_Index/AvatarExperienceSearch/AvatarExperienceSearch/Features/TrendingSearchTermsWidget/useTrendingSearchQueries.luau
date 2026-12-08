local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local AXCommon = require(parent.AXCommon)
local SignalsReact = require(parent.SignalsReact)

local GetTrendingSearchQueriesStore = require(AvatarExperienceSearch.Stores.GetTrendingSearchQueriesStore)

local useNetworking = AXCommon.Hooks.useNetworking
local useSignalState = SignalsReact.useSignalState

local function useTrendingSearchQueries()
	local v = useNetworking()
	local trendingSearchQueriesStore = GetTrendingSearchQueriesStore(false)

	React.useEffect(function()
		return trendingSearchQueriesStore.fetchQueriesIfNeeded(v)
	end, { v, trendingSearchQueriesStore })

	return useSignalState(trendingSearchQueriesStore.getQueries)
end

return useTrendingSearchQueries
