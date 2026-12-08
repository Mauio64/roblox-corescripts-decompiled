local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Localization").Hooks.useLocalization

local useTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Foundation").Hooks.useTokens
local AvatarExperienceUIKit = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceUIKit")
local widgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader
local widgetLayout = AvatarExperienceUIKit.WidgetComponents.WidgetLayout

local SuggestedItemList = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SuggestedItemList")

local v5 = {
	widgetTitle = "Feature.Avatar.Label.SearchLandingPage.Title.RecentSearches"
}

local function RecentSearchTermsWidget(props)
	local v6 = useTokens()
	local v7 = useLocalization(v5)

	local createElement = React.createElement
	local v9 = {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.fromScale(1, 1),
		LayoutOrder = props.LayoutOrder,
		padding = {
			left = UDim.new(0, v6.Size.Size_400),
			right = UDim.new(0, v6.Size.Size_400)
		},
		headerSlot = 0,
		contentSlot = 0
	}

	local v10 = if not props.hasQuery then React.createElement(widgetHeader, {
		titleText = v7.widgetTitle
	}) else nil
	v9.headerSlot = v10

	v9.contentSlot = React.createElement(SuggestedItemList, {
		items = props.items,
		firstSuggestedItemRef = props.firstSuggestedItemRef,
		disableScroll = true
	})
	return createElement(widgetLayout, v9)
end

return RecentSearchTermsWidget
