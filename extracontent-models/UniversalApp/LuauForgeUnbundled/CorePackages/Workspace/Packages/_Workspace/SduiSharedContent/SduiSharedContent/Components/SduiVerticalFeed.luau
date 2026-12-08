local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Foundation")
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useAnimateScrollViewToSelection = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/AppBlox").useAnimateScrollViewToSelection
local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/AppNavBar")
local useNavBarPlacement = AppNavBar.useNavBarPlacement
local useLastInputMode = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/FocusNavigationUtils").useLastInputMode
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Responsive")
local usePreferredInput = Responsive.usePreferredInput
local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/AppCommonLib")
local scrollMovementDirection = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/RobloxAppEnums").ScrollMovementDirection
require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiCompat")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiCoreSystem")
local DiscoveryTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/DiscoveryTypes")

local CollectionViews = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/CollectionViews")
local collectionLayoutStoreProvider = CollectionViews.CollectionLayoutStoreProvider
local collectionLayoutStoreContext = CollectionViews.CollectionLayoutStoreContext

local sduiPoolStore = SduiCoreSystem.SduiPoolStore

local SduiFeedContext = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/SduiFeedContext")
local SduiStickyHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/SduiStickyHeader")
local pullToRefreshSpinner = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/AppPageShell").PullToRefreshSpinner
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SignalsReact")
local tutils = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/tutils")
local useVerticalScrolledToEndThreshold = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/useVerticalScrolledToEndThreshold")
local useProgressiveRowCap = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/useProgressiveRowCap")
local useProgressiveItemCapOnScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/useProgressiveItemCapOnScroll")
local buildSduiFeedChildren = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/buildSduiFeedChildren")
local SduiFeedImpressionsDetector = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/SduiFeedImpressionsDetector")
local BackToTopButton = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedContent/Components/BackToTopButton")
local scrollDetector = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/ScrollTelemetry").ScrollDetector

local createScrollIntervalPerformanceTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/IntervalPerformanceTracker").createScrollIntervalPerformanceTracker
local viewportVideoAutoplaySync = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/VideoUtils").ViewportVideoAutoplaySync

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags")
local fFlagSduiOptionSelectorFeed = SharedFlags.FFlagSduiOptionSelectorFeed
local fFlagLuaAppSduiHomeFriendCarousel = SharedFlags.FFlagLuaAppSduiHomeFriendCarousel
local defineFastInt = game:DefineFastInt("SduiVerticalFeedScrollInitialNumRows", 4)
local defineFastInt2 = game:DefineFastInt("SduiVerticalFeedScrollLoadNumRows", 3)
local defineFastInt3 = game:DefineFastInt("SduiVerticalFeedScrollPreloadDistancePx", 2000)

local defineFastInt4 = game:DefineFastInt("SduiVerticalFeedScrollUnderfillDebounceMs", 50)
local defineFastFlag = game:DefineFastFlag("SduiEnableBackToTop", false)
local fFlagSduiPageCanvasCollectionLayout = SharedFlags.FFlagSduiPageCanvasCollectionLayout
local fFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local fFlagLuaAppSduiSuppressVideoDetectorDuringScroll = SharedFlags.FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
local fFlagAppPageShellScrollToTopFocus = SharedFlags.FFlagAppPageShellScrollToTopFocus
local fFlagSduiVerticalFeedScrollTelemetry = SharedFlags.FFlagSduiVerticalFeedScrollTelemetry
local fFlagSduiIndividualFeedItemSpacing = SharedFlags.FFlagSduiIndividualFeedItemSpacing
local fFlagSduiSamePoolFeedItemSpacing = SharedFlags.FFlagSduiSamePoolFeedItemSpacing

local signal = Signals.createSignal(nil)

local frozen = table.freeze({})

local function PoolStoreLayoutStoreWiring(p2): nil
	local v5 = React.useContext(collectionLayoutStoreContext)
	React.useEffect(function()
		if v5 == nil then
			return
		end

		local sduiPoolStore2 = sduiPoolStore.getSduiPoolStore(p2.configKey)
		sduiPoolStore2.setLayoutStore(v5)
		return function()
			sduiPoolStore2.setLayoutStore(nil)
		end
	end, { p2.configKey, v5 })
	return nil
end

local function getFeedItemRowCount(p2, p3)
	local numberOfRowsGetter = p2.numberOfRowsGetter

	if numberOfRowsGetter ~= nil then
		local v5 = numberOfRowsGetter(p3)

		if v5 > 0 then
			return v5
		end
	end

	return 1
end

local function useProgressiveRowCapWithScroll(list, initialNumToRender, progressiveFillRate, progressiveFillIntervalMs, progressiveFillOnScroll, scrollingFrameRef, ref, defineFastInt5)
	local v6, v7 = useProgressiveRowCap(
		list and #list or 0,
		initialNumToRender,
		progressiveFillRate,
		progressiveFillIntervalMs
	)

	local v8 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			signal(p2)

			if not progressiveFillOnScroll then
				return frozen
			end

			local result = table.create(list and #list or 0)

			if not list then
				return result
			end

			for k, item in list do
				local numberOfRowsGetter = item.numberOfRowsGetter
				local v9

				if numberOfRowsGetter == nil then
					v9 = 1
				else
					local v10 = numberOfRowsGetter(p2)
					v9 = not (v10 > 0) and 1 or v10
				end

				result[k] = v9
			end

			return result
		end, tutils.shallowEqual)
	end, { list, progressiveFillOnScroll })

	local v9 = SignalsReact.useSignalState(v8)

	if not progressiveFillOnScroll then
		scrollingFrameRef = nil
	end

	if not progressiveFillOnScroll then
		ref = nil
	end

	local v13, v14 = useProgressiveItemCapOnScroll(
		v9,
		defineFastInt,
		defineFastInt2,
		scrollingFrameRef,
		ref,
		defineFastInt3,
		defineFastInt5
	)

	if progressiveFillOnScroll then
		return math.min(v6, v13), v7 or v14
	end

	return v6, v7
end

local function SduiVerticalFeed(props)
	local analyticsContext = props.analyticsContext
	local sduiContext = props.sduiContext
	local videoPlaybackContext = sduiContext.videoPlaybackContext
	local feedItems = if fFlagSduiOptionSelectorFeed then props.feedItems else nil
	local loadingFeedItems = if fFlagSduiOptionSelectorFeed then props.loadingFeedItems else nil
	local v5 = loadingFeedItems or props.feedItems
	local debugName = props.debugName
	local contentTag = props.contentTag or props.defaultContentTag
	local v6 = not (contentTag == nil) and contentTag ~= ""

	local v7 = useTokens()

	local v8 = not (props.stickyItems == nil) and #props.stickyItems > 0
	local v9 = props.onRefresh ~= nil
	local stickyContentTag = props.stickyContentTag or props.defaultStickyContentTag
	local stickyBackgroundStyle = props.stickyBackgroundStyle or v7.Color.Surface.Surface_0

	local stickyPaddingTop = props.stickyPaddingTop or v7.Gap.Medium
	local stickyPaddingBottom = props.stickyPaddingBottom or v7.Gap.Medium
	local gapBetweenStickyItems = props.gapBetweenStickyItems or v7.Gap.Medium
	local gapAfterStickyItems = props.gapAfterStickyItems or v7.Gap.Medium
	local v10 = useNavBarPlacement()
	local impressionsTag = props.impressionsTag or sduiContext.routeName or sduiContext.appPage
	local v11 = if fFlagSduiOptionSelectorFeed and not loadingFeedItems then impressionsTag else nil
	local v12 = props.selectionBehaviorLeft

	if not v12 then
		if v10 == AppNavBar.Placement.Left then
			v12 = Enum.SelectionBehavior.Escape
		else
			v12 = Enum.SelectionBehavior.Stop
		end
	end

	local selectionBehaviorRight = props.selectionBehaviorRight or Enum.SelectionBehavior.Stop
	local v13 = usePreferredInput()
	local scrollBarThickness = props.scrollBarThickness or v13 == Responsive.Input.Pointer and 4 or 0

	local state, setState = React.useState(nil)

	local v14 = React.useRef(nil)

	if fFlagSduiOptionSelectorFeed and props.ownedScrollingFrameRef then
		v14 = props.ownedScrollingFrameRef
	end

	local scrollingFrameRef = props.scrollingFrameRef or v14

	local ref = React.useRef(nil)

	local ref2 = React.useRef(nil)

	if ref2.current == nil then
		ref2.current = AppCommonLib.Signal.new()
	end

	local v15 = React.useCallback(function()
		ref2.current:fire()
	end, {})

	if fFlagSduiOptionSelectorFeed then
		local v16 = loadingFeedItems ~= nil
		local ref3 = React.useRef(false)
		React.useEffect(function()
			if ref3.current and not v16 then
				v15()
			end

			ref3.current = v16
		end, { v16, v15 })
	end

	local ref3, v16

	if fFlagLuaAppSduiHomeFriendCarousel then
		ref3 = React.useRef(nil)

		if ref3.current == nil then
			local v17 = if props.refreshSignal then props.refreshSignal else AppCommonLib.Signal.new()
			ref3.current = v17
		end

		v16 = React.useCallback(function()
			if ref3.current then
				ref3.current:fire()
			end

			if props.onRefresh then
				return props.onRefresh()
			end

			return nil
		end, { props.onRefresh, ref3 })
	else
		ref3 = nil
	end

	local ref4 = React.useRef(0)
	local ref5 = React.useRef(scrollMovementDirection.Backward)
	local v17 = React.useCallback(function(p2)
		v15()
		local onScrollDirectionChanged = props.onScrollDirectionChanged

		if not onScrollDirectionChanged then
			return
		end

		local y = p2.CanvasPosition.Y

		if y < 0 or y == ref4.current then
			return
		end

		local v18

		if ref4.current < y then
			v18 = scrollMovementDirection.Forward
		else
			v18 = scrollMovementDirection.Backward
		end

		if v18 ~= ref5.current then
			onScrollDirectionChanged(v18)
			ref5.current = v18
		end

		ref4.current = y
	end, { v15, props.onScrollDirectionChanged })

	local v18 = React.useMemo(function()
		return {
			scrollViewPositionChangedSignal = ref2.current,
			verticalScrollingFrameRef = scrollingFrameRef
		}
	end, { ref2, v14, scrollingFrameRef })

	local gapBetweenFeedItems = props.gapBetweenFeedItems or v7.Gap.Large
	local samePoolFeedItemGap

	if fFlagSduiSamePoolFeedItemSpacing then
		samePoolFeedItemGap = props.samePoolFeedItemGap or v7.Gap.Large
	else
		samePoolFeedItemGap = nil
	end

	local v19 = React.useMemo(function()
		local v20 = {
			scrollViewPositionChangedSignal = ref2.current,
			verticalScrollingFrameRef = scrollingFrameRef,
			refreshSignal = 0
		}

		local v21 = if fFlagLuaAppSduiHomeFriendCarousel then ref3.current else nil
		v20.refreshSignal = v21
		return v20
	end, { ref2, scrollingFrameRef })

	local state2 = nil
	local v20 = nil

	if defineFastFlag then
		local setState2
		state2, setState2 = React.useState(false)
		v20 = setState2
		React.useEffect(function()
			if not props.enableBackToTop then
				return
			end

			local current = scrollingFrameRef.current

			if not current then
				return
			end

			local function updateIsScrollable()
				local y = current.AbsoluteWindowSize.Y
				local y2 = current.AbsoluteCanvasSize.Y

				if y < 0 or y2 < 0 then
					return
				end

				v20(y < y2)
			end

			local v21 = {
				current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateIsScrollable),
				current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateIsScrollable)
			}
			local y = current.AbsoluteWindowSize.Y
			local y2 = current.AbsoluteCanvasSize.Y

			if not (y < 0 or y2 < 0) then
				v20(y < y2)
			end

			return function()
				for k, connection in v21 do
					connection:Disconnect()
				end
			end
		end, { scrollingFrameRef, props.enableBackToTop })
	end

	if fFlagSduiVerticalFeedScrollTelemetry then
		React.useEffect(function()
			local scrollPerformanceIntervalName = props.scrollPerformanceIntervalName
			local current = scrollingFrameRef.current

			if scrollPerformanceIntervalName == nil or current == nil then
				return
			end

			local scrollIntervalPerformanceTracker = createScrollIntervalPerformanceTracker(
				scrollPerformanceIntervalName,
				current
			)
			local canvasPositionChangedConnection = current:GetPropertyChangedSignal("CanvasPosition"):Connect(scrollIntervalPerformanceTracker.onScrollTick)
			return function()
				canvasPositionChangedConnection:Disconnect()
				scrollIntervalPerformanceTracker.cleanup()
			end
		end, { scrollingFrameRef, props.scrollPerformanceIntervalName })
	end

	React.useEffect(function()
		if not (props.scrollingFrameRef and props.scrollingFrameRef.current) then
			return nil
		end

		local current = props.scrollingFrameRef.current
		ref4.current = current.CanvasPosition.Y

		local v21 = {
			current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				v17(current)
			end),
			current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(v15)
		}

		return function()
			for k, connection in v21 do
				connection:Disconnect()
			end
		end
	end, { props.scrollingFrameRef, v15, v17 })

	local v22 = if not props.scrollToSelectionAnimationManagedByParent then scrollingFrameRef else nil

	local v24 = if fFlagLuaAppMediaGalleryGamepadSupport then props.scrollToSelectionRevealOnly else nil
	useAnimateScrollViewToSelection(v22, 0.4, v24)

	local v25 = useLastInputMode() ~= "Cursor"

	local thresholdFromEnd = props.thresholdFromEnd or 600

	local viewportVideoAutoplayController = if videoPlaybackContext then videoPlaybackContext.viewportVideoAutoplayController else nil

	local v26 = React.useCallback(function()
		if viewportVideoAutoplayController then
			viewportVideoAutoplayController:onScrollStart()

			if
				fFlagLuaAppSduiSuppressVideoDetectorDuringScroll
				and viewportVideoAutoplayController.suppressDetectorsDuringScroll
			then
				viewportVideoAutoplayController.setDetectorsUnmounted(true)
			end
		end
	end, { viewportVideoAutoplayController })
	local v27 = React.useCallback(function(p2)
		if viewportVideoAutoplayController then
			if
				fFlagLuaAppSduiSuppressVideoDetectorDuringScroll
				and viewportVideoAutoplayController.suppressDetectorsDuringScroll
			then
				viewportVideoAutoplayController.setDetectorsUnmounted(false)
			end

			viewportVideoAutoplayController:onScrollSettled("Y", p2)
		end
	end, { viewportVideoAutoplayController })

	local v28, v29 = useProgressiveRowCapWithScroll(
		v5,
		props.initialNumToRender,
		props.progressiveFillRate,
		props.progressiveFillIntervalMs,
		props.progressiveFillOnScroll,
		scrollingFrameRef,
		ref,
		defineFastInt4
	)

	local v31 = if not v29 then props.onScrollToEnd else nil
	useVerticalScrolledToEndThreshold(scrollingFrameRef, thresholdFromEnd, v31)

	local useMemo = React.useMemo
	local function fn()
		if v5 == nil then
			return nil
		end

		local v32 = if fFlagSduiOptionSelectorFeed then feedItems else v5
		local pageBottomPadding = props.pageBottomPadding or 80
		local v33

		if defineFastFlag and props.enableBackToTop and state2 then
			v33 = React.createElement(
				"Frame",
				{
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					LayoutOrder = 1000000
				},
				{
					Layout = React.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 0)
					}),
					Spacer = React.createElement("Frame", {
						Size = UDim2.new(1, 0, 0, pageBottomPadding),
						BackgroundTransparency = 1,
						LayoutOrder = 1
					}),
					BackToTop = React.createElement(BackToTopButton, {
						scrollingFrameRef = scrollingFrameRef,
						pageContext = sduiContext.appPage,
						layoutOrder = 2
					})
				}
			)
		else
			v33 = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, pageBottomPadding),
				BackgroundTransparency = 1,
				LayoutOrder = 1000000
			})
		end

		local result = {
			BottomSpacer = v33,
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, fFlagSduiIndividualFeedItemSpacing and 0 or gapBetweenFeedItems),
				ref = ref
			}),
			StickyGap = 0,
			NoStickyTopMargin = 0,
			PoolStoreLayoutStoreWiring = 0,
			FeedImpressionsDetector = 0
		}
		local v34

		if v8 and gapAfterStickyItems and gapAfterStickyItems > 0 then
			local createElement = React.createElement
			local newUDim2 = UDim2.new
			local v40

			if fFlagSduiIndividualFeedItemSpacing then
				v40 = math.max(gapAfterStickyItems, gapBetweenFeedItems)
			else
				v40 = math.max(0, gapAfterStickyItems - gapBetweenFeedItems)
			end

			v34 = createElement("Frame", {
				Size = newUDim2(1, 0, 0, v40),
				BackgroundTransparency = 1,
				LayoutOrder = 0
			})
		end

		result.StickyGap = v34
		local v35

		if not (v8 or not (props.feedTopMargin and props.feedTopMargin > 0)) then
			local createElement = React.createElement
			local newUDim2 = UDim2.new
			local v41

			if fFlagSduiIndividualFeedItemSpacing then
				v41 = math.max(props.feedTopMargin, gapBetweenFeedItems)
			else
				v41 = math.max(0, props.feedTopMargin - gapBetweenFeedItems)
			end

			v35 = createElement("Frame", {
				Size = newUDim2(1, 0, 0, v41),
				BackgroundTransparency = 1,
				LayoutOrder = 0
			})
		end

		result.NoStickyTopMargin = v35

		local v36 = if sduiContext.configKey ~= nil then React.createElement(PoolStoreLayoutStoreWiring, {
			configKey = sduiContext.configKey
		}) else nil
		result.PoolStoreLayoutStoreWiring = v36

		local v37 = if impressionsTag and v32 then React.createElement(SduiFeedImpressionsDetector, {
			sduiContext = sduiContext,
			feedItems = v32,
			parentRef = scrollingFrameRef,
			impressionsTag = impressionsTag,
			scrollViewPositionChangedSignal = ref2.current
		}) else nil
		result.FeedImpressionsDetector = v37

		local v39 = {
			configs = v5,
			sduiContext = sduiContext,
			debugName = debugName,
			componentType = "VerticalFeed",
			impressionsTag = if fFlagSduiOptionSelectorFeed then v11 else impressionsTag,
			selectionBehaviorLeft = v12,
			selectionBehaviorRight = selectionBehaviorRight,
			extraLocalProps = v19,
			selectionOrderBase = 0,
			defaultFocusRef = 0,
			maxConfigs = 0,
			gapBetweenFeedItems = 0,
			gapAfterFirstFeedItem = 0,
			samePoolFeedItemGap = 0
		}

		local v41 = if fFlagAppPageShellScrollToTopFocus then DiscoveryTypes.Constants.SORT_SELECTION_ORDER_BASE else nil
		v39.selectionOrderBase = v41

		local v42 = if fFlagAppPageShellScrollToTopFocus then props.defaultFocusRef else nil
		v39.defaultFocusRef = v42
		v39.maxConfigs = v28
		v39.gapBetweenFeedItems = if fFlagSduiIndividualFeedItemSpacing then gapBetweenFeedItems else nil
		local v44 = if fFlagSduiIndividualFeedItemSpacing then props.gapAfterFirstFeedItem else nil
		v39.gapAfterFirstFeedItem = v44
		v39.samePoolFeedItemGap = if fFlagSduiSamePoolFeedItemSpacing then samePoolFeedItemGap else nil
		local v46 = buildSduiFeedChildren(v39)

		for k, v47 in v46 do
			result[k] = v47
		end

		return result
	end

	local v33 = if fFlagSduiOptionSelectorFeed then feedItems else nil
	local gapAfterFirstFeedItem = if fFlagSduiIndividualFeedItemSpacing then props.gapAfterFirstFeedItem else nil
	local v34 = if fFlagSduiSamePoolFeedItemSpacing then samePoolFeedItemGap else nil
	local v32 = {
		v5,
		v33,
		debugName,
		v14,
		ref2,
		sduiContext,
		analyticsContext,
		gapBetweenFeedItems,
		gapAfterFirstFeedItem,
		v34,
		impressionsTag,
		if fFlagSduiOptionSelectorFeed then v11 else nil,
		v12,
		selectionBehaviorRight,
		v8,
		gapAfterStickyItems,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil
	}

	local feedTopMargin = props.feedTopMargin

	local pageBottomPadding = props.pageBottomPadding
	local enableBackToTop = if defineFastFlag then props.enableBackToTop else nil
	local v36 = if defineFastFlag then state2 else nil
	local v37 = if fFlagAppPageShellScrollToTopFocus then props.defaultFocusRef else nil
	v32[17], v32[18], v32[19], v32[20], v32[21], v32[22], v32[23], v32[24], v32[25] = feedTopMargin, v19, v6, pageBottomPadding, enableBackToTop, v36, scrollingFrameRef, v28, v37
	local v38 = useMemo(fn, v32)

	if v18 then
		v38 = React.createElement(SduiFeedContext.Provider, { value = v18 }, v38)
	end

	if not (fFlagSduiPageCanvasCollectionLayout and props.disableCollectionLayoutStoreProvider) then
		v38 = React.createElement(collectionLayoutStoreProvider, { container = state }, v38)
	end

	local v39 = { ["size-full-0 auto-y"] = true }

	if v6 then
		v39[contentTag] = true
	end

	local element = React.createElement(
		view,
		{ tag = v39, LayoutOrder = props.layoutOrder, ref = setState },
		v38
	)

	local createElement = React.createElement
	local fragment = React.Fragment

	local v42 = if viewportVideoAutoplayController then React.createElement(viewportVideoAutoplaySync, {
		viewportAutoplayController = viewportVideoAutoplayController,
		scrollingFrameRef = scrollingFrameRef
	}) else nil

	local v43 = if viewportVideoAutoplayController then React.createElement(scrollDetector, {
		scrollingFrameRef = scrollingFrameRef,
		onScrollStart = v26,
		onScrollSettled = v27
	}) else nil
	local element2 = createElement(fragment, nil, {
		Content = element,
		ViewportVideoAutoplaySync = v42,
		ScrollDetector = v43
	})

	if props.scrollingFrameRef ~= nil then
		return element2
	end

	local createElement2 = React.createElement
	local v45 = {
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		LayoutOrder = 3,
		ref = v14,
		[React.Change.CanvasPosition] = v17,
		[React.Change.CanvasSize] = v15
	}
	local v46 = if props.backgroundStyle then props.backgroundStyle.Color3 else v7.Color.Surface.Surface_0.Color3
	v45.BackgroundColor3 = v46

	local v47 = if props.backgroundStyle then props.backgroundStyle.Transparency else nil
	v45.BackgroundTransparency = v47
	v45.Size = UDim2.fromScale(1, 0)
	v45.CanvasSize = UDim2.new(1, 0, 0, 0)
	v45.AutomaticCanvasSize = Enum.AutomaticSize.Y
	v45.BorderSizePixel = 0
	v45.ScrollBarThickness = scrollBarThickness
	v45.ElasticBehavior = Enum.ElasticBehavior.Always
	v45.ScrollingDirection = Enum.ScrollingDirection.Y
	v45.Selectable = false
	v45.ScrollingEnabled = not v25
	v45.ClipsDescendants = false
	local element3 = createElement2("ScrollingFrame", v45, {
		FlexFill = React.createElement("UIFlexItem", {
			FlexMode = Enum.UIFlexMode.Fill
		}),
		Content = element2
	})

	local createElement3 = React.createElement
	local v49 = {
		tag = "size-full",
		LayoutOrder = props.layoutOrder,
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}
	}

	local v51 = if v8 then React.createElement(SduiStickyHeader, {
		stickyItems = props.stickyItems,
		sduiContext = sduiContext,
		debugName = `{debugName}.StickyHeader`,
		contentTag = stickyContentTag,
		backgroundStyle = stickyBackgroundStyle,
		paddingTop = stickyPaddingTop,
		paddingBottom = stickyPaddingBottom,
		gapBetweenItems = gapBetweenStickyItems,
		zIndex = 2,
		extraLocalProps = v19,
		impressionsTag = impressionsTag,
		selectionBehaviorLeft = v12,
		selectionBehaviorRight = selectionBehaviorRight
	}) else nil
	local v52

	if v9 then
		local createElement4 = React.createElement

		if not fFlagLuaAppSduiHomeFriendCarousel then
			v16 = props.onRefresh
		end

		v52 = createElement4(pullToRefreshSpinner, {
			LayoutOrder = 2,
			onRefresh = v16,
			scrollingFrameRef = v14,
			appEventName = sduiContext.appPage
		})
	end

	return createElement3(view, v49, {
		Sticky = v51,
		RefreshSpinner = v52,
		Scroll = element3
	})
end

return React.memo(SduiVerticalFeed)
