local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local parent = InExperienceShop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local View = Foundation.View
local Text = Foundation.Text
local ScrollView = Foundation.ScrollView

local ItemRow = require(InExperienceShop.Components.ItemRow)
local Analytics = require(InExperienceShop.Analytics)
local shopPageType

if Analytics then
	shopPageType = Analytics.Constants.ShopPageType
else
	shopPageType = nil
end

local Constants = require(InExperienceShop.Analytics.Constants)
local ShopPageType = Constants.ShopPageType
local useShopImpressionsDetector = require(InExperienceShop.Hooks.useShopImpressionsDetector)

local Constants2 = require(InExperienceShop.Constants)
require(InExperienceShop.Types)

local v = string.format("Type at least %d characters to search", Constants2.SEARCH_MIN_LENGTH)

local v2 = { emptyText = "CommonUI.Messages.Response.NoResults" }

local function SearchResultsView(props)
	local v3 = useLocalization(v2)

	local v4 = useShopImpressionsDetector({
		pageType = not shopPageType and "" or shopPageType.Search,
		isPageActive = true,
		externalScrollSignal = nil
	})

	local onCanvasPositionChanged = React.useCallback(function(_)
		v4.onLayoutChange()
	end, { v4.onLayoutChange })

	local v5 = React.useMemo(function()
		if props.state ~= "results" then
			return {}
		end

		local children = {}

		for k, row in props.rows do
			local v5 = "Row" .. k
			local createElement = React.createElement
			local v6 = {
				items = row,
				columnCount = props.columnCount,
				rowIndex = k,
				onItemActivated = props.onItemActivated,
				shopPageType = 0,
				LayoutOrder = 0
			}
			local shopPageType2

			if ShopPageType then
				shopPageType2 = ShopPageType.Search
			end

			v6.shopPageType = shopPageType2
			v6.LayoutOrder = k
			children[v5] = createElement(ItemRow, v6)
		end

		return children
	end, { props.rows, props.columnCount, props.onItemActivated, props.state })
	local text

	if props.state == "hint" then
		text = v
	elseif props.state == "empty" then
		text = v3.emptyText
	end

	local createElement = React.createElement
	local v6 = {
		tag = "fill size-full-0",
		testId = "SearchResultsView",
		LayoutOrder = props.LayoutOrder
	}
	local scroll

	if text == nil then
		scroll = React.createElement(ScrollView, {
			Size = UDim2.fromScale(1, 1),
			onCanvasPositionChanged = onCanvasPositionChanged,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromScale(1, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				scrollBarVisibility = Foundation.Enums.Visibility.None
			}
		}, {
			Content = React.createElement(View, {
				tag = "col gap-medium size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium",
				ref = v4.gridRef,
				onAbsoluteSizeChanged = function(_)
					v4.onLayoutChange()
				end
			}, v5)
		})
	end

	local v7 = { Scroll = scroll, ImpressionsDetector = v4.impressionsDetector, Message = 0 }
	local message

	if text ~= nil then
		message = React.createElement(
			View,
			{
				tag = "col align-x-center align-y-center size-full padding-x-xlarge padding-y-xlarge",
				testId = "SearchResultsMessage"
			},
			{
				Label = React.createElement(Text, {
					tag = "auto-xy text-body-medium text-align-x-center content-default",
					Text = text
				})
			}
		)
	end

	v7.Message = message
	return createElement(View, v6, v7)
end

return SearchResultsView
