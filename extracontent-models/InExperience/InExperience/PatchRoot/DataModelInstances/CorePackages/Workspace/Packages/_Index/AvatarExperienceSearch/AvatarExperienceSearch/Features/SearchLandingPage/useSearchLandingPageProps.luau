local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent
local React = require(parent.React)

local Dash = require(parent.Dash)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local IxpUtils = require(parent.IxpUtils)
local AXCommon = require(parent.AXCommon)

local debounce = require(AvatarExperienceSearch.Utils.debounce)
local normalizeKeyword = require(AvatarExperienceSearch.Utils.normalizeKeyword)
local RecentSearchTermsAppStorage = require(AvatarExperienceSearch.Utils.RecentSearchTermsAppStorage)

local Counter = require(AvatarExperienceSearch.Enums.Counter)
local Stat = require(AvatarExperienceSearch.Enums.Stat)
local SuggestedItemTypeEnum = require(AvatarExperienceSearch.Enums.SuggestedItemTypeEnum)
require(AvatarExperienceSearch.Components.SuggestedItemList)
require(AvatarExperienceSearch.Components.SuggestedItem)
require(script.Parent.SearchLandingPage)
require(AvatarExperienceSearch.Store.Types)

local useRecentlyViewedSearchItemsWidgetProps = require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.useRecentlyViewedSearchItemsWidgetProps)

local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens

local GetFIntAXMaxAutocompleteSearchTextLen = require(AvatarExperienceSearch.Flags.GetFIntAXMaxAutocompleteSearchTextLen)
local FFlagAXHideSearchTrendingChipsInAutocomplete = require(AvatarExperienceSearch.Flags.FFlagAXHideSearchTrendingChipsInAutocomplete)
local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXSearchAndCancelLogging = AvatarExperienceFlags.FFlagAXSearchAndCancelLogging
local AvatarExperienceFlags2 = require(parent.AvatarExperienceFlags)
local FFlagAXUnifiedAutocompleteEndpoint = AvatarExperienceFlags2.FFlagAXUnifiedAutocompleteEndpoint
local getAutocompleteQueryKey = require(AvatarExperienceSearch.Utils.getAutocompleteQueryKey)
local AvatarExperienceAnalytics = require(parent.AvatarExperienceAnalytics)
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingElementNameEnums = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums
local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface

local function getRecentSearchTerms(state: string)
	local termsForQuery = RecentSearchTermsAppStorage.findTermsForQuery(state)
	local recentSearchTerms = {}

	for _, text in termsForQuery do
		table.insert(recentSearchTerms, { text = text, type = SuggestedItemTypeEnum.Recent })
	end

	return recentSearchTerms
end

local function getAutocompleteTermsForQueryFromState(p: string, p2)
	local v

	if FFlagAXUnifiedAutocompleteEndpoint then
		v = getAutocompleteQueryKey(p) or ""
	else
		v = normalizeKeyword(p)
	end

	local v2 = p2[v]
	local searchQueries = {}

	if v2 and v2.entries then
		for _, entry in v2.entries do
			table.insert(searchQueries, entry.searchQuery)
		end
	end

	return searchQueries
end

local function getAutocompleteTerms(state: string, autocompleteState)
	local termsForQuery = RecentSearchTermsAppStorage.findTermsForQuery(state)
	local set = {}

	for _, v in termsForQuery do
		set[v:lower()] = true
	end

	local autocompleteTermsForQueryFromState = getAutocompleteTermsForQueryFromState(state, autocompleteState)
	local autocompleteTerms = {}

	for _, text in autocompleteTermsForQueryFromState do
		if not set[text:lower()] then
			table.insert(autocompleteTerms, {
				text = text,
				type = SuggestedItemTypeEnum.Autocomplete
			})
		end
	end

	return autocompleteTerms
end

local v = debounce(function(p: string, callback)
	if callback then
		callback(p)
	end
end, 0.1)

local function useSearchLandingPageProps(data)
	local v2 = useDesignTokens()

	local state, setState = React.useState(RecentSearchTermsAppStorage.getTerms())
	local state2, setState2 = React.useState("")

	local ref = React.useRef(os.clock())
	local v3

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
		v3 = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledForUser)
	else
		v3 = nil
	end

	local v4 = React.useCallback(function(value: string): boolean
		if not FFlagAXUnifiedAutocompleteEndpoint then
			value = value:lower()
		end

		local v4 = data.autocompleteState and data.autocompleteState[value]

		if v4 and v4.expirationTime then
			return tick() < v4.expirationTime
		end

		return false
	end, { data.autocompleteState })

	local v5 = React.useCallback(function(searchKeyword: string)
		local searchUuid = data.createSearchUuid()
		local v5 = { searchKeyword = searchKeyword, isKeywordSuggestionEnabled = true }

		data.setSearchType(searchUuid)
		data.setSearchParameters(searchUuid, v5)

		if data.deviceOrientation == DeviceOrientationMode.Portrait then
			data.setFullView()
		end

		data.navigateToSearch(searchUuid, v5)
	end, {
		data.createSearchUuid,
		data.setSearchType,
		data.setSearchParameters,
		data.setFullView,
		data.deviceOrientation,
		data.navigateToSearch
	})

	local v6 = React.useCallback(function(p: string, p2: number?)
		if data.sendCounter then
			data.sendCounter(Counter.SearchRecentTermRemoved)

			if p2 then
				local v6 = Counter.SearchRecentTermRemovedPosPrefix .. p2
				data.sendCounter(v6)
			end
		end

		setState(RecentSearchTermsAppStorage.removeTerm(p))
	end, { data.searchBarRef, data.sendCounter })

	local onChangeSearchQuery = React.useCallback(function(p: string)
		setState2(p)

		if data.searchTelemetry then
			data.searchTelemetry.updateQuery(p)
		end

		local v7

		if FFlagAXUnifiedAutocompleteEndpoint then
			v7 = getAutocompleteQueryKey(p)
		else
			v7 = normalizeKeyword(p, true)
		end

		if not v7 or v7 == "" or #v7 > GetFIntAXMaxAutocompleteSearchTextLen() or v4(v7) then
			return
		end

		v(v7, data.fetchAutocompleteSuggestions)
	end, { data.autocompleteState, data.fetchAutocompleteSuggestions, v4, data.searchTelemetry })

	local onSubmitSearch = React.useCallback(function(p: string)
		if p and Dash.trim(p) ~= "" then
			if data.sendCounter then
				data.sendCounter(Counter.SearchSubmit)
				local v7 = (os.clock() - ref.current) * 1000

				if data.sendStats then
					data.sendStats(Stat.SearchTimeToSearchMs, v7)
				end
			end

			RecentSearchTermsAppStorage.addTerm(p)
			v5(p)
		elseif data.sendCounter then
			data.sendCounter(Counter.SearchSubmitNoQuery)
		end
	end, { v5, data.sendCounter })

	local onCancelSearch = React.useCallback(function()
		if FFlagAXSearchAndCancelLogging then
			sendUnifiedEventLog({
				action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
				elementName = UnifiedLoggingElementNameEnums.SEARCH_LANDING_CANCEL_BUTTON,
				surface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE
			})

			if data.sendCounter then
				data.sendCounter(Counter.SearchCancel)
			end

			if data.navigation then
				data.navigation.goBack()
			end
		else
			if data.sendCounter then
				data.sendCounter(Counter.SearchCancel)
			end

			if data.navigation then
				data.navigation.goBack()
			end
		end
	end, { data.navigation, data.sendCounter })

	local onClearSearch = React.useCallback(function(p: string)
		setState2("")

		if data.searchTelemetry then
			data.searchTelemetry.sendClearEvent(p)
		end

		if data.sendCounter then
			data.sendCounter(Counter.SearchClear)
		end
	end, { data.sendCounter, data.searchTelemetry })

	local v7 = React.useCallback(function(p: string, p2, p3: number)
		if data.sendCounter then
			local v7

			if p2 == SuggestedItemTypeEnum.Recent then
				v7 = Counter.SearchRecentTermSelected
			else
				v7 = Counter.SearchAutocompleteTermSelected
			end

			data.sendCounter(v7)

			if p2 == SuggestedItemTypeEnum.Recent and state2 == "" or state2 == nil then
				data.sendCounter(Counter.SearchRecentTermSelectedNoQuery)
			end

			local v8 = Counter.SearchSuggestedTermSelectedPosPrefix .. p3
			data.sendCounter(v8)
		end

		if data.searchTelemetry and p2 == SuggestedItemTypeEnum.Autocomplete then
			data.searchTelemetry.sendAutocompleteTermClickedEvent(state2, p)
		end

		onSubmitSearch(p)
	end, { onSubmitSearch, data.sendCounter, state2, data.searchTelemetry })

	local suggestedSearchTerms = React.useMemo(function()
		local recentSearchTerms = getRecentSearchTerms(state2)
		local v8 = not data.autocompleteState and {} or getAutocompleteTerms(state2, data.autocompleteState)

		local result = {}

		for _, recentSearchTerm in recentSearchTerms do
			table.insert(result, recentSearchTerm)
		end

		for _, v9 in v8 do
			table.insert(result, v9)
		end

		for k, v9 in result do
			function v9.onActivate()
				v7(v9.text, v9.type, k)
			end

			if v9.type == SuggestedItemTypeEnum.Recent then
				function v9.onRemove()
					v6(v9.text, k)
				end
			end
		end

		if AXRecentlyViewedSearchItemsIXPTest.isEnabled() and v3 and state2 == "" then
			return Dash.slice(result, 1, 5)
		end

		return result
	end, { state2, state, data.autocompleteState, v7, v6 })
	local shouldShowEmptyState

	if #suggestedSearchTerms == 0 then
		shouldShowEmptyState = state2 == ""
	else
		shouldShowEmptyState = false
	end

	local v8 = nil

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
		IxpUtils.logExperimentExposure(AXRecentlyViewedSearchItemsIXPTest)

		if v3 then
			v8 = useRecentlyViewedSearchItemsWidgetProps({
				fetchSearchRecentlyViewed = data.fetchSearchRecentlyViewed,
				toggleTryOn = data.toggleTryOn,
				catalogAnalytics = data.catalogAnalytics
			})

			shouldShowEmptyState = shouldShowEmptyState and #v8.items == 0
		end
	end

	local hasQuery

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
		hasQuery = state2 ~= ""
	end

	if FFlagAXHideSearchTrendingChipsInAutocomplete then
		hasQuery = state2 ~= ""
	end

	local padding = {
		top = data.statusBarHeight or 0,
		left = 0,
		right = 0
	}
	local left

	if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
		left = v2.Size.Size_300
	end

	padding.left = left
	local right

	if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
		right = v2.Size.Size_300
	end

	padding.right = right
	local v9 = {
		padding = padding,
		onCancelSearch = onCancelSearch,
		onChangeSearchQuery = onChangeSearchQuery,
		onSubmitSearch = onSubmitSearch,
		onClearSearch = onClearSearch,
		shouldShowEmptyState = shouldShowEmptyState,
		hasQuery = hasQuery,
		searchBarRef = data.searchBarRef,
		firstSuggestedItemRef = data.firstSuggestedItemRef,
		suggestedSearchTerms = suggestedSearchTerms,
		recentlyViewedItems = 0
	}
	local recentlyViewedItems

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() and v8 then
		recentlyViewedItems = v8.items
	end

	v9.recentlyViewedItems = recentlyViewedItems
	return v9
end

return useSearchLandingPageProps
