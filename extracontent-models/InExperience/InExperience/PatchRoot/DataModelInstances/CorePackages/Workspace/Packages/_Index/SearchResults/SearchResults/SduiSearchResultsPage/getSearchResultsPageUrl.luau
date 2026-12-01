local parent = script:FindFirstAncestor("SearchResults").Parent

local Http = require(parent.Http)
local Url = Http.Url
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local DiscoveryUtils = require(parent.DiscoveryUtils)
local AddSystemInfoToArgs = DiscoveryUtils.AddSystemInfoToArgs

local v = urlBuilder.new({ base = Url.APIS_URL, path = "search-api/v1/search-results-page-stream" })

local function getSearchResultsPageUrl(searchQuery: string, sessionId: string, globalSessionId: string)
	local v2 = {
		searchQuery = searchQuery,
		sessionId = sessionId,
		globalSessionId = globalSessionId
	}

	AddSystemInfoToArgs(v2)

	return urlBuilder.addQueryString(v(), v2)
end

return getSearchResultsPageUrl
