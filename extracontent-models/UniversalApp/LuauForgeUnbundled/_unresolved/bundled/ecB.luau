local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/eay")
local module3 = require("@luauforge/bundled/ecC")
local useNavBarPlacement = module3.useNavBarPlacement
local useNavBarSize = module3.useNavBarSize
local placement = module3.Placement
local module4 = require("@luauforge/bundled/ecb")
local module5 = require("@luauforge/bundled/eaG")
local findAnalyticsField = module5.findAnalyticsField
local getSduiComponentWrapper = module5.getSduiComponentWrapper
local sduiBuilder = module5.SduiBuilder
local sduiErrors = module5.SduiErrors

local virtualizedFeed = require("@luauforge/bundled/eca").FeedComponents.VirtualizedFeed

local module6 = require("@luauforge/bundled/ecD")
local CATALOG_RESULTS_HORIZONTAL_MARGIN = module6.Constants.CATALOG_RESULTS_HORIZONTAL_MARGIN
local FLATLIST_CONFIGS = module6.Constants.FLATLIST_CONFIGS

local useAXAnimateScrollFrame = require("@luauforge/bundled/ebz").Components.AnimatedScrollingFrame.useAXAnimateScrollFrame

local module7 = require("@luauforge/bundled/eaE")
local fFlagSduiCatalogVirtualizedFeed = module7.FFlagSduiCatalogVirtualizedFeed
local fFlagAXScrollTelemetryIntegration2 = module7.FFlagAXScrollTelemetryIntegration2

local module8 = require("@luauforge/bundled/eaF")
local fFlagAXFixSduiCatalogRowJump = module8.FFlagAXFixSduiCatalogRowJump
local fFlagAXSharedImpressionRescan = module8.FFlagAXSharedImpressionRescan
local fFlagAXSduiFeedBackToTopAndNavClearance = module8.FFlagAXSduiFeedBackToTopAndNavClearance
local fFlagAXCategoryMenuVisualFixes = module8.FFlagAXCategoryMenuVisualFixes
local fFlagAXSduiFeedMaintainScrollOnSeeAll = module8.FFlagAXSduiFeedMaintainScrollOnSeeAll
local fFlagAXSduiFeedSkipScrollWithoutContent = module8.FFlagAXSduiFeedSkipScrollWithoutContent
local v5

if module8.FFlagAXSduiCatalogLegacyCategoryMenu then
	v5 = module.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, 10),
		BackgroundTransparency = 1
	})
else
	v5 = nil
end

local catalogSduiPageContext = module6.Sdui.CatalogSduiPageContext
local module9 = require("@luauforge/bundled/ecE")

local v6 = {}

local function SduiCatalogVirtualizedFeed(props)
	local analyticsContext = props.analyticsContext
	local sduiContext = props.sduiContext
	local feedItems = props.feedItems
	local debugName = props.debugName
	local v7

	if props.horizontalPadding then
		v7 = props.horizontalPadding
	else
		v7 = CATALOG_RESULTS_HORIZONTAL_MARGIN
	end

	local v8

	if fFlagAXSduiFeedBackToTopAndNavClearance then
		local v9 = useNavBarPlacement()
		local v10 = useNavBarSize()
		v8 = v9 ~= placement.Bottom and 0 or v10
	else
		v8 = 0
	end

	local v9 = module.useMemo(function()
		return module2.Signal.new()
	end, {})

	local ref = module.useRef(nil)
	local scrollPerformanceIntervalName

	if fFlagAXScrollTelemetryIntegration2 then
		local v10 = module.useContext(catalogSduiPageContext)

		if v10 then
			scrollPerformanceIntervalName = v10.scrollPerformanceIntervalName
		end
	end

	if fFlagAXSduiFeedMaintainScrollOnSeeAll then
		local v10 = module.useContext(catalogSduiPageContext)

		local scrollPositionRef = if v10 then v10.scrollPositionRef else nil
		local v12 = if v10 then v10.scrollRestoreRef else nil
		module9(ref, scrollPositionRef, v12)
	end

	if fFlagAXCategoryMenuVisualFixes then
		local state, setState = module.useState(nil)
		module.useLayoutEffect(function()
			local current = ref.current

			if current == nil then
				return
			end

			local nativeScrollRef = current:getNativeScrollRef()

			if nativeScrollRef ~= nil then
				setState(nativeScrollRef._nativeRef)
			end
		end, {})

		useAXAnimateScrollFrame(state)
	end

	local v10 = fFlagAXCategoryMenuVisualFixes and 0 or module4.Hooks.useTokens().Padding.Small

	local v11 = module.useContext(catalogSduiPageContext)
	local onScroll = if v11 then v11.onScroll else nil
	local requestImpressionsSignal = if v11 then v11.requestImpressionsSignal else nil

	local v12 = module.useCallback(function(p2)
		v9:fire()

		if onScroll then
			onScroll(p2)
			task.defer(function()
				if requestImpressionsSignal then
					requestImpressionsSignal:fire()
				end
			end)
		end
	end, { onScroll, requestImpressionsSignal })

	module.useEffect(function()
		if not requestImpressionsSignal then
			return
		end

		requestImpressionsSignal:fire()

		if fFlagAXSharedImpressionRescan then
			return
		end

		local flag = false
		local thread = nil
		local function scheduleNext()
			if flag then
				return
			end

			thread = task.delay(1, function()
				if flag then
					return
				end

				requestImpressionsSignal:fire()
				scheduleNext()
			end)
		end

		if not flag then
			thread = task.delay(1, function()
				if flag then
					return
				end

				requestImpressionsSignal:fire()
				scheduleNext()
			end)
		end

		return function()
			flag = true

			if thread then
				task.cancel(thread)
				thread = nil
			end
		end
	end, { requestImpressionsSignal })

	local v13 = nil
	local v14

	if fFlagAXFixSduiCatalogRowJump then
		local state, setState = module.useState(0)
		local ref2 = module.useRef(0)
		v14 = module.useCallback(function(current)
			if ref2.current == current then
				return
			end

			ref2.current = current
			setState(current)
		end, {})

		if state > 0 then
			v13 = math.max(0, state - v7 * 2)
		end
	end

	local function fn(p2)
		local item = p2.item
		local index = p2.index

		local v15 = findAnalyticsField("componentType", item.analyticsData or v6)
			or sduiBuilder.getComponentType(item, sduiContext)

		if not v15 then
			sduiContext.dependencies.logger.reportError(
				sduiErrors.SduiErrorType.NilComponentType,
				{
					componentType = "CatalogVirtualizedFeed",
					name = debugName,
					message = `Nil componentType in CatalogVirtualizedFeed at feedItem index {index}`
				},
				sduiContext.appPage
			)
			return nil
		end

		local sduiComponentWrapper = getSduiComponentWrapper(item)

		local v17 = if item.props and item.props.layoutOrder ~= nil then item.props.layoutOrder else index

		local createElement = module.createElement
		local v20 = {
			debugName = `catalogVirtualizedFeedItem{index}`,
			componentConfig = item,
			sduiContext = sduiContext,
			localAnalyticsData = {
				feedItemPosition = index,
				itemComponentType = v15,
				componentType = v15
			},
			extraLocalProps = {
				scrollViewPositionChangedSignal = v9,
				startRow = 1,
				layoutOrder = v17,
				feedRowWidth = if fFlagAXFixSduiCatalogRowJump then v13 else nil
			},
			parentAnalyticsContext = 0
		}

		local v21 = if not item.__isClientBinding then analyticsContext else nil
		v20.parentAnalyticsContext = v21
		return createElement(sduiComponentWrapper, v20)
	end

	local v17 = module.useCallback(fn, {
		feedItems,
		debugName,
		v9,
		sduiContext,
		analyticsContext,
		if fFlagAXFixSduiCatalogRowJump then v13 else nil
	})

	if feedItems == nil then
		return nil
	end

	local v18

	if fFlagAXSduiFeedBackToTopAndNavClearance then
		v18 = #feedItems > 0 and not props.isLoading
	else
		v18 = props.isEndOfList
	end

	local v19 = props.windowSize
	local v20 = props.initialNumToRender
	local v21 = props.maxToRenderPerBatch
	local v22 = props.updateCellsBatchingPeriod
	local v23 = props.scrollEventThrottle

	if fFlagSduiCatalogVirtualizedFeed then
		if v19 == nil then
			v19 = FLATLIST_CONFIGS.WINDOW_SIZE
		end

		if v20 == nil then
			v20 = FLATLIST_CONFIGS.INITIAL_NUM_TO_RENDER
		end

		if v21 == nil then
			v21 = FLATLIST_CONFIGS.MAX_TO_RENDER_PER_BATCH
		end

		if v22 == nil then
			v22 = FLATLIST_CONFIGS.UPDATE_CELLS_BATCHING_PERIOD
		end

		if v23 == nil then
			v23 = FLATLIST_CONFIGS.SCROLL_EVENT_THROTTLE
		end
	end

	local createElement = module.createElement
	local v25 = {
		data = feedItems,
		renderItem = v17,
		flatListRef = ref,
		skipScrollWithoutContent = fFlagAXSduiFeedSkipScrollWithoutContent and true or nil,
		scrollPerformanceIntervalName = nil,
		horizontalPadding = nil,
		verticalPadding = 0,
		ListHeaderComponent = 0,
		windowSize = 0,
		initialNumToRender = 0,
		maxToRenderPerBatch = 0,
		updateCellsBatchingPeriod = 0,
		scrollEventThrottle = 0,
		onScroll = 0,
		onContainerWidthChanged = 0,
		onEndReached = 0,
		onEndReachedThreshold = 0,
		isLoading = 0,
		isEndOfList = 0,
		scrollToTopLabel = 0,
		endOfListBottomPadding = 0,
		LayoutOrder = 0,
		Size = 0,
		backgroundColor = 0,
		backgroundTransparency = 0
	}

	if not fFlagAXScrollTelemetryIntegration2 then
		scrollPerformanceIntervalName = nil
	end

	v25.scrollPerformanceIntervalName = scrollPerformanceIntervalName

	v25.horizontalPadding = v7

	if props.verticalPadding ~= nil then
		v10 = props.verticalPadding
	end

	v25.verticalPadding = v10
	v25.ListHeaderComponent = v5
	v25.windowSize = v19
	v25.initialNumToRender = v20
	v25.maxToRenderPerBatch = v21
	v25.updateCellsBatchingPeriod = v22
	v25.scrollEventThrottle = v23

	v25.onScroll = v12
	v25.onContainerWidthChanged = v14
	v25.onEndReached = props.onScrollToEnd
	v25.onEndReachedThreshold = props.onEndReachedThreshold

	v25.isLoading = props.isLoading
	v25.isEndOfList = v18
	v25.scrollToTopLabel = props.scrollToTopLabel

	local v26 = if fFlagAXSduiFeedBackToTopAndNavClearance then math.max(props.endOfListBottomPadding or 0, v8) else props.endOfListBottomPadding
	v25.endOfListBottomPadding = v26

	v25.LayoutOrder = props.layoutOrder
	v25.Size = props.Size
	v25.backgroundColor = props.backgroundColor
	v25.backgroundTransparency = props.backgroundTransparency
	return createElement(virtualizedFeed, v25)
end

return module.memo(SduiCatalogVirtualizedFeed)
