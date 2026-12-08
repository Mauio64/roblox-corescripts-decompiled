local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local View = Foundation.View

local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local AvatarExperienceUIKit = require(parent.AvatarExperienceUIKit)
local WidgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader

local FlexLayout = require(AvatarExperienceSearch.Components.FlexLayout)
local SearchBar = require(AvatarExperienceSearch.Components.SearchBar)
local SearchEmptyState = require(AvatarExperienceSearch.Components.SearchEmptyState)
local SuggestedItemList = require(AvatarExperienceSearch.Components.SuggestedItemList)

local function mapTokens(p)
	return {
		backgroundColor = p.Color.Surface.Surface_0.Color3,
		backgroundTransparency = p.Color.Surface.Surface_0.Transparency,
		recentTermsPadding = p.Size.Size_400,
		recentTermsHeaderMargin = p.Size.Size_300,
		emptyStatePadding = p.Size.Size_1000
	}
end

local function InventorySearchLandingPageView(props)
	local v = useDesignTokens(mapTokens)

	local createElement = React.createElement
	local v2 = {
		BorderSizePixel = 0,
		BackgroundColor3 = v.backgroundColor,
		BackgroundTransparency = v.backgroundTransparency,
		Size = UDim2.fromScale(1, 1),
		AutomaticSize = Enum.AutomaticSize.XY,
		margin = 0,
		padding = props.padding,
		flexDirection = Enum.FillDirection.Vertical,
		reverse = true,
		rigidSlot = React.createElement(View, {
			tag = "size-full-0 auto-xy padding-medium",
			LayoutOrder = 0
		}, {
			SearchBar = React.createElement(SearchBar, {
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
		}),
		flexSlot = 0
	}
	local flexSlot

	if #props.recentTerms > 0 then
		local createElement2 = React.createElement
		local children = {
			Size = UDim2.fromScale(1, 1),
			AutomaticSize = Enum.AutomaticSize.None,
			margin = props.hasQuery and 0 or v.recentTermsHeaderMargin,
			padding = { left = v.recentTermsPadding, right = v.recentTermsPadding },
			flexDirection = Enum.FillDirection.Vertical,
			reverse = true,
			rigidSlot = 0,
			flexSlot = 0
		}

		local createElement3 = React.createElement
		local recentSearchesHeader

		if not props.hasQuery then
			recentSearchesHeader = React.createElement(WidgetHeader, {
				titleText = props.recentSearchesTitle
			})
		end

		children.rigidSlot = createElement3(View, { tag = "size-full-0 auto-y" }, {
			RecentSearchesHeader = recentSearchesHeader
		})

		children.flexSlot = React.createElement(SuggestedItemList, {
			items = props.recentTerms,
			firstSuggestedItemRef = props.firstRecentTermRef,
			nextSelectionUp = props.searchBarRef
		})
		flexSlot = createElement2(FlexLayout, children)
	elseif props.shouldShowEmptyState then
		flexSlot = React.createElement(View, {
			tag = "size-full-0 auto-xy",
			padding = {
				top = UDim.new(0, v.emptyStatePadding),
				left = UDim.new(0, v.emptyStatePadding),
				right = UDim.new(0, v.emptyStatePadding)
			}
		}, {
			SearchEmptyState = React.createElement(SearchEmptyState)
		})
	end

	v2.flexSlot = flexSlot
	return createElement(FlexLayout, v2)
end

return InventorySearchLandingPageView
