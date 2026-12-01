local SearchResults = script:FindFirstAncestor("SearchResults")
local parent = SearchResults.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore

local DiscoveryUtils = require(parent.DiscoveryUtils)
local AddSystemInfoToArgs = DiscoveryUtils.AddSystemInfoToArgs
local DiscoveryUtils2 = require(parent.DiscoveryUtils)
local getSearchViewportSize = DiscoveryUtils2.getSearchViewportSize
local getSearchResultsPageUrl = require(script.Parent.getSearchResultsPageUrl)
local getSearchResultsPageConfigKey = require(script.Parent.getSearchResultsPageConfigKey)

local FFlagSearchEmphasisViewportSdui = require(SearchResults.Flags.FFlagSearchEmphasisViewportSdui)

local v = nil

local function getViewportSnapshot(searchResultsPageConfigKey: string)
	if v == nil then
		v = setmetatable({}, { __mode = "k" })
	end

	local searchViewportSizesByData = v
	local data = getSduiApiStore().getData(searchResultsPageConfigKey)
	local v2 = searchViewportSizesByData[data]

	if v2 ~= nil then
		return v2
	end

	local searchViewportSize = getSearchViewportSize()

	if searchViewportSize ~= nil then
		searchViewportSizesByData[data] = searchViewportSize
	end

	return searchViewportSize
end

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiSearchClientTemplateCache = SharedFlags.FFlagSduiSearchClientTemplateCache
local FFlagSduiSearchGuidedPills = SharedFlags.FFlagSduiSearchGuidedPills
local SduiSearchGuidedPillScope = require(script.Parent.GuidedPill.SduiSearchGuidedPillScope)

local function buildPostBody(searchQuery: string, sessionId: string, globalSessionId: string, cachedRobloxComponentToTemplateId, vector2: Vector2?, p: string?)
	local postBody = {
		searchQuery = searchQuery,
		sessionId = sessionId,
		globalSessionId = globalSessionId,
		clientCapabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities():jsonEncode()
	}

	AddSystemInfoToArgs(postBody)

	if FFlagSearchEmphasisViewportSdui and vector2 ~= nil then
		postBody.viewportWidth = vector2.X
		postBody.viewportHeight = vector2.Y
	end

	if
		FFlagSduiSearchClientTemplateCache
		and cachedRobloxComponentToTemplateId ~= nil
		and next(cachedRobloxComponentToTemplateId) ~= nil
	then
		postBody.cachedRobloxComponentToTemplateId = cachedRobloxComponentToTemplateId
	end

	if not FFlagSduiSearchGuidedPills or p == nil then
		return postBody
	end

	local selectedOptionForRequest = SduiSearchGuidedPillScope.getSelectedOptionForRequest(p)

	if selectedOptionForRequest == nil then
		return postBody
	end

	local suggestionsForRequest = SduiSearchGuidedPillScope.getSuggestionsForRequest(p)

	if suggestionsForRequest == nil or not (#suggestionsForRequest > 0) then
		suggestionsForRequest = nil
	end

	postBody.guidedSearchContext = {
		selectedOption = selectedOptionForRequest,
		suggestions = suggestionsForRequest
	}

	return postBody
end

local function fetchSearchResultsPageIfNeeded(searchQuery: string, sessionId: string, globalSessionId: string, loadTimer, flag: boolean?)
	local v2

	if FFlagSduiSearchClientTemplateCache then
		v2 = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.SearchPage)
	end

	local searchResultsPageUrl = getSearchResultsPageUrl(searchQuery, sessionId, globalSessionId)
	local searchResultsPageConfigKey = getSearchResultsPageConfigKey(sessionId)
	local v3

	if FFlagSearchEmphasisViewportSdui then
		v3 = getViewportSnapshot(searchResultsPageConfigKey)
	else
		v3 = nil
	end

	local ServiceContractsProto = require(parent.ServiceContractsProto)
	local search_results_page = ServiceContractsProto.apppageplatform.search.search_results_page

	local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
	local v4 = {
		responseType = SduiResponseType.Protobuf,
		url = searchResultsPageUrl,
		surfaceKey = AppPage.SearchPage,
		configKey = searchResultsPageConfigKey,
		loadTimer = loadTimer,
		apiProto = search_results_page.GetSearchResultsPageResponse,
		enableTemplateCache = FFlagSduiSearchClientTemplateCache and true or nil,
		enableStreaming = true,
		mergeStrategy = SduiSharedUtilities.streamingFeedMergeStrategy,
		postConfig = 0,
		buildRefreshPostBody = 0
	}
	local postConfig = {
		contentType = SduiSharedUtilities.SduiApiStorePostConfigContentType.Json,
		body = 0
	}

	if not FFlagSduiSearchClientTemplateCache then
		v2 = nil
	end

	local v5

	if FFlagSduiSearchGuidedPills then
		v5 = searchResultsPageConfigKey
	end

	postConfig.body = buildPostBody(searchQuery, sessionId, globalSessionId, v2, v3, v5)
	v4.postConfig = postConfig

	v4.buildRefreshPostBody = FFlagSduiSearchGuidedPills and function()
		local v6

		if FFlagSduiSearchClientTemplateCache then
			v6 = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.SearchPage)
		end

		local v7 = v3

		if not v7 then
			if FFlagSearchEmphasisViewportSdui then
				v7 = getViewportSnapshot(searchResultsPageConfigKey)
			else
				v7 = nil
			end
		end

		return buildPostBody(searchQuery, sessionId, globalSessionId, v6, v7, searchResultsPageConfigKey)
	end or nil
	fetchIfNeeded(v4, flag)
end

return fetchSearchResultsPageIfNeeded
