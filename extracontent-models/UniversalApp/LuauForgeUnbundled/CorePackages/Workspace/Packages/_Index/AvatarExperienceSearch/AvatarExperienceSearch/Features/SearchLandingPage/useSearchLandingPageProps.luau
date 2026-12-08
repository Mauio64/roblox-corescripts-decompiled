local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")

local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Dash")
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/RobloxAppEnums").DeviceOrientationMode
local IxpUtils = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/IxpUtils")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceCommon")

local debounce = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/debounce")
local normalizeKeyword = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/normalizeKeyword")
local RecentSearchTermsAppStorage = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/RecentSearchTermsAppStorage")

local Counter = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Enums/Counter")
local Stat = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Enums/Stat")
local SuggestedItemTypeEnum = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Enums/SuggestedItemTypeEnum")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SuggestedItemList")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SuggestedItem")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/SearchLandingPage/SearchLandingPage")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Store/Types")

local useRecentlyViewedSearchItemsWidgetProps = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/RecentlyViewedSearchItemsWidget/useRecentlyViewedSearchItemsWidgetProps")

local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Style").useDesignTokens

local GetFIntAXMaxAutocompleteSearchTextLen = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Flags/GetFIntAXMaxAutocompleteSearchTextLen")
local FFlagAXHideSearchTrendingChipsInAutocomplete = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Flags/FFlagAXHideSearchTrendingChipsInAutocomplete")
local axRecentlyViewedSearchItemsIXPTest = AvatarExperienceCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local fFlagAXSearchAndCancelLogging = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceFlags").FFlagAXSearchAndCancelLogging
local fFlagAXUnifiedAutocompleteEndpoint = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceFlags").FFlagAXUnifiedAutocompleteEndpoint
local getAutocompleteQueryKey = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/getAutocompleteQueryKey")
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceAnalytics")
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local unifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local unifiedLoggingElementNameEnums = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums
local unifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceNavigation").Enums.UnifiedLoggingSurface

local function getRecentSearchTerms(state)
	local termsForQuery = RecentSearchTermsAppStorage.findTermsForQuery(state)
	local recentSearchTerms = {}

	for k, v5 in termsForQuery do
		table.insert(recentSearchTerms, { text = v5, type = SuggestedItemTypeEnum.Recent })
	end

	return recentSearchTerms
end

local function getAutocompleteTermsForQueryFromState(p2, p3)
	local v5 = if fFlagAXUnifiedAutocompleteEndpoint then getAutocompleteQueryKey(p2) or "" else normalizeKeyword(p2)
	local v6 = p3[v5]
	local searchQueries = {}

	if v6 and v6.entries then
		for k, entry in v6.entries do
			table.insert(searchQueries, entry.searchQuery)
		end
	end

	return searchQueries
end

local function getAutocompleteTerms(state, autocompleteState)
	local termsForQuery = RecentSearchTermsAppStorage.findTermsForQuery(state)
	local set = {}

	for k, v5 in termsForQuery do
		set[v5:lower()] = true
	end

	local autocompleteTermsForQueryFromState = getAutocompleteTermsForQueryFromState(
		state,
		autocompleteState
	)
	local autocompleteTerms = {}

	for k, v5 in autocompleteTermsForQueryFromState do
		if not set[v5:lower()] then
			table.insert(autocompleteTerms, { text = v5, type = SuggestedItemTypeEnum.Autocomplete })
		end
	end

	return autocompleteTerms
end

local v5 = debounce(function(p2, callback)
	if callback then
		callback(p2)
	end
end, 0.1)

local function useSearchLandingPageProps(data)
	local v6 = useDesignTokens()

	local state, setState = React.useState(RecentSearchTermsAppStorage.getTerms())
	local state2, setState2 = React.useState("")

	local ref = React.useRef(os.clock())
	local v7

	if axRecentlyViewedSearchItemsIXPTest.isEnabled() then
		v7 = IxpUtils.readTestVariable(axRecentlyViewedSearchItemsIXPTest.EnabledForUser)
	else
		v7 = nil
	end

	local v8 = React.useCallback(function(value): boolean
		if not fFlagAXUnifiedAutocompleteEndpoint then
			value = value:lower()
		end

		local v9 = data.autocompleteState and data.autocompleteState[value]

		if v9 and v9.expirationTime then
			return tick() < v9.expirationTime
		end

		return false
	end, { data.autocompleteState })

	local v9 = React.useCallback(function(p2)
		local searchUuid = data.createSearchUuid()
		local v10 = { searchKeyword = p2, isKeywordSuggestionEnabled = true }

		data.setSearchType(searchUuid)
		data.setSearchParameters(searchUuid, v10)

		if data.deviceOrientation == deviceOrientationMode.Portrait then
			data.setFullView()
		end

		data.navigateToSearch(searchUuid, v10)
	end, {
		data.createSearchUuid,
		data.setSearchType,
		data.setSearchParameters,
		data.setFullView,
		data.deviceOrientation,
		data.navigateToSearch
	})

	local v10 = React.useCallback(function(p2, p3)
		if data.sendCounter then
			data.sendCounter(Counter.SearchRecentTermRemoved)

			if p3 then
				local v11 = Counter.SearchRecentTermRemovedPosPrefix .. p3
				data.sendCounter(v11)
			end
		end

		setState(RecentSearchTermsAppStorage.removeTerm(p2))
	end, { data.searchBarRef, data.sendCounter })

	local v11 = React.useCallback(function(p2)
		setState2(p2)

		if data.searchTelemetry then
			data.searchTelemetry.updateQuery(p2)
		end

		local v12 = if fFlagAXUnifiedAutocompleteEndpoint then getAutocompleteQueryKey(p2) else normalizeKeyword(p2, true)

		if not v12 or v12 == "" or #v12 > GetFIntAXMaxAutocompleteSearchTextLen() or v8(v12) then
			return
		end

		v5(v12, data.fetchAutocompleteSuggestions)
	end, {
		data.autocompleteState,
		data.fetchAutocompleteSuggestions,
		v8,
		data.searchTelemetry
	})

	local v12 = React.useCallback(function(p2)
		if p2 and Dash.trim(p2) ~= "" then
			if data.sendCounter then
				data.sendCounter(Counter.SearchSubmit)
				local v13 = (os.clock() - ref.current) * 1000

				if data.sendStats then
					data.sendStats(Stat.SearchTimeToSearchMs, v13)
				end
			end

			RecentSearchTermsAppStorage.addTerm(p2)
			v9(p2)
		elseif data.sendCounter then
			data.sendCounter(Counter.SearchSubmitNoQuery)
		end
	end, { v9, data.sendCounter })

	local v13 = React.useCallback(function()
		if fFlagAXSearchAndCancelLogging then
			sendUnifiedEventLog({
				action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
				elementName = unifiedLoggingElementNameEnums.SEARCH_LANDING_CANCEL_BUTTON,
				surface = unifiedLoggingSurface.SEARCH_LANDING_PAGE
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

	local v14 = React.useCallback(function(p2)
		setState2("")

		if data.searchTelemetry then
			data.searchTelemetry.sendClearEvent(p2)
		end

		if data.sendCounter then
			data.sendCounter(Counter.SearchClear)
		end
	end, { data.sendCounter, data.searchTelemetry })

	local v15 = React.useCallback(function(p2, p3, p4)
		if data.sendCounter then
			local v16 = if p3 == SuggestedItemTypeEnum.Recent then Counter.SearchRecentTermSelected else Counter.SearchAutocompleteTermSelected
			data.sendCounter(v16)

			if p3 == SuggestedItemTypeEnum.Recent and state2 == "" or state2 == nil then
				data.sendCounter(Counter.SearchRecentTermSelectedNoQuery)
			end

			local v17 = Counter.SearchSuggestedTermSelectedPosPrefix .. p4
			data.sendCounter(v17)
		end

		if data.searchTelemetry and p3 == SuggestedItemTypeEnum.Autocomplete then
			data.searchTelemetry.sendAutocompleteTermClickedEvent(state2, p2)
		end

		v12(p2)
	end, { v12, data.sendCounter, state2, data.searchTelemetry })

	local v16 = React.useMemo(function()
		local recentSearchTerms = getRecentSearchTerms(state2)
		local v17 = not data.autocompleteState and {}
			or getAutocompleteTerms(state2, data.autocompleteState)

		local result = {}

		for k, recentSearchTerm in recentSearchTerms do
			table.insert(result, recentSearchTerm)
		end

		for k, v18 in v17 do
			table.insert(result, v18)
		end

		for k, v18 in result do
			function v18.onActivate()
				v15(v18.text, v18.type, k)
			end

			if v18.type == SuggestedItemTypeEnum.Recent then
				function v18.onRemove()
					v10(v18.text, k)
				end
			end
		end

		if axRecentlyViewedSearchItemsIXPTest.isEnabled() and v7 and state2 == "" then
			return Dash.slice(result, 1, 5)
		end

		return result
	end, { state2, state, data.autocompleteState, v15, v10 })

	local v17 = #v16 == 0 and state2 == ""

	local v18 = nil

	if axRecentlyViewedSearchItemsIXPTest.isEnabled() then
		IxpUtils.logExperimentExposure(axRecentlyViewedSearchItemsIXPTest)

		if v7 then
			v18 = useRecentlyViewedSearchItemsWidgetProps({
				fetchSearchRecentlyViewed = data.fetchSearchRecentlyViewed,
				toggleTryOn = data.toggleTryOn,
				catalogAnalytics = data.catalogAnalytics
			})

			v17 = v17 and #v18.items == 0
		end
	end

	local v19 = if axRecentlyViewedSearchItemsIXPTest.isEnabled() then state2 ~= "" else nil

	if FFlagAXHideSearchTrendingChipsInAutocomplete then
		v19 = state2 ~= ""
	end

	local v21 = {
		top = data.statusBarHeight or 0,
		left = 0,
		right = 0
	}
	local v22 = if not axRecentlyViewedSearchItemsIXPTest.isEnabled() then v6.Size.Size_300 else nil
	v21.left = v22
	local v23 = if not axRecentlyViewedSearchItemsIXPTest.isEnabled() then v6.Size.Size_300 else nil
	v21.right = v23
	local v20 = {
		padding = v21,
		onCancelSearch = v13,
		onChangeSearchQuery = v11,
		onSubmitSearch = v12,
		onClearSearch = v14,
		shouldShowEmptyState = v17,
		hasQuery = v19,
		searchBarRef = data.searchBarRef,
		firstSuggestedItemRef = data.firstSuggestedItemRef,
		suggestedSearchTerms = v16,
		recentlyViewedItems = 0
	}

	local v24 = if axRecentlyViewedSearchItemsIXPTest.isEnabled() and v18 then v18.items else nil
	v20.recentlyViewedItems = v24
	return v20
end

return useSearchLandingPageProps
