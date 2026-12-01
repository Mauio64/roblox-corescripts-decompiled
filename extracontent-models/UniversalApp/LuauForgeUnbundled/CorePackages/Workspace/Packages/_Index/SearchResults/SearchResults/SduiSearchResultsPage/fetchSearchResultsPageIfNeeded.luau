local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/RobloxAppEnums").AppPage
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities")
local sduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore

local addSystemInfoToArgs = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/DiscoveryUtils").AddSystemInfoToArgs
local getSearchViewportSize = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/DiscoveryUtils").getSearchViewportSize
local getSearchResultsPageUrl = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/getSearchResultsPageUrl")
local getSearchResultsPageConfigKey = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/getSearchResultsPageConfigKey")

local FFlagSearchEmphasisViewportSdui = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/Flags/FFlagSearchEmphasisViewportSdui")

local v5 = nil

local function getViewportSnapshot(p2)
	if v5 == nil then
		v5 = setmetatable({}, { __mode = "k" })
	end

	local searchViewportSizesByData = v5
	local data = getSduiApiStore().getData(p2)
	local v6 = searchViewportSizesByData[data]

	if v6 ~= nil then
		return v6
	end

	local searchViewportSize = getSearchViewportSize()

	if searchViewportSize ~= nil then
		searchViewportSizesByData[data] = searchViewportSize
	end

	return searchViewportSize
end

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags")
local fFlagSduiSearchClientTemplateCache = SharedFlags.FFlagSduiSearchClientTemplateCache
local fFlagSduiSearchGuidedPills = SharedFlags.FFlagSduiSearchGuidedPills
local SduiSearchGuidedPillScope = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/GuidedPill/SduiSearchGuidedPillScope")

local function buildPostBody(p2, p3, p4, cachedRobloxComponentToTemplateId, p5, p6)
	local postBody = {
		searchQuery = p2,
		sessionId = p3,
		globalSessionId = p4,
		clientCapabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities():jsonEncode()
	}

	addSystemInfoToArgs(postBody)

	if FFlagSearchEmphasisViewportSdui and p5 ~= nil then
		postBody.viewportWidth = p5.X
		postBody.viewportHeight = p5.Y
	end

	if
		fFlagSduiSearchClientTemplateCache
		and cachedRobloxComponentToTemplateId ~= nil
		and next(cachedRobloxComponentToTemplateId) ~= nil
	then
		postBody.cachedRobloxComponentToTemplateId = cachedRobloxComponentToTemplateId
	end

	if not fFlagSduiSearchGuidedPills or p6 == nil then
		return postBody
	end

	local selectedOptionForRequest = SduiSearchGuidedPillScope.getSelectedOptionForRequest(p6)

	if selectedOptionForRequest == nil then
		return postBody
	end

	local suggestionsForRequest = SduiSearchGuidedPillScope.getSuggestionsForRequest(p6)

	if suggestionsForRequest == nil or not (#suggestionsForRequest > 0) then
		suggestionsForRequest = nil
	end

	postBody.guidedSearchContext = {
		selectedOption = selectedOptionForRequest,
		suggestions = suggestionsForRequest
	}

	return postBody
end

local function fetchSearchResultsPageIfNeeded(p2, p3, p4, p5, p6)
	local v6

	if fFlagSduiSearchClientTemplateCache then
		v6 = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(appPage.SearchPage)
	end

	local v7 = getSearchResultsPageUrl(p2, p3, p4)
	local v8 = getSearchResultsPageConfigKey(p3)

	local v9 = if FFlagSearchEmphasisViewportSdui then getViewportSnapshot(v8) else nil

	local search_results_page = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/ServiceContractsProto").apppageplatform.search.search_results_page

	local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
	local v10 = {
		responseType = sduiResponseType.Protobuf,
		url = v7,
		surfaceKey = appPage.SearchPage,
		configKey = v8,
		loadTimer = p5,
		apiProto = search_results_page.GetSearchResultsPageResponse,
		enableTemplateCache = fFlagSduiSearchClientTemplateCache and true or nil,
		enableStreaming = true,
		mergeStrategy = SduiSharedUtilities.streamingFeedMergeStrategy,
		postConfig = 0,
		buildRefreshPostBody = 0
	}
	local v11 = {
		contentType = SduiSharedUtilities.SduiApiStorePostConfigContentType.Json,
		body = 0
	}

	if not fFlagSduiSearchClientTemplateCache then
		v6 = nil
	end

	local v14 = if fFlagSduiSearchGuidedPills then v8 else nil
	v11.body = buildPostBody(p2, p3, p4, v6, v9, v14)
	v10.postConfig = v11

	v10.buildRefreshPostBody = fFlagSduiSearchGuidedPills and function()
		local v19

		if fFlagSduiSearchClientTemplateCache then
			v19 = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(appPage.SearchPage)
		end

		local v20 = v9

		if not v20 then
			v20 = if FFlagSearchEmphasisViewportSdui then getViewportSnapshot(v8) else nil
		end

		return buildPostBody(p2, p3, p4, v19, v20, v8)
	end or nil
	fetchIfNeeded(v10, p6)
end

return fetchSearchResultsPageIfNeeded
