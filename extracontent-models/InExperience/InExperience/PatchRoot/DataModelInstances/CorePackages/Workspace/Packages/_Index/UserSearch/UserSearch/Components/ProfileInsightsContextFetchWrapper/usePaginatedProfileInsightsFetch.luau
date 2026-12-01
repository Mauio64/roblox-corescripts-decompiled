local UserSearch = script:FindFirstAncestor("UserSearch")
local parent = UserSearch.Parent

local React = require(parent.React)
local Dash = require(parent.Dash)
local useMatchSearchPagination = require(UserSearch.Utils.useMatchSearchPagination)

local ProfileInsights = require(parent.ProfileInsights)
local SignalsReact = require(parent.SignalsReact)

require(UserSearch.Common.LocalTypes)
require(parent.GraphQLServer)

local SharedFlags = require(parent.SharedFlags)
local FFlagPlayerSearchEnableOnlineFrequents = SharedFlags.FFlagPlayerSearchEnableOnlineFrequents
local SharedFlags2 = require(parent.SharedFlags)
local FFlagUserSearchClassmatesInsight = SharedFlags2.FFlagUserSearchClassmatesInsight

local function fn(p)
	return Dash.reduce(p, function(p2, p3)
		p2[p3.targetUserId] = p3
		return p2
	end, {})
end

local function fn2(searchKeyword: string) -- 1 equivalent call inferred from this helper
	return "PROFILE_INSIGHTS_SEARCH_PAGE_ID" .. ":" .. searchKeyword
end

return function(data)
	local users = data.users or {}
	local v = useMatchSearchPagination({ users = users })

	local userIds = React.useMemo(function()
		return Dash.map(v, function(p)
			return p.id
		end)
	end, { v })

	local getProfileInsightsByPage = ProfileInsights.ProfileInsightsStore(false).getProfileInsightsByPage
	local v2 = {
		pageId = fn2(data.searchKeyword), -- inferred equivalent call
		userIds = userIds,
		rankingStrategy = 0,
		count = 0
	}
	local rankingStrategy

	if FFlagPlayerSearchEnableOnlineFrequents then
		rankingStrategy = data.rankingStrategy
	end

	v2.rankingStrategy = rankingStrategy
	v2.count = FFlagUserSearchClassmatesInsight
		and FFlagPlayerSearchEnableOnlineFrequents
		and data.rankingStrategy
		and 3
		or nil
	local profileInsightsByPage = getProfileInsightsByPage(v2)

	local v3 = SignalsReact.useSignalState(profileInsightsByPage(false).data.getProfileInsights)

	return (React.useMemo(function()
		return fn(v3)
	end, { v3 }))
end
