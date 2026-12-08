local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local AXCommon = require(parent.AXCommon)
local IxpUtils = require(parent.IxpUtils)
local RoactGamepad = require(parent.RoactGamepad)
local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local CatalogItemCard = AXCommon.Components.CatalogItemCard.CatalogItemCard
local AvatarExperienceUIKit = require(parent.AvatarExperienceUIKit)
local ItemCardThumbnail = AvatarExperienceUIKit.ItemCardComponents.ItemCardThumbnail
local WidgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader
local WidgetLayout = AvatarExperienceUIKit.WidgetComponents.WidgetLayout

local Carousel = require(AvatarExperienceSearch.Components.Carousel.Carousel)
local SearchLandingPageWidgetEnum = require(AvatarExperienceSearch.Enums.SearchLandingPageWidgetEnum)
local getRbxThumbType = AXCommon.Utils.getRbxThumbType

require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.useRecentlyViewedSearchItemsWidgetProps)

local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local v = {
	widgetTitleSearchItems = "Feature.Avatar.Label.SearchLandingPage.Title.RecentlyViewedSearchItems",
	widgetTitleAllItems = "Feature.Avatar.Label.SearchLandingPage.Title.RecentlyViewedItems"
}

local function RecentlyViewedSearchItemsWidget(props)
	local v2 = useNavigation()
	local v3 = useTokens()
	local items = props.items or {}

	local v4 = useLocalization(v)
	local testVariable = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledSaveInCatalog)

	local v5 = props.itemWidth

	if props.itemsPerRow > 0 and #items > props.itemsPerRow then
		v5 = math.floor(v5 * 0.95)
	end

	local v6 = React.useCallback(function()
		local children = {}

		for k, item in items do
			local formatted = `RecentlyViewedSearchItemTile-{item.id}`
			local rbxThumbType = getRbxThumbType(item.itemType)
			local lowestPrice = item.lowestPrice or item.priceInRobux or nil

			if rbxThumbType == nil then
				continue
			end

			local createElement = React.createElement
			local v6 = {
				onActivated = item.onActivated,
				presentationSlot = React.createElement(
					RoactGamepad.Focusable.Frame,
					{
						Size = UDim2.fromScale(1, 1),
						ClipsDescendants = true,
						BackgroundTransparency = 1,
						BorderSizePixel = 0
					},
					{
						CornerRadius = React.createElement("UICorner", {
							CornerRadius = UDim.new(0, v3.Size.Size_600)
						}),
						Thumbnail = React.createElement(ItemCardThumbnail, {
							url = `rbxthumb://type={rbxThumbType}&id={item.id}&w=150&h=150`
						})
					}
				),
				priceLineContent = item.priceStatus and { type = "text", text = item.priceStatus } or lowestPrice and {
					type = "price",
					price = lowestPrice or 0
				} or nil,
				title = item.name,
				Size = UDim2.fromOffset(v5, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				ref = 0,
				nextSelectionDown = 0,
				nextSelectionUp = 0,
				LayoutOrder = 0
			}
			local ref

			if k == 1 then
				ref = props.firstSuggestedItemRef
			end

			v6.ref = ref
			v6.nextSelectionDown = props.nextSelectionDown
			v6.nextSelectionUp = props.nextSelectionUp
			v6.LayoutOrder = k
			children[formatted] = createElement(CatalogItemCard, v6)
		end

		return children
	end, { items, props.firstSuggestedItemRef, props.nextSelectionDown, props.nextSelectionUp, v5 })

	local createElement = React.createElement
	local children = {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.fromScale(1, 1),
		LayoutOrder = props.LayoutOrder,
		padding = { left = UDim.new(0, v3.Size.Size_400), right = UDim.new(0, v3.Size.Size_400) },
		headerSlot = 0,
		contentSlot = 0
	}

	local createElement2 = React.createElement
	local titleText

	if testVariable then
		titleText = v4.widgetTitleAllItems
	else
		titleText = v4.widgetTitleSearchItems
	end

	children.headerSlot = createElement2(WidgetHeader, {
		titleText = titleText,
		seeAllCallback = function()
			v2.navigate(AvatarScreen.SearchLandingFocusedWidgetPage, {
				widgetType = SearchLandingPageWidgetEnum.RecentlyViewedItems
			})
		end,
		NextSelectionDown = props.firstSuggestedItemRef,
		NextSelectionUp = props.nextSelectionUp
	})

	children.contentSlot = React.createElement(
		"Frame",
		{
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromScale(1, 0)
		},
		{
			UIPadding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, -v3.Size.Size_600),
				PaddingRight = UDim.new(0, -v3.Size.Size_600)
			}),
			RecentlyViewedSearchItemsWidgetContent = React.createElement(
				Carousel,
				{ itemPadding = v3.Size.Size_250, carouselMargin = v3.Size.Size_600 },
				(v6())
			)
		}
	)
	return createElement(WidgetLayout, children)
end

return RecentlyViewedSearchItemsWidget
