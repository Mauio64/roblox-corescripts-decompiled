local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local HttpClient = require(parent.HttpClient)
local UrlBuilder = require(parent.UrlBuilder)
local UrlBase = UrlBuilder.UrlBase
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildFTUXChipInfiniteScroll = SharedFlags.FFlagBuildFTUXChipInfiniteScroll

local decodeBuildSuggestionsResponse = require(script.Parent.decodeBuildSuggestionsResponse)
local getDefaultAuthHeaders = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local resolveAcpUrl = require(script.Parent.Parent.Env.resolveAcpUrl)
local withCsrfRetry = require(DataHydration.withCsrfRetry)

local function resolveBuildSuggestionsUrl() -- 1 equivalent call inferred from this helper
	local sitetestNumber = resolveAcpUrl.resolveCreatorAgentAcp().sitetestNumber

	if sitetestNumber == nil then
		return UrlBase.APIS .. "/creator-agents-service/v1/build/suggestions"
	end

	return `https://apis.sitetest{sitetestNumber}.robloxlabs.com/creator-agents-service/v1/build/suggestions`
end

local function requestBuildSuggestions(data)
	local getAuthHeaders = data.getAuthHeaders or getDefaultAuthHeaders
	local selected_chip = data.selectedChip ~= nil and { value = data.selectedChip } or nil

	local v = {
		method = "POST",
		url = data.url or resolveBuildSuggestionsUrl(), -- inferred equivalent call
		headers = getAuthHeaders(),
		body = 0,
		network = 0,
		analyticsKey = "cas.build-suggestions",
		decode = 0
	}
	local body = { prompt = data.prompt, selected_chip = selected_chip, seed = 0, cursor = 0 }
	local seed

	if FFlagBuildFTUXChipInfiniteScroll then
		seed = data.seed
	end

	body.seed = seed
	local cursor

	if FFlagBuildFTUXChipInfiniteScroll then
		cursor = data.cursor
	end

	body.cursor = cursor
	v.body = body

	v.network = data.network or withCsrfRetry(HttpClient.createRequestInternalNetwork())

	v.decode = decodeBuildSuggestionsResponse

	return HttpClient.fetch(v)
end

return requestBuildSuggestions
