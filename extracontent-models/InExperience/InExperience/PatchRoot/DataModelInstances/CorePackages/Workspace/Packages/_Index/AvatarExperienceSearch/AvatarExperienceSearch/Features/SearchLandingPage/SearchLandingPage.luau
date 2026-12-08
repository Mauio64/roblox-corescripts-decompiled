local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)

local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local AXCommon = require(parent.AXCommon)
local Navigation = require(parent.Navigation)
local useNavigationFocus = Navigation.useNavigationFocus
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXAddSearchTrendingChips = AvatarExperienceFlags.FFlagAXAddSearchTrendingChips
local FFlagAXHideSearchTrendingChipsInAutocomplete = require(AvatarExperienceSearch.Flags.FFlagAXHideSearchTrendingChipsInAutocomplete)

local AvatarExperienceFlags2 = require(parent.AvatarExperienceFlags)
local FFlagAXUnifiedAutocompleteExposureLogging = AvatarExperienceFlags2.FFlagAXUnifiedAutocompleteExposureLogging

local FlexLayout = require(AvatarExperienceSearch.Components.FlexLayout)
local SearchBar = require(AvatarExperienceSearch.Components.SearchBar)
local SearchViewExposureLogger = require(AvatarExperienceSearch.Components.SearchViewExposureLogger)
local SuggestedItemList = require(AvatarExperienceSearch.Components.SuggestedItemList)
local SearchEmptyState = require(AvatarExperienceSearch.Components.SearchEmptyState)

local SearchLandingPageWidgets = require(AvatarExperienceSearch.Features.SearchLandingPageWidgets.SearchLandingPageWidgets)

local TrendingSearchTermsWidgetContainer = require(AvatarExperienceSearch.Features.TrendingSearchTermsWidget.TrendingSearchTermsWidgetContainer)

local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local function mapTokens(p)
	local v = {
		backgroundColor = p.Color.Surface.Surface_0.Color3,
		backgroundTransparency = p.Color.Surface.Surface_0.Transparency,
		itemListPadding = p.Size.Size_400,
		searchBarPadding = 0,
		emptyStatePadding = 0,
		spaceBetweenSearchAndList = 0
	}
	local searchBarPadding

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
		searchBarPadding = p.Size.Size_400
	else
		searchBarPadding = p.Size.Size_300
	end

	v.searchBarPadding = searchBarPadding

	v.emptyStatePadding = p.Size.Size_1000
	v.spaceBetweenSearchAndList = p.Size.Size_200
	return v
end

local function SearchLandingPage(props)
	local v = useDesignTokens(mapTokens)

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
		local v2 = useNavigationFocus()

		React.useEffect(function()
			if v2 and props.searchBarRef and props.searchBarRef.current then
				props.searchBarRef.current:CaptureFocus()
			end
		end, { v2 })
	end

	local v2 = #props.suggestedSearchTerms > 0

	local v3 = FFlagAXAddSearchTrendingChips

	if FFlagAXHideSearchTrendingChipsInAutocomplete then
		v3 = v3 and not props.hasQuery
	end

	local createElement = React.createElement
	local v4 = {
		BorderSizePixel = 0,
		BackgroundColor3 = v.backgroundColor,
		BackgroundTransparency = v.backgroundTransparency,
		Size = UDim2.fromScale(1, 1),
		AutomaticSize = Enum.AutomaticSize.XY,
		margin = 0,
		padding = props.padding,
		flexDirection = Enum.FillDirection.Vertical,
		reverse = true,
		rigidSlot = 0,
		flexSlot = 0
	}

	local createElement2 = React.createElement
	local v5 = {
		Size = UDim2.fromScale(1, 0),
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.XY,
		LayoutOrder = 0
	}

	local v6 = {
		SearchBarFramePadding = React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, v.searchBarPadding),
			PaddingBottom = UDim.new(0, v.searchBarPadding),
			PaddingLeft = UDim.new(0, v.searchBarPadding),
			PaddingRight = UDim.new(0, v.searchBarPadding)
		}),
		Layout = 0,
		SearchBar = 0,
		SearchViewExposureLogger = 0,
		TrendingSearchTermsWidget = 0
	}
	local layout

	if FFlagAXAddSearchTrendingChips then
		layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, v.spaceBetweenSearchAndList)
		})
	end

	v6.Layout = layout

	v6.SearchBar = React.createElement(SearchBar, {
		showCancelButton = true,
		autofocus = true,
		onCancel = props.onCancelSearch,
		onClear = props.onClearSearch,
		onChange = props.onChangeSearchQuery,
		onSubmit = props.onSubmitSearch,
		ref = props.searchBarRef,
		nextSelectionDown = props.firstSuggestedItemRef
	})
	local searchViewExposureLogger

	if FFlagAXUnifiedAutocompleteExposureLogging then
		searchViewExposureLogger = React.createElement(SearchViewExposureLogger)
	end

	v6.SearchViewExposureLogger = searchViewExposureLogger
	local trendingSearchTermsWidget

	if v3 then
		trendingSearchTermsWidget = React.createElement(TrendingSearchTermsWidgetContainer, {
			onSubmitSearch = props.onSubmitSearch,
			LayoutOrder = 1
		})
	end

	v6.TrendingSearchTermsWidget = trendingSearchTermsWidget
	v4.rigidSlot = createElement2("Frame", v5, v6)
	local flexSlot

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() or not v2 then
		if props.shouldShowEmptyState then
			flexSlot = React.createElement(
				"Frame",
				{
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.XY,
					Size = UDim2.fromScale(1, 0)
				},
				{
					EmptyStatePadding = React.createElement("UIPadding", {
						PaddingTop = UDim.new(0, v.emptyStatePadding),
						PaddingLeft = UDim.new(0, v.emptyStatePadding),
						PaddingRight = UDim.new(0, v.emptyStatePadding)
					}),
					SearchEmptyState = React.createElement(SearchEmptyState)
				}
			)
		elseif AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
			flexSlot = React.createElement(SearchLandingPageWidgets, {
				hasQuery = props.hasQuery,
				suggestedSearchTerms = props.suggestedSearchTerms,
				recentlyViewedItems = props.recentlyViewedItems,
				searchBarRef = props.searchBarRef,
				firstSuggestedItemRef = props.firstSuggestedItemRef
			})
		end
	else
		flexSlot = React.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromScale(1, 1),
			LayoutOrder = 1
		}, {
			Padding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, v.itemListPadding),
				PaddingRight = UDim.new(0, v.itemListPadding)
			}),
			SuggestedItemList = React.createElement(SuggestedItemList, {
				items = props.suggestedSearchTerms,
				firstSuggestedItemRef = props.firstSuggestedItemRef,
				nextSelectionUp = props.searchBarRef
			})
		})
	end

	v4.flexSlot = flexSlot
	return createElement(FlexLayout, v4)
end

return SearchLandingPage
