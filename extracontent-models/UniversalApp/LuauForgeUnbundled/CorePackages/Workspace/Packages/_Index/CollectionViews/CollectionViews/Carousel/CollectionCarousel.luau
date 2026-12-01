local React = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Cryo")
local ArgCheck = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/ArgCheck")
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Style").useDesignTokens
local useTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Foundation").Hooks.useTokens
local fFlagSduiComponentsUseFoundationTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/SharedFlags").FFlagSduiComponentsUseFoundationTokens
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Responsive")
local useLastInput = Responsive.useLastInput
local usePreferredInput = Responsive.usePreferredInput
local useIsSpatial = Responsive.useIsSpatial
local t = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/t")
local validateProps = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/DiscoveryUtils").validateProps

local useCollectionSizeBindings = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/useCollectionSizeBindings")
local useScrollButtonHandlers = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/Carousel/useScrollButtonHandlers")
local useCarouselScrollingBinding = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/Carousel/useCarouselScrollingBinding")
local CollectionBackgroundMural = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/Carousel/CollectionBackgroundMural")
local module10 = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/CollectionHeader")
local ScrollingRowOfCollectionItems = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/Carousel/ScrollingRowOfCollectionItems")
local maybeForceDarkTheme = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/maybeForceDarkTheme")
local CarouselScrollButtons = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/Carousel/CarouselScrollButtons")

require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/CollectionViewTypes")
local useCollectionLayout = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/CollectionLayoutStore/useCollectionLayout")

local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/AppComposition").CompositionTags

local fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/SharedFlags").FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local strictInterface = t.strictInterface
local v5 = {
	testId = t.optional(t.string),
	Position = t.optional(t.UDim2),
	LayoutOrder = t.optional(t.number),
	containerRef = t.optional(t.union(t.table, t.callback)),
	scrollingFrameRef = t.optional(t.table),
	onScrollingFrameRefCallback = t.optional(t.callback),
	numColumns = t.optional(t.number),
	fractionalItemAmount = t.optional(t.number),
	items = t.table,
	renderItem = t.callback,
	getItemHeight = t.callback,
	columnGap = t.optional(t.number),
	sideMargin = t.optional(t.number),
	backgroundMuralUrl = t.optional(t.string),
	title = t.optional(t.union(t.string, t.callback)),
	subtitle = t.optional(t.string),
	tooltipInfoText = t.optional(t.string),
	onActivateInfoIcon = t.optional(t.callback),
	tooltipSupportsVR = t.optional(t.boolean),
	tooltipSupportsTenFootUi = t.optional(t.boolean),
	onActivateHeader = t.optional(t.callback),
	onActivateSubtitle = t.optional(t.callback),
	headerButtonText = t.optional(t.string),
	onViewableItemsChanged = t.optional(t.callback),
	onContainerSizeChanged = t.optional(t.callback),
	onChangeCanvasPosition = t.optional(t.callback),
	onReachedThresholdFromEnd = t.optional(t.union(t.callback, t.table)),
	thresholdFromEnd = t.optional(t.number),
	scrollingEnabledOverride = t.optional(t.boolean),
	shouldShowScrollButtonsOverride = t.optional(t.boolean),
	hideHeaderButton = t.optional(t.boolean),
	maxItemsToShow = t.optional(t.number),
	numItemsToRenderOffScreen = t.optional(t.number),
	onScrollButtonEnter = t.optional(t.callback),
	onScrollButtonLeave = t.optional(t.callback),
	AutomaticSize = t.optional(t.enum(Enum.AutomaticSize)),
	headerComponent = t.optional(t.table)
}
local v6 = if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then t.optional(t.table) else nil
v5.headerMenuItems = v6
v5.collectionItemSize = t.optional(t.string)
v5.enableHoverOverflow = t.optional(t.boolean)
v5.hideSubtitleChevron = t.optional(t.boolean)
local v7 = strictInterface(v5)

local v8 = { numColumns = 0, fractionalItemAmount = 0, columnGap = 0, sideMargin = 0 }

local function isScrollingEnabled(p2, p3)
	if p2 == nil then
		return true
	end

	return p2
end

local function areScrollButtonsEnabled(p2, p3, p4, p5, p6)
	if not p4 then
		return false
	end

	if p5 == nil then
		return p2 == Responsive.Input.Pointer or p6
	end

	return p5
end

local function CollectionCarousel(props)
	validateProps(v7, props)
	local joined = Cryo.Dictionary.join(v8, props)

	local sideMargin = joined.sideMargin
	local v9 = useCollectionLayout(props.collectionItemSize)
	local numColumns = props.numColumns or v9.itemsPerRow
	local columnGap = props.columnGap or v9.gutter
	local carouselPeek = props.collectionItemSize and (v9.carouselPeek or 0) or nil

	ArgCheck.assert(numColumns >= 1)
	ArgCheck.assert(sideMargin >= 0)
	ArgCheck.assert(joined.fractionalItemAmount >= 0)
	ArgCheck.assert(columnGap >= 0)

	local ref = React.useRef(nil)

	local v10 = React.useCallback(function(current)
		ref.current = current

		if joined.onScrollingFrameRefCallback then
			joined.onScrollingFrameRefCallback(current)
		end

		if joined.scrollingFrameRef then
			joined.scrollingFrameRef.current = current
		end
	end, { joined.onScrollingFrameRefCallback, joined.scrollingFrameRef })

	local v11 = useLastInput()
	local v12 = usePreferredInput()
	local v13 = useIsSpatial()

	local hideHeaderButton = joined.hideHeaderButton or v12 == Responsive.Input.Directional

	local scrollingEnabledOverride = joined.scrollingEnabledOverride
	local v14 = scrollingEnabledOverride == nil or scrollingEnabledOverride

	local v15 = math.min(joined.maxItemsToShow or #joined.items, #joined.items)

	if not v14 then
		v15 = math.min(numColumns, v15)
	end

	ArgCheck.assert(v15 >= 0)

	local v17, v18, v19, v20 = useCollectionSizeBindings(
		numColumns,
		columnGap,
		sideMargin,
		not (v14 and numColumns < v15) and 0 or joined.fractionalItemAmount,
		joined.getItemHeight,
		joined.onContainerSizeChanged,
		carouselPeek
	)

	local v21 = joined.shouldShowScrollButtonsOverride

	if v14 then
		if v21 == nil then
			v21 = v11 == Responsive.Input.Pointer or v13
		end
	else
		v21 = false
	end

	local v22, v23, v24, v25 = useScrollButtonHandlers(ref, v15, v21, numColumns, v17, columnGap, nil)

	local v26 = useCarouselScrollingBinding(ref, joined.enableHoverOverflow == true)
	local v27 = columnGap * 0.5
	local v28 = React.useMemo(function()
		if joined.enableHoverOverflow then
			return React.joinBindings({ v17, v26 }):map(function(list)
				local item = list[1]
				local item2 = list[2]
				return UDim2.new(1, item2 and 0 or -v27 * 2, 0, item.Y)
			end)
		end

		return nil
	end, { v17, v26, v27, joined.enableHoverOverflow })
	local v29 = React.useMemo(function()
		if joined.enableHoverOverflow then
			return v26:map(function(p2)
				return UDim2.new(0, p2 and 0 or v27, 0, 500)
			end)
		end

		return nil
	end, { v26, v27, joined.enableHoverOverflow })

	local v30 = if fFlagSduiComponentsUseFoundationTokens then useTokens() else useDesignTokens()
	local size_400 = v30.Size.Size_400
	local size_500 = v30.Size.Size_500

	local white_100 = v30.Color.Extended.White.White_100
	local v31 = joined.backgroundMuralUrl ~= nil
	local v32 = joined.title and joined.title ~= ""
	local element = React.createElement(ScrollingRowOfCollectionItems, {
		Position = v29,
		Size = v28,
		ScrollingEnabled = v14,
		onChangeCanvasPosition = joined.onChangeCanvasPosition,
		onScrollingFrameRefCallback = v10,
		itemSizeBinding = v17,
		items = joined.items,
		totalItemsOnCanvas = v15,
		numColumns = numColumns,
		columnGap = columnGap,
		renderItem = joined.renderItem,
		sideMargin = sideMargin,
		numItemsToRenderOffScreen = joined.numItemsToRenderOffScreen,
		onReachedThresholdFromEnd = joined.onReachedThresholdFromEnd,
		thresholdFromEnd = joined.thresholdFromEnd,
		onViewableItemsChanged = joined.onViewableItemsChanged,
		AutomaticSize = joined.AutomaticSize
	})

	local createElement = React.createElement
	local v34 = {
		["ref"] = joined.containerRef,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = joined.Position,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = joined.LayoutOrder
	}
	local tag = React.Tag
	local v35 = if joined.testId then `data-testid={joined.testId}` else nil
	v34[tag] = v35

	local v37 = if joined.backgroundMuralUrl then React.createElement(CollectionBackgroundMural, {
		backgroundMuralUrl = joined.backgroundMuralUrl,
		containerSizeBinding = v18,
		ZIndex = -1
	}) or nil else nil

	local createElement2 = React.createElement
	local v39 = {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		[React.Change.AbsoluteSize] = v19,
		ref = v20
	}

	local createElement3 = React.createElement
	local v42 = if joined.backgroundMuralUrl ~= nil then UDim.new(0, size_500) else nil

	local v43 = if sideMargin > 0 then UDim.new(0, sideMargin) else nil
	local v44 = if sideMargin > 0 then UDim.new(0, sideMargin) else nil
	local children = {
		UIPadding = createElement3("UIPadding", {
			PaddingTop = v42,
			PaddingLeft = v43,
			PaddingRight = v44
		}),
		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, not (v32 or joined.headerComponent) and 0 or size_400)
		}),
		CollectionHeader = 0,
		Items = 0
	}
	local v45

	if joined.headerComponent then
		v45 = joined.headerComponent
	else
		local createElement4 = React.createElement
		local v48 = {
			LayoutOrder = 1,
			title = joined.title,
			subtitle = joined.subtitle,
			tooltipInfoText = joined.tooltipInfoText,
			onActivateInfoIcon = joined.onActivateInfoIcon,
			tooltipSupportsVR = joined.tooltipSupportsVR,
			tooltipSupportsTenFootUi = joined.tooltipSupportsTenFootUi,
			hideButton = #joined.items < 1 or (hideHeaderButton or not v32),
			onActivate = joined.onActivateHeader,
			onActivateSubtitle = joined.onActivateSubtitle,
			buttonText = joined.headerButtonText,
			titleColor = if v31 then white_100 else nil,
			subtitleColor = 0,
			hideSubtitleChevron = 0,
			menuItems = 0
		}

		if not v31 then
			white_100 = nil
		end

		v48.subtitleColor = white_100
		v48.hideSubtitleChevron = joined.hideSubtitleChevron

		local v50 = if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then joined.headerMenuItems else nil
		v48.menuItems = v50
		v45 = maybeForceDarkTheme(createElement4(module10, v48), v31)
	end

	children.CollectionHeader = v45

	local createElement4 = React.createElement
	local v48

	if joined.enableHoverOverflow then
		v48 = v17:map(function(p2)
			return UDim2.new(1, 0, 0, p2.Y)
		end)
	else
		v48 = UDim2.new(1, 0, 0, 0)
	end

	local v49 = if not joined.enableHoverOverflow then Enum.AutomaticSize.Y else nil

	local tag2 = React.Tag
	local v50 = if joined.collectionItemSize and not joined.enableHoverOverflow then compositionTags.Utility.ClipAtMaxWidth else nil
	local v47 = {
		Size = v48,
		AutomaticSize = v49,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = 2,
		[tag2] = v50
	}
	local v52

	if joined.enableHoverOverflow then
		local createElement5 = React.createElement
		local v54 = {
			["Size"] = v26:map(function(p2)
				return UDim2.new(1, p2 and 0 or v27 * 2, 1, 1000)
			end),
			Position = v26:map(function(p2)
				return UDim2.new(0, p2 and 0 or -v27, 0, -500)
			end),
			BackgroundTransparency = 1
		}

		local tag3 = React.Tag
		local v55 = if joined.collectionItemSize then compositionTags.Utility.ClipAtMaxWidth else nil
		v54[tag3] = v55
		v52 = createElement5("Frame", v54, { ScrollingItems = element })
	end

	if joined.enableHoverOverflow then
		element = nil
	end

	local v53 = if v21 then React.createElement(CarouselScrollButtons, {
		handleScrollLeft = v22,
		handleScrollRight = v23,
		leftScrollingEnabled = v24,
		rightScrollingEnabled = v25,
		ZIndex = 10,
		Size = UDim2.new(1, 2 * sideMargin, 1, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		AnchorPoint = Vector2.new(0.5, 0),
		buttonOffsetFromEdge = v30.Size.Size_200,
		onScrollButtonEnter = joined.onScrollButtonEnter,
		onScrollButtonLeave = joined.onScrollButtonLeave
	}) else nil
	children.Items = createElement4("Frame", v47, {
		CarouselClip = v52,
		ScrollingItems = element,
		ScrollButtons = v53
	})
	return createElement("Frame", v34, {
		BackgroundMural = v37,
		CollectionContent = createElement2("Frame", v39, children)
	})
end

return (React.memo(CollectionCarousel))
