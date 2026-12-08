local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local AvatarExperienceUIKit = require(parent.AvatarExperienceUIKit)
local WidgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader
local WidgetLayout = AvatarExperienceUIKit.WidgetComponents.WidgetLayout

local SuggestedItemList = require(AvatarExperienceSearch.Components.SuggestedItemList)

local v = { widgetTitle = "Feature.Avatar.Label.SearchLandingPage.Title.RecentSearches" }

local function RecentSearchTermsWidget(props)
	local v2 = useTokens()
	local v3 = useLocalization(v)

	local createElement = React.createElement
	local v4 = {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.fromScale(1, 1),
		LayoutOrder = props.LayoutOrder,
		padding = { left = UDim.new(0, v2.Size.Size_400), right = UDim.new(0, v2.Size.Size_400) },
		headerSlot = 0,
		contentSlot = 0
	}
	local headerSlot

	if not props.hasQuery then
		headerSlot = React.createElement(WidgetHeader, { titleText = v3.widgetTitle })
	end

	v4.headerSlot = headerSlot

	v4.contentSlot = React.createElement(SuggestedItemList, {
		items = props.items,
		firstSuggestedItemRef = props.firstSuggestedItemRef,
		disableScroll = true
	})
	return createElement(WidgetLayout, v4)
end

return RecentSearchTermsWidget
