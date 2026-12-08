local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local AXCommon = require(parent.AXCommon)
local UIBlox = require(parent.UIBlox)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local IxpUtils = require(parent.IxpUtils)

local GridMetrics = UIBlox.App.Grid.GridMetrics

require(AvatarExperienceSearch.Components.SuggestedItemList)
local RecentSearchTermsWidget = require(AvatarExperienceSearch.Features.RecentSearchTermsWidget.RecentSearchTermsWidget)

local RecentlyViewedSearchItemsWidget = require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.RecentlyViewedSearchItemsWidget)

require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.useRecentlyViewedSearchItemsWidgetProps)

local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local function SearchLandingPageWidgets(props)
	local v = useTokens()
	local state, setState = React.useState(0)

	local nextSelectionUp = React.useRef(nil)
	local firstSuggestedItemRef = React.useRef(nil)

	local v2 = React.useMemo(function()
		return GridMetrics.getSmallMetrics(math.max(state - v.Size.Size_400 * 2, 0), v.Size.Size_250)
	end, { state })

	local function fn(p)
		setState(p.AbsoluteSize.X)
	end

	local testVariable = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledForUser)
	local layoutOrder, layoutOrder2

	if testVariable and IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledTopVariant) then
		layoutOrder = 2
		layoutOrder2 = 1
	else
		layoutOrder = 1
		layoutOrder2 = 2
	end

	local createElement = React.createElement
	local v3 = {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		AutomaticCanvasSize = Enum.AutomaticSize.XY,
		CanvasSize = UDim2.fromScale(1, 1),
		Size = UDim2.fromScale(1, 1),
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		[React.Change.AbsoluteSize] = fn
	}
	local v4 = {
		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, v.Size.Size_600)
		}),
		UIPadding = React.createElement("UIPadding", {
			PaddingBottom = UDim.new(0, v.Size.Size_1200)
		}),
		RecentSearchTermsWidget = 0,
		RecentlyViewedSearchItemsWidget = 0
	}
	local recentSearchTermsWidget

	if #props.suggestedSearchTerms > 0 then
		local createElement2 = React.createElement
		local v5 = {
			hasQuery = props.hasQuery,
			items = props.suggestedSearchTerms,
			firstSuggestedItemRef = 0,
			searchBarRef = 0,
			LayoutOrder = 0
		}
		local firstSuggestedItemRef2

		if layoutOrder == 1 then
			firstSuggestedItemRef2 = props.firstSuggestedItemRef
		else
			firstSuggestedItemRef2 = nextSelectionUp
		end

		v5.firstSuggestedItemRef = firstSuggestedItemRef2

		v5.searchBarRef = props.searchBarRef
		v5.LayoutOrder = layoutOrder
		recentSearchTermsWidget = createElement2(RecentSearchTermsWidget, v5)
	end

	v4.RecentSearchTermsWidget = recentSearchTermsWidget
	local recentlyViewedSearchItemsWidget

	if testVariable and not props.hasQuery and props.recentlyViewedItems and #props.recentlyViewedItems > 0 then
		local createElement2 = React.createElement
		local v5 = {
			items = props.recentlyViewedItems,
			firstSuggestedItemRef = 0,
			nextSelectionDown = 0,
			nextSelectionUp = 0,
			itemWidth = 0,
			itemsPerRow = 0,
			LayoutOrder = 0
		}

		if layoutOrder2 == 1 then
			firstSuggestedItemRef = props.firstSuggestedItemRef
		end

		v5.firstSuggestedItemRef = firstSuggestedItemRef
		local nextSelectionDown

		if layoutOrder2 == 1 then
			nextSelectionDown = nextSelectionUp
		else
			nextSelectionDown = props.searchBarRef
		end

		v5.nextSelectionDown = nextSelectionDown

		if layoutOrder2 == 1 then
			nextSelectionUp = props.searchBarRef
		end

		v5.nextSelectionUp = nextSelectionUp

		v5.itemWidth = v2.itemWidth
		v5.itemsPerRow = v2.itemsPerRow
		v5.LayoutOrder = layoutOrder2
		recentlyViewedSearchItemsWidget = createElement2(RecentlyViewedSearchItemsWidget, v5)
	end

	v4.RecentlyViewedSearchItemsWidget = recentlyViewedSearchItemsWidget
	return createElement("ScrollingFrame", v3, v4)
end

return SearchLandingPageWidgets
