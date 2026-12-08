local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")
local view = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Foundation").View

local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Style").useDesignTokens
local widgetHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceUIKit").WidgetComponents.WidgetHeader

local FlexLayout = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/FlexLayout")
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SearchBar")
local module4 = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SearchEmptyState")
local SuggestedItemList = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SuggestedItemList")

local function mapTokens(p2)
	return {
		backgroundColor = p2.Color.Surface.Surface_0.Color3,
		backgroundTransparency = p2.Color.Surface.Surface_0.Transparency,
		recentTermsPadding = p2.Size.Size_400,
		recentTermsHeaderMargin = p2.Size.Size_300,
		emptyStatePadding = p2.Size.Size_1000
	}
end

local function InventorySearchLandingPageView(props)
	local v5 = useDesignTokens(mapTokens)

	local createElement = React.createElement
	local v7 = {
		BorderSizePixel = 0,
		BackgroundColor3 = v5.backgroundColor,
		BackgroundTransparency = v5.backgroundTransparency,
		Size = UDim2.fromScale(1, 1),
		AutomaticSize = Enum.AutomaticSize.XY,
		margin = 0,
		padding = props.padding,
		flexDirection = Enum.FillDirection.Vertical,
		reverse = true,
		rigidSlot = React.createElement(
			view,
			{ tag = "size-full-0 auto-xy padding-medium", LayoutOrder = 0 },
			{
				SearchBar = React.createElement(module3, {
					text = props.initialQuery,
					placeholder = props.placeholder,
					showCancelButton = true,
					useTopBarInputBackground = true,
					autofocus = true,
					onCancel = props.onCancel,
					onClear = props.onClearQuery,
					onChange = props.onChangeQuery,
					onSubmit = props.onSubmitQuery,
					ref = props.searchBarRef,
					nextSelectionDown = props.firstRecentTermRef
				})
			}
		),
		flexSlot = 0
	}
	local v8

	if #props.recentTerms > 0 then
		local createElement2 = React.createElement
		local children = {
			Size = UDim2.fromScale(1, 1),
			AutomaticSize = Enum.AutomaticSize.None,
			margin = props.hasQuery and 0 or v5.recentTermsHeaderMargin,
			padding = { left = v5.recentTermsPadding, right = v5.recentTermsPadding },
			flexDirection = Enum.FillDirection.Vertical,
			reverse = true,
			rigidSlot = 0,
			flexSlot = 0
		}

		local createElement3 = React.createElement

		local v13 = if not props.hasQuery then React.createElement(widgetHeader, {
			titleText = props.recentSearchesTitle
		}) else nil
		children.rigidSlot = createElement3(view, { tag = "size-full-0 auto-y" }, {
			RecentSearchesHeader = v13
		})

		children.flexSlot = React.createElement(SuggestedItemList, {
			items = props.recentTerms,
			firstSuggestedItemRef = props.firstRecentTermRef,
			nextSelectionUp = props.searchBarRef
		})
		v8 = createElement2(FlexLayout, children)
	elseif props.shouldShowEmptyState then
		v8 = React.createElement(view, {
			tag = "size-full-0 auto-xy",
			padding = {
				top = UDim.new(0, v5.emptyStatePadding),
				left = UDim.new(0, v5.emptyStatePadding),
				right = UDim.new(0, v5.emptyStatePadding)
			}
		}, { SearchEmptyState = React.createElement(module4) })
	end

	v7.flexSlot = v8
	return createElement(FlexLayout, v7)
end

return InventorySearchLandingPageView
