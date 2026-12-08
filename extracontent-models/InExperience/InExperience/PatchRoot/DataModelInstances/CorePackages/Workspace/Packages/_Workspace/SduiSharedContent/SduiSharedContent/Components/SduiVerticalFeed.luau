local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local parent = SduiSharedContent.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local AppBlox = require(parent.AppBlox)
local useAnimateScrollViewToSelection = AppBlox.useAnimateScrollViewToSelection
local AppNavBar = require(parent.AppNavBar)
local useNavBarPlacement = AppNavBar.useNavBarPlacement
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local Responsive = require(parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local AppCommonLib = require(parent.AppCommonLib)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local ScrollMovementDirection = RobloxAppEnums.ScrollMovementDirection
require(parent.SduiCompat)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local DiscoveryTypes = require(parent.DiscoveryTypes)

local CollectionViews = require(parent.CollectionViews)
local CollectionLayoutStoreProvider = CollectionViews.CollectionLayoutStoreProvider
local CollectionLayoutStoreContext = CollectionViews.CollectionLayoutStoreContext

local SduiPoolStore = SduiCoreSystem.SduiPoolStore

local SduiFeedContext = require(SduiSharedContent.Components.SduiFeedContext)
local SduiStickyHeader = require(SduiSharedContent.Components.SduiStickyHeader)
local AppPageShell = require(parent.AppPageShell)
local PullToRefreshSpinner = AppPageShell.PullToRefreshSpinner
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local tutils = require(parent.tutils)
local useVerticalScrolledToEndThreshold = require(SduiSharedContent.Components.useVerticalScrolledToEndThreshold)
local useProgressiveRowCap = require(SduiSharedContent.Components.useProgressiveRowCap)
local useProgressiveItemCapOnScroll = require(SduiSharedContent.Components.useProgressiveItemCapOnScroll)
local buildSduiFeedChildren = require(SduiSharedContent.Components.buildSduiFeedChildren)
local SduiFeedImpressionsDetector = require(SduiSharedContent.Components.SduiFeedImpressionsDetector)
local BackToTopButton = require(SduiSharedContent.Components.BackToTopButton)
local ScrollTelemetry = require(parent.ScrollTelemetry)
local ScrollDetector = ScrollTelemetry.ScrollDetector

local IntervalPerformanceTracker = require(parent.IntervalPerformanceTracker)
local createScrollIntervalPerformanceTracker = IntervalPerformanceTracker.createScrollIntervalPerformanceTracker
local VideoUtils = require(parent.VideoUtils)
local ViewportVideoAutoplaySync = VideoUtils.ViewportVideoAutoplaySync

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiOptionSelectorFeed = SharedFlags.FFlagSduiOptionSelectorFeed
local FFlagLuaAppSduiHomeFriendCarousel = SharedFlags.FFlagLuaAppSduiHomeFriendCarousel
local defineFastInt = game:DefineFastInt("SduiVerticalFeedScrollInitialNumRows", 4)
local defineFastInt2 = game:DefineFastInt("SduiVerticalFeedScrollLoadNumRows", 3)
local defineFastInt3 = game:DefineFastInt("SduiVerticalFeedScrollPreloadDistancePx", 2000)

local defineFastInt4 = game:DefineFastInt("SduiVerticalFeedScrollUnderfillDebounceMs", 50)
local defineFastFlag = game:DefineFastFlag("SduiEnableBackToTop", false)
local FFlagSduiPageCanvasCollectionLayout = SharedFlags.FFlagSduiPageCanvasCollectionLayout
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = SharedFlags.FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
local FFlagAppPageShellScrollToTopFocus = SharedFlags.FFlagAppPageShellScrollToTopFocus
local FFlagSduiVerticalFeedScrollTelemetry = SharedFlags.FFlagSduiVerticalFeedScrollTelemetry
local FFlagSduiIndividualFeedItemSpacing = SharedFlags.FFlagSduiIndividualFeedItemSpacing
local FFlagSduiSamePoolFeedItemSpacing = SharedFlags.FFlagSduiSamePoolFeedItemSpacing

local signal = Signals.createSignal(nil)

local frozen = table.freeze({})

local function PoolStoreLayoutStoreWiring(p): nil
	local v = React.useContext(CollectionLayoutStoreContext)
	React.useEffect(function()
		if v == nil then
			return
		end

		local sduiPoolStore = SduiPoolStore.getSduiPoolStore(p.configKey)
		sduiPoolStore.setLayoutStore(v)
		return function()
			sduiPoolStore.setLayoutStore(nil)
		end
	end, { p.configKey, v })
	return nil
end

local function getFeedItemRowCount(item, p) -- 1 equivalent call inferred from this helper
	local numberOfRowsGetter = item.numberOfRowsGetter

	if numberOfRowsGetter ~= nil then
		local v = numberOfRowsGetter(p)

		if v > 0 then
			return v
		end
	end

	return 1
end

local function useProgressiveRowCapWithScroll(list, initialNumToRender: number?, progressiveFillRate: number?, progressiveFillIntervalMs: number?, progressiveFillOnScroll: boolean?, scrollingFrameRef, ref, defineFastInt5: number)
	local v, v2 = useProgressiveRowCap(
		list and #list or 0,
		initialNumToRender,
		progressiveFillRate,
		progressiveFillIntervalMs
	)

	local v3 = React.useMemo(function()
		return Signals.createComputed(function(p)
			signal(p)

			if not progressiveFillOnScroll then
				return frozen
			end

			local result = table.create(list and #list or 0)

			if list then
				for k, item in list do
					result[k] = getFeedItemRowCount(item, p) -- inferred equivalent call
				end
			end

			return result
		end, tutils.shallowEqual)
	end, { list, progressiveFillOnScroll })

	local v4 = SignalsReact.useSignalState(v3)

	if not progressiveFillOnScroll then
		scrollingFrameRef = nil
	end

	if not progressiveFillOnScroll then
		ref = nil
	end

	local v5, v6 = useProgressiveItemCapOnScroll(
		v4,
		defineFastInt,
		defineFastInt2,
		scrollingFrameRef,
		ref,
		defineFastInt3,
		defineFastInt5
	)

	if progressiveFillOnScroll then
		return math.min(v, v5), v2 or v6
	end

	return v, v2
end

local function SduiVerticalFeed(props)
	local analyticsContext = props.analyticsContext
	local sduiContext = props.sduiContext
	local videoPlaybackContext = sduiContext.videoPlaybackContext
	local feedItems

	if FFlagSduiOptionSelectorFeed then
		feedItems = props.feedItems
	else
		feedItems = nil
	end

	local loadingFeedItems

	if FFlagSduiOptionSelectorFeed then
		loadingFeedItems = props.loadingFeedItems
	end

	local configs = loadingFeedItems or props.feedItems
	local debugName = props.debugName
	local contentTag = props.contentTag or props.defaultContentTag
	local v

	if contentTag == nil then
		v = false
	else
		v = contentTag ~= ""
	end

	local v2 = useTokens()
	local v3

	if props.stickyItems == nil then
		v3 = false
	else
		v3 = #props.stickyItems > 0
	end

	local v4 = props.onRefresh ~= nil
	local stickyContentTag = props.stickyContentTag or props.defaultStickyContentTag
	local stickyBackgroundStyle = props.stickyBackgroundStyle or v2.Color.Surface.Surface_0

	local stickyPaddingTop = props.stickyPaddingTop or v2.Gap.Medium
	local stickyPaddingBottom = props.stickyPaddingBottom or v2.Gap.Medium
	local gapBetweenStickyItems = props.gapBetweenStickyItems or v2.Gap.Medium
	local gapAfterStickyItems = props.gapAfterStickyItems or v2.Gap.Medium
	local v5 = useNavBarPlacement()
	local impressionsTag = props.impressionsTag or sduiContext.routeName or sduiContext.appPage
	local v6

	if FFlagSduiOptionSelectorFeed and not loadingFeedItems then
		v6 = impressionsTag
	else
		v6 = nil
	end

	local selectionBehaviorLeft = props.selectionBehaviorLeft

	if not selectionBehaviorLeft then
		if v5 == AppNavBar.Placement.Left then
			selectionBehaviorLeft = Enum.SelectionBehavior.Escape
		else
			selectionBehaviorLeft = Enum.SelectionBehavior.Stop
		end
	end

	local selectionBehaviorRight = props.selectionBehaviorRight or Enum.SelectionBehavior.Stop
	local v7 = usePreferredInput()
	local scrollBarThickness = props.scrollBarThickness or v7 == Responsive.Input.Pointer and 4 or 0

	local state, setState = React.useState(nil)

	local v8 = React.useRef(nil)

	if FFlagSduiOptionSelectorFeed and props.ownedScrollingFrameRef then
		v8 = props.ownedScrollingFrameRef
	end

	local scrollingFrameRef = props.scrollingFrameRef or v8

	local ref = React.useRef(nil)

	local ref2 = React.useRef(nil)

	if ref2.current == nil then
		ref2.current = AppCommonLib.Signal.new()
	end

	local v9 = React.useCallback(function()
		ref2.current:fire()
	end, {})

	if FFlagSduiOptionSelectorFeed then
		local current = loadingFeedItems ~= nil
		local ref3 = React.useRef(false)
		React.useEffect(function()
			if ref3.current and not current then
				v9()
			end

			ref3.current = current
		end, { current, v9 })
	end

	local ref3, onRefresh

	if FFlagLuaAppSduiHomeFriendCarousel then
		ref3 = React.useRef(nil)

		if ref3.current == nil then
			local current

			if props.refreshSignal then
				current = props.refreshSignal
			else
				current = AppCommonLib.Signal.new()
			end

			ref3.current = current
		end

		onRefresh = React.useCallback(function()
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
	local ref5 = React.useRef(ScrollMovementDirection.Backward)
	local v10 = React.useCallback(function(p)
		v9()
		local onScrollDirectionChanged = props.onScrollDirectionChanged

		if not onScrollDirectionChanged then
			return
		end

		local y = p.CanvasPosition.Y

		if y < 0 or y == ref4.current then
			return
		end

		local current

		if ref4.current < y then
			current = ScrollMovementDirection.Forward
		else
			current = ScrollMovementDirection.Backward
		end

		if current ~= ref5.current then
			onScrollDirectionChanged(current)
			ref5.current = current
		end

		ref4.current = y
	end, { v9, props.onScrollDirectionChanged })

	local v11 = React.useMemo(function()
		return {
			scrollViewPositionChangedSignal = ref2.current,
			verticalScrollingFrameRef = scrollingFrameRef
		}
	end, { ref2, v8, scrollingFrameRef })

	local gapBetweenFeedItems = props.gapBetweenFeedItems or v2.Gap.Large
	local samePoolFeedItemGap

	if FFlagSduiSamePoolFeedItemSpacing then
		samePoolFeedItemGap = props.samePoolFeedItemGap or v2.Gap.Large
	else
		samePoolFeedItemGap = nil
	end

	local extraLocalProps = React.useMemo(function()
		local v12 = {
			scrollViewPositionChangedSignal = ref2.current,
			verticalScrollingFrameRef = scrollingFrameRef,
			refreshSignal = 0
		}
		local refreshSignal

		if FFlagLuaAppSduiHomeFriendCarousel then
			refreshSignal = ref3.current
		end

		v12.refreshSignal = refreshSignal
		return v12
	end, { ref2, scrollingFrameRef })

	local state2 = nil
	local v12 = nil

	if defineFastFlag then
		local setState2
		state2, setState2 = React.useState(false)
		v12 = setState2
		React.useEffect(function()
			if not props.enableBackToTop then
				return
			end

			local current = scrollingFrameRef.current

			if not current then
				return
			end

			local function updateIsScrollable() -- 1 equivalent call inferred from this helper
				local y = current.AbsoluteWindowSize.Y
				local y2 = current.AbsoluteCanvasSize.Y

				if y < 0 or y2 < 0 then
					return
				end

				v12(y < y2)
			end

			local v13 = {
				current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateIsScrollable),
				current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateIsScrollable)
			}
			updateIsScrollable() -- inferred equivalent call
			return function()
				for _, connection in v13 do
					connection:Disconnect()
				end
			end
		end, { scrollingFrameRef, props.enableBackToTop })
	end

	if FFlagSduiVerticalFeedScrollTelemetry then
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

		local v13 = {
			current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				v10(current)
			end),
			current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(v9)
		}

		return function()
			for _, connection in v13 do
				connection:Disconnect()
			end
		end
	end, { props.scrollingFrameRef, v9, v10 })
	local v13

	if not props.scrollToSelectionAnimationManagedByParent then
		v13 = scrollingFrameRef
	end

	local v14

	if FFlagLuaAppMediaGalleryGamepadSupport then
		v14 = props.scrollToSelectionRevealOnly
	end

	useAnimateScrollViewToSelection(v13, 0.4, v14)

	local v15 = useLastInputMode() ~= "Cursor"

	local thresholdFromEnd = props.thresholdFromEnd or 600
	local viewportVideoAutoplayController

	if videoPlaybackContext then
		viewportVideoAutoplayController = videoPlaybackContext.viewportVideoAutoplayController
	else
		viewportVideoAutoplayController = nil
	end

	local onScrollStart = React.useCallback(function()
		if viewportVideoAutoplayController then
			viewportVideoAutoplayController:onScrollStart()

			if
				FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
				and viewportVideoAutoplayController.suppressDetectorsDuringScroll
			then
				viewportVideoAutoplayController.setDetectorsUnmounted(true)
			end
		end
	end, { viewportVideoAutoplayController })
	local onScrollSettled = React.useCallback(function(p: number)
		if viewportVideoAutoplayController then
			if
				FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
				and viewportVideoAutoplayController.suppressDetectorsDuringScroll
			then
				viewportVideoAutoplayController.setDetectorsUnmounted(false)
			end

			viewportVideoAutoplayController:onScrollSettled("Y", p)
		end
	end, { viewportVideoAutoplayController })

	local maxConfigs, v16 = useProgressiveRowCapWithScroll(
		configs,
		props.initialNumToRender,
		props.progressiveFillRate,
		props.progressiveFillIntervalMs,
		props.progressiveFillOnScroll,
		scrollingFrameRef,
		ref,
		defineFastInt4
	)
	local v17

	if not v16 then
		v17 = props.onScrollToEnd
	end

	useVerticalScrolledToEndThreshold(scrollingFrameRef, thresholdFromEnd, v17)

	local useMemo = React.useMemo
	local function fn()
		if configs == nil then
			return nil
		end

		local feedItems2

		if FFlagSduiOptionSelectorFeed then
			feedItems2 = feedItems
		else
			feedItems2 = configs
		end

		local pageBottomPadding = props.pageBottomPadding or 80
		local bottomSpacer

		if defineFastFlag and props.enableBackToTop and state2 then
			bottomSpacer = React.createElement(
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
			bottomSpacer = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, pageBottomPadding),
				BackgroundTransparency = 1,
				LayoutOrder = 1000000
			})
		end

		local result = {
			BottomSpacer = bottomSpacer,
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, FFlagSduiIndividualFeedItemSpacing and 0 or gapBetweenFeedItems),
				ref = ref
			}),
			StickyGap = 0,
			NoStickyTopMargin = 0,
			PoolStoreLayoutStoreWiring = 0,
			FeedImpressionsDetector = 0
		}
		local stickyGap

		if v3 and gapAfterStickyItems and gapAfterStickyItems > 0 then
			local createElement = React.createElement
			local v18

			if FFlagSduiIndividualFeedItemSpacing then
				v18 = math.max(gapAfterStickyItems, gapBetweenFeedItems)
			else
				v18 = math.max(0, gapAfterStickyItems - gapBetweenFeedItems)
			end

			stickyGap = createElement("Frame", {
				Size = UDim2.new(1, 0, 0, v18),
				BackgroundTransparency = 1,
				LayoutOrder = 0
			})
		end

		result.StickyGap = stickyGap
		local noStickyTopMargin

		if not (v3 or not (props.feedTopMargin and props.feedTopMargin > 0)) then
			local createElement = React.createElement
			local v18

			if FFlagSduiIndividualFeedItemSpacing then
				v18 = math.max(props.feedTopMargin, gapBetweenFeedItems)
			else
				v18 = math.max(0, props.feedTopMargin - gapBetweenFeedItems)
			end

			noStickyTopMargin = createElement("Frame", {
				Size = UDim2.new(1, 0, 0, v18),
				BackgroundTransparency = 1,
				LayoutOrder = 0
			})
		end

		result.NoStickyTopMargin = noStickyTopMargin
		local poolStoreLayoutStoreWiring

		if sduiContext.configKey ~= nil then
			poolStoreLayoutStoreWiring = React.createElement(PoolStoreLayoutStoreWiring, {
				configKey = sduiContext.configKey
			})
		end

		result.PoolStoreLayoutStoreWiring = poolStoreLayoutStoreWiring
		local feedImpressionsDetector

		if impressionsTag and feedItems2 then
			feedImpressionsDetector = React.createElement(SduiFeedImpressionsDetector, {
				sduiContext = sduiContext,
				feedItems = feedItems2,
				parentRef = scrollingFrameRef,
				impressionsTag = impressionsTag,
				scrollViewPositionChangedSignal = ref2.current
			})
		end

		result.FeedImpressionsDetector = feedImpressionsDetector

		local v18 = {
			configs = configs,
			sduiContext = sduiContext,
			debugName = debugName,
			componentType = "VerticalFeed",
			impressionsTag = nil,
			selectionBehaviorLeft = nil,
			selectionBehaviorRight = nil,
			extraLocalProps = nil,
			selectionOrderBase = 0,
			defaultFocusRef = 0,
			maxConfigs = 0,
			gapBetweenFeedItems = 0,
			gapAfterFirstFeedItem = 0,
			samePoolFeedItemGap = 0
		}
		local impressionsTag2

		if FFlagSduiOptionSelectorFeed then
			impressionsTag2 = v6
		else
			impressionsTag2 = impressionsTag
		end

		v18.impressionsTag = impressionsTag2
		v18.selectionBehaviorLeft = selectionBehaviorLeft
		v18.selectionBehaviorRight = selectionBehaviorRight
		v18.extraLocalProps = extraLocalProps
		local selectionOrderBase

		if FFlagAppPageShellScrollToTopFocus then
			selectionOrderBase = DiscoveryTypes.Constants.SORT_SELECTION_ORDER_BASE
		end

		v18.selectionOrderBase = selectionOrderBase
		local defaultFocusRef

		if FFlagAppPageShellScrollToTopFocus then
			defaultFocusRef = props.defaultFocusRef
		end

		v18.defaultFocusRef = defaultFocusRef
		v18.maxConfigs = maxConfigs
		local gapBetweenFeedItems2

		if FFlagSduiIndividualFeedItemSpacing then
			gapBetweenFeedItems2 = gapBetweenFeedItems
		end

		v18.gapBetweenFeedItems = gapBetweenFeedItems2
		local gapAfterFirstFeedItem

		if FFlagSduiIndividualFeedItemSpacing then
			gapAfterFirstFeedItem = props.gapAfterFirstFeedItem
		end

		v18.gapAfterFirstFeedItem = gapAfterFirstFeedItem
		local samePoolFeedItemGap2

		if FFlagSduiSamePoolFeedItemSpacing then
			samePoolFeedItemGap2 = samePoolFeedItemGap
		end

		v18.samePoolFeedItemGap = samePoolFeedItemGap2
		local sduiFeedChildren = buildSduiFeedChildren(v18)

		for k, v19 in sduiFeedChildren do
			result[k] = v19
		end

		return result
	end

	local v18

	if FFlagSduiOptionSelectorFeed then
		v18 = feedItems
	end

	local gapAfterFirstFeedItem

	if FFlagSduiIndividualFeedItemSpacing then
		gapAfterFirstFeedItem = props.gapAfterFirstFeedItem
	end

	local v19

	if FFlagSduiSamePoolFeedItemSpacing then
		v19 = samePoolFeedItemGap
	end

	local v20

	if FFlagSduiOptionSelectorFeed then
		v20 = v6
	end

	local v21 = {
		configs,
		v18,
		debugName,
		v8,
		ref2,
		sduiContext,
		analyticsContext,
		gapBetweenFeedItems,
		gapAfterFirstFeedItem,
		v19,
		impressionsTag,
		v20,
		selectionBehaviorLeft,
		selectionBehaviorRight,
		v3,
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
	local enableBackToTop

	if defineFastFlag then
		enableBackToTop = props.enableBackToTop
	end

	local v22

	if defineFastFlag then
		v22 = state2
	end

	local v23

	if FFlagAppPageShellScrollToTopFocus then
		v23 = props.defaultFocusRef
	end

	v21[17], v21[18], v21[19], v21[20], v21[21], v21[22], v21[23], v21[24], v21[25] = feedTopMargin, extraLocalProps, v, pageBottomPadding, enableBackToTop, v22, scrollingFrameRef, maxConfigs, v23
	local v24 = useMemo(fn, v21)

	if v11 then
		v24 = React.createElement(SduiFeedContext.Provider, { value = v11 }, v24)
	end

	if not (FFlagSduiPageCanvasCollectionLayout and props.disableCollectionLayoutStoreProvider) then
		v24 = React.createElement(CollectionLayoutStoreProvider, { container = state }, v24)
	end

	local tag = { ["size-full-0 auto-y"] = true }

	if v then
		tag[contentTag] = true
	end

	local element = React.createElement(View, {
		tag = tag,
		LayoutOrder = props.layoutOrder,
		ref = setState
	}, v24)

	local createElement = React.createElement
	local fragment = React.Fragment
	local viewportVideoAutoplaySync

	if viewportVideoAutoplayController then
		viewportVideoAutoplaySync = React.createElement(ViewportVideoAutoplaySync, {
			viewportAutoplayController = viewportVideoAutoplayController,
			scrollingFrameRef = scrollingFrameRef
		})
	end

	local scrollDetector

	if viewportVideoAutoplayController then
		scrollDetector = React.createElement(ScrollDetector, {
			scrollingFrameRef = scrollingFrameRef,
			onScrollStart = onScrollStart,
			onScrollSettled = onScrollSettled
		})
	end

	local element2 = createElement(fragment, nil, {
		Content = element,
		ViewportVideoAutoplaySync = viewportVideoAutoplaySync,
		ScrollDetector = scrollDetector
	})

	if props.scrollingFrameRef ~= nil then
		return element2
	end

	local createElement2 = React.createElement
	local v25 = {
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		["LayoutOrder"] = nil,
		LayoutOrder = 3,
		ref = v8,
		[React.Change.CanvasPosition] = v10,
		[React.Change.CanvasSize] = v9
	}
	local backgroundColor

	if props.backgroundStyle then
		backgroundColor = props.backgroundStyle.Color3
	else
		backgroundColor = v2.Color.Surface.Surface_0.Color3
	end

	v25.BackgroundColor3 = backgroundColor
	local backgroundTransparency

	if props.backgroundStyle then
		backgroundTransparency = props.backgroundStyle.Transparency
	end

	v25.BackgroundTransparency = backgroundTransparency
	v25.Size = UDim2.fromScale(1, 0)
	v25.CanvasSize = UDim2.new(1, 0, 0, 0)
	v25.AutomaticCanvasSize = Enum.AutomaticSize.Y
	v25.BorderSizePixel = 0
	v25.ScrollBarThickness = scrollBarThickness
	v25.ElasticBehavior = Enum.ElasticBehavior.Always
	v25.ScrollingDirection = Enum.ScrollingDirection.Y
	v25.Selectable = false
	v25.ScrollingEnabled = not v15
	v25.ClipsDescendants = false
	local element3 = createElement2("ScrollingFrame", v25, {
		FlexFill = React.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
		Content = element2
	})

	local createElement3 = React.createElement
	local v26 = {
		tag = "size-full",
		LayoutOrder = props.layoutOrder,
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}
	}
	local sticky

	if v3 then
		sticky = React.createElement(SduiStickyHeader, {
			stickyItems = props.stickyItems,
			sduiContext = sduiContext,
			debugName = `{debugName}.StickyHeader`,
			contentTag = stickyContentTag,
			backgroundStyle = stickyBackgroundStyle,
			paddingTop = stickyPaddingTop,
			paddingBottom = stickyPaddingBottom,
			gapBetweenItems = gapBetweenStickyItems,
			zIndex = 2,
			extraLocalProps = extraLocalProps,
			impressionsTag = impressionsTag,
			selectionBehaviorLeft = selectionBehaviorLeft,
			selectionBehaviorRight = selectionBehaviorRight
		})
	end

	local refreshSpinner

	if v4 then
		local createElement4 = React.createElement

		if not FFlagLuaAppSduiHomeFriendCarousel then
			onRefresh = props.onRefresh
		end

		refreshSpinner = createElement4(PullToRefreshSpinner, {
			LayoutOrder = 2,
			onRefresh = onRefresh,
			scrollingFrameRef = v8,
			appEventName = sduiContext.appPage
		})
	end

	return createElement3(View, v26, {
		Sticky = sticky,
		RefreshSpinner = refreshSpinner,
		Scroll = element3
	})
end

return React.memo(SduiVerticalFeed)
