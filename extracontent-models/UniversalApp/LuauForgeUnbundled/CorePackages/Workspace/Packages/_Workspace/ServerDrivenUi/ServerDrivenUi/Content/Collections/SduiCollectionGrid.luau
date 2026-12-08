local fFlagSduiErrorPaths = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiErrorPaths

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/AppCommonLib")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Cryo")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SignalsReact")
local CollectionViews = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/CollectionViews")
local collectionGrid = CollectionViews.CollectionGrid
local collectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local useCollectionLayout = CollectionViews.useCollectionLayout
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local waitForPropWrapper = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/GameCollections").WaitForPropWrapper
local Impressions = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Impressions")
local frameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local screenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local useTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Foundation").Hooks.useTokens
local usePreferredTextSizeLineBudget = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedUtilities").usePreferredTextSizeLineBudget

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local getImpressionsTag = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Analytics/getImpressionsTag")
local sendLegacyGameImpressionsForSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Analytics/sendLegacyGameImpressionsForSdui")
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local sduiBuilder = SduiCoreSystem.SduiBuilder
local sduiCollectionAnalyticsBuilder = SduiCoreSystem.SduiCollectionAnalyticsBuilder
local sduiErrors = SduiCoreSystem.SduiErrors
local sduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper

local SduiCollectionItem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/Collections/SduiCollectionItem")
local SduiCollectionGridRevealRows = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/Collections/SduiCollectionGridRevealRows")
local getViewportAutoplayAnchorTileTag = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/VideoUtils").getViewportAutoplayAnchorTileTag
local viewportAutoplayGridCellTag = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/VideoUtils").ViewportAutoplayGridCellTag
local combineReactTags = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/RoactUtils").combineReactTags
local useCollectionAnalyticsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedContent").useCollectionAnalyticsContext
local createGameDwellObserver = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/DiscoveryAnalytics").Dwell.createGameDwellObserver

local fFlagLuaAppLayoutParamsInContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppLayoutParamsInContext
local fFlagLuaAppCompositionAlways = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppCompositionAlways
local fFlagSduiFixSearchTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiFixSearchTelemetry
local fFlagSduiPreferredTextSizeLineBudgets = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiPreferredTextSizeLineBudgets
local fFlagSduiCollectionGridRevealRows = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiCollectionGridRevealRows
local fFlagLuaAppSduiSearchResultsVideoPreview = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppSduiSearchResultsVideoPreview
local fFlagLuaAppSduiFullBleedHero = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppSduiFullBleedHero
local fFlagLuaAppSduiGameDwell = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppSduiGameDwell
local fFlagLuaAppSduiGameDwellDeferSend = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppSduiGameDwellDeferSend

local function cellSizeFromSpan(p2, p3, p4)
	local colSpan = p2.colSpan or 1
	local rowSpan = p2.rowSpan or 1
	return UDim2.new(colSpan, p3 * (colSpan - 1), rowSpan, p4 * (rowSpan - 1))
end

local v5 = {}

local function SduiCollectionGrid(props)
	local v6 = fFlagLuaAppCompositionAlways
		or props.appCompositionEnabled
		or props.sduiContext.appCompositionEnabled

	local layoutOrder = props.layoutOrder
	local sduiContext = props.sduiContext

	local v7 = React.useMemo(function()
		if props.items == nil then
			return v5
		end

		for k, item in props.items do
			if props.itemTemplateKey and item.templateKey == nil then
				item.templateKey = props.itemTemplateKey
			end
		end

		return props.items
	end, { props.items, props.itemTemplateKey })

	local state, setState = React.useState(nil)
	local ref = React.useRef(nil)
	ref.current = state
	local v8

	if not fFlagLuaAppCompositionAlways then
		if fFlagLuaAppLayoutParamsInContext then
			local v9 = React.useCallback(function(p2)
				return sduiContext.getPageLayoutConfig(props.collectionItemSize)(p2)
			end, { props.collectionItemSize, sduiContext.getPageLayoutConfig })
			v8 = SignalsReact.useSignalState(v9)
		else
			local collectionItemSize2 = props.collectionItemSize or collectionItemSize.Small
			local v11

			if props.layoutOverrides then
				v11 = Cryo.Dictionary.join(props.layoutOverrides, {
					overrideLoadMoreThreshold = 1e999,
					sideMargin = props.pageSideMargin
				})
			else
				v11 = {
					overrideLoadMoreThreshold = 1e999,
					sideMargin = props.pageSideMargin
				}
			end

			v8 = useCollectionLayoutParams(collectionItemSize2, state, false, v11)
		end
	end

	local count = 0

	if v7 then
		for k, v9 in v7 do
			if not v9.isBlank then
				count += 1
			end
		end
	end

	local v9 = useCollectionLayout(props.collectionItemSize)
	local v10 = v9.itemsPerRow

	if not v6 then
		v10 = v8.numColumns
	end

	local v11 = if v6 then v9.gutter else v8 and v8.columnGap or 0

	local v12 = if v6 then v9.verticalGap else v8 and v8.verticalPadding or 0

	local v13 = findAnalyticsField("componentType", props.analyticsContext.analyticsData or v5)
		or sduiBuilder.getComponentType(props.componentConfig, sduiContext)

	local v14, v15 = useCollectionAnalyticsContext(
		props.analyticsContext,
		v13,
		v10,
		count,
		sduiContext,
		props.startRow,
		props.componentConfig.__isClientBinding
	)

	local ref2 = React.useRef({})

	local v16, v17 = useCollectionImpressionsSignal(props.scrollViewPositionChangedSignal)

	local v18 = React.useCallback(function(p2, p3)
		if props.onCollectionViewabilityChanged then
			props.onCollectionViewabilityChanged()
		end

		if v17 then
			v17()
		end
	end, { v17, props.onCollectionViewabilityChanged })

	local impressionsTag = props.impressionsTag
		or getImpressionsTag(props.index, v15.current, sduiContext, props.debugName)
	local v19

	if fFlagLuaAppSduiGameDwell then
		local current = v15.current
		local dwellLoggingEnabled = props.dwellLoggingEnabled == true
		local useMemo = React.useMemo
		local function fn()
			if not dwellLoggingEnabled then
				return nil
			end

			local v21 = {
				pageContext = sduiContext.routeName or sduiContext.appPage,
				getCollectionData = function()
					return v15.current
				end,
				getItemData = function(p2)
					return ref2.current[p2]
				end,
				collectionItemSize = props.collectionItemSize,
				scrollViewPositionChangedSignal = 0
			}

			local v22 = if fFlagLuaAppSduiGameDwellDeferSend then props.scrollViewPositionChangedSignal else nil
			v21.scrollViewPositionChangedSignal = v22
			return (createGameDwellObserver(v21))
		end

		local routeName = sduiContext.routeName
		local appPage = sduiContext.appPage

		local collectionItemSize2 = props.collectionItemSize
		local scrollViewPositionChangedSignal = if fFlagLuaAppSduiGameDwellDeferSend then props.scrollViewPositionChangedSignal else nil
		local collectionId = if current then current.collectionId else nil
		local collectionPosition = if current then current.collectionPosition else nil
		local collectionComponentType = if current then current.collectionComponentType else nil
		local itemsPerRow = if current then current.itemsPerRow else nil
		local v21 = if current then current.startRowNumber else nil
		v19 = useMemo(fn, {
			dwellLoggingEnabled,
			routeName,
			appPage,
			v15,
			ref2,
			collectionItemSize2,
			scrollViewPositionChangedSignal,
			collectionId,
			collectionPosition,
			collectionComponentType,
			itemsPerRow,
			v21
		})
	end

	local v20 = React.useCallback(function(list)
		if v7 == nil or #v7 == 0 then
			if list and #list > 0 then
				local v21 = if v14 then sduiParseHelpers.stringifyValue(v14.analyticsData) else nil

				sduiContext.dependencies.logger.reportError(
					sduiErrors.SduiErrorType.FailedToLogImpressions,
					{
						componentType = "CollectionGrid",
						name = impressionsTag,
						message = `Failed to log impressions. No configs. indexes: {table.concat(list, ",")} analytics: {v21}`
					},
					sduiContext.appPage
				)
			end
		else
			assert(v7, "itemConfigs must exist")

			if
				(props.impressionEventName or not v15.current or v15.current.contentType ~= "Game")
				and not props.sendGameImpressions
			then
				reportUnifiedLoggingImpressions(
					sduiContext,
					list,
					ref2.current,
					v15.current,
					props.startRow,
					props.impressionEventName,
					props.skipItemImpressionsLog,
					impressionsTag
				)
				return
			end

			if v15.current and v15.current.contentType == "Game" then
				sendLegacyGameImpressionsForSdui(
					list,
					ref2.current,
					v7,
					v14,
					v15.current,
					props.startRow,
					sduiContext,
					props.sendGameImpressions,
					v15.current.itemsPerRow,
					impressionsTag
				)
			end

			reportUnifiedLoggingImpressions(sduiContext, list, ref2.current, v15.current)
		end
	end, {
		v7,
		props.startRow,
		sduiContext,
		v15,
		ref2,
		v14,
		props.sendGameImpressions,
		impressionsTag,
		props.impressionEventName,
		props.skipItemImpressionsLog
	})

	React.useLayoutEffect(function()
		if props.setLogImpressions then
			props.setLogImpressions(v20)
		end
	end, { v20, props.setLogImpressions })

	local scale = useTokens().Config.UI.Scale
	local v21

	if fFlagSduiPreferredTextSizeLineBudgets then
		v21 = usePreferredTextSizeLineBudget(props.preferredTextSizeLineCount)
	else
		v21 = nil
	end

	local useCallback = React.useCallback
	local function fn(p2)
		local v22 = p2 * props.itemHeightFromWidth.Scale + props.itemHeightFromWidth.Offset * scale + (v21 or 0)

		if fFlagLuaAppSduiFullBleedHero and props.maxItemHeight then
			return (math.min(v22, props.maxItemHeight * scale))
		end

		return v22
	end

	local itemHeightFromWidth = props.itemHeightFromWidth
	local v23 = if fFlagSduiPreferredTextSizeLineBudgets then v21 else nil
	local v24 = if fFlagLuaAppSduiFullBleedHero then props.maxItemHeight else nil
	local v25 = useCallback(fn, { itemHeightFromWidth, scale, v23, v24 })

	local useCallback2 = React.useCallback
	local function fn2(props2, p2, p3, p4)
		local v26

		if fFlagLuaAppSduiSearchResultsVideoPreview and sduiContext.videoPlaybackContext then
			v26 = getViewportAutoplayAnchorTileTag(p2)
		end

		if props2 and props2.isBlank then
			local createElement = React.createElement

			local tag = React.Tag

			if not fFlagLuaAppSduiSearchResultsVideoPreview then
				v26 = nil
			end

			return
				createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = p2,
					[tag] = v26
				}),
				"blank"
		else
			if not props2 then
				sduiContext.dependencies.logger.reportError(
					sduiErrors.SduiErrorType.NilItem,
					{
						componentType = "CollectionGrid",
						name = impressionsTag,
						message = `Nil item in SduiCollectionGrid.renderItem at index {p2}`
					},
					sduiContext.appPage
				)
				return React.createElement(React.Fragment), "nil"
			end

			local v27 = findAnalyticsField("componentType", props2.analyticsData or v5)
				or sduiBuilder.getComponentType(props2, sduiContext)

			if not v27 then
				sduiContext.dependencies.logger.reportError(
					sduiErrors.SduiErrorType.NilComponentType,
					{
						componentType = "CollectionGrid",
						name = impressionsTag,
						message = `Nil componentType in CollectionGrid.renderItem at index {p2}`
					},
					sduiContext.appPage
				)
				return React.createElement(React.Fragment), "nil"
			end

			local v28 = {
				itemPosition = p2,
				itemComponentType = v27,
				componentType = v27,
				topicContentsIndex = props2.realIndex,
				topicDataPosition = 0
			}
			local v29 = if fFlagSduiFixSearchTelemetry then props2.realIndex else nil
			v28.topicDataPosition = v29

			local current = ref2.current
			local buildAndValidateItemAnalyticsData = sduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData

			local analyticsData = props2.analyticsData

			local v33 = if fFlagSduiErrorPaths then props2.errorContext else nil
			current[p2] = buildAndValidateItemAnalyticsData(
				sduiContext,
				analyticsData,
				nil,
				v28,
				v27,
				nil,
				v33
			)
			local v34

			if fFlagLuaAppSduiSearchResultsVideoPreview and sduiContext.videoPlaybackContext then
				v34 = viewportAutoplayGridCellTag
			end

			local colSpan

			if
				fFlagLuaAppSduiSearchResultsVideoPreview
				and v34
				and props2.spanOverride
				and (props2.spanOverride.colSpan or 1) > 1
			then
				colSpan = props2.spanOverride.colSpan
			end

			local sduiComponentWrapper = getSduiComponentWrapper(props2)
			local createElement = React.createElement
			local v35 = {
				componentConfig = props2,
				sduiContext = sduiContext,
				parentAnalyticsContext = 0,
				extraLocalProps = 0,
				debugName = 0,
				localAnalyticsData = 0
			}

			local v36 = if not props2.__isClientBinding then v14 else nil
			v35.parentAnalyticsContext = v36
			local v37 = {
				scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal,
				verticalScrollingFrameRef = props.verticalScrollingFrameRef,
				index = p2,
				selectionOrder = 0,
				alignmentType = 0,
				cellVerticalPadding = 0
			}

			local v38 = if not (props.disableSelectionOrder or not props.selectionOrderBase) then props.selectionOrderBase + p2 else nil
			v37.selectionOrder = v38

			local v39 = if props2.spanOverride ~= nil then props2.spanOverride.alignmentType else nil
			v37.alignmentType = v39
			local v40 = if props2.spanOverride ~= nil then v12 else nil
			v37.cellVerticalPadding = v40
			v35.extraLocalProps = v37

			v35.debugName = `{v27}_{p2}`
			v35.localAnalyticsData = v28
			local element = createElement(sduiComponentWrapper, v35)

			local createElement2 = React.createElement
			local v42 = {
				index = p2,
				impressionsTag = impressionsTag,
				size = p3,
				zIndex = -p2,
				innerWrapperSize = 0,
				tag = 0,
				autoplayColSpan = 0,
				autoplayCellHorizontalPadding = 0
			}
			local udim

			if props2.spanOverride ~= nil then
				local spanOverride = props2.spanOverride
				local colSpan2 = spanOverride.colSpan or 1
				local rowSpan = spanOverride.rowSpan or 1
				udim = UDim2.new(colSpan2, v11 * (colSpan2 - 1), rowSpan, v12 * (rowSpan - 1))
			end

			v42.innerWrapperSize = udim

			local v43 = if fFlagLuaAppSduiSearchResultsVideoPreview then combineReactTags(v26, v34) else nil
			v42.tag = v43

			v42.autoplayColSpan = if fFlagLuaAppSduiSearchResultsVideoPreview then colSpan else nil
			local v45 = if fFlagLuaAppSduiSearchResultsVideoPreview and colSpan then v11 else nil
			v42.autoplayCellHorizontalPadding = v45
			return createElement2(SduiCollectionItem, v42, { Item = element }), v27 or "unknown"
		end
	end

	local analyticsContext = props.analyticsContext
	local scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal
	local verticalScrollingFrameRef = props.verticalScrollingFrameRef

	local index = props.index
	local disableSelectionOrder = props.disableSelectionOrder
	local selectionOrderBase = props.selectionOrderBase

	local v27 = if fFlagLuaAppSduiSearchResultsVideoPreview then sduiContext.videoPlaybackContext else nil
	local v28 = useCallback2(fn2, {
		sduiContext,
		analyticsContext,
		scrollViewPositionChangedSignal,
		verticalScrollingFrameRef,
		v14,
		impressionsTag,
		index,
		disableSelectionOrder,
		selectionOrderBase,
		v11,
		v12,
		v27
	})

	local v29 = React.useMemo(function()
		local result

		if props.children then
			result = {}

			for k, child in props.children do
				result[k] = React.cloneElement(child, { parentAnalyticsContext = v14 })
			end
		end

		return result
	end, { v14, props.children })

	local v30 = React.useMemo(function()
		if props.headerComponent then
			return React.cloneElement(props.headerComponent, {
				parentAnalyticsContext = v14
			})
		end

		return nil
	end, { v14, props.headerComponent })

	local v31 = React.useMemo(function()
		if props.focusNavActionsComponent then
			return React.cloneElement(props.focusNavActionsComponent, {
				parentAnalyticsContext = v14,
				extraLocalProps = { guiObject = state }
			})
		end

		return nil
	end, { v14, props.focusNavActionsComponent, state })

	local v33 = if v6 then props.collectionItemSize else nil
	local v32 = {
		collectionItemSize = v33,
		verticalScrollingFrameRef = props.verticalScrollingFrameRef,
		containerRef = setState,
		getItemHeight = v25,
		items = v7,
		renderItem = v28,
		numColumns = 0,
		columnGap = 0,
		sideMargin = 0,
		onViewableItemsChanged = 0,
		LayoutOrder = 0,
		verticalPadding = 0,
		disableRelativeGap = true,
		headerComponent = 0,
		testId = 0,
		onReachedThresholdFromEnd = 0,
		thresholdRowsFromBottom = 0,
		maxNumRows = 0
	}

	local v34 = if not v6 then v8.numColumns else nil
	v32.numColumns = v34
	local v35 = if not v6 then v8.columnGap else nil
	v32.columnGap = v35
	local v36 = if not v6 then v8.sideMargin else nil
	v32.sideMargin = v36
	v32.onViewableItemsChanged = v18
	v32.LayoutOrder = layoutOrder
	local v37 = if not v6 then v8.verticalPadding else nil
	v32.verticalPadding = v37

	v32.headerComponent = v30
	v32.testId = not props.testId and "--sdui-collection-grid" or props.testId
	v32.onReachedThresholdFromEnd = props.onReachedThresholdFromEnd
	v32.thresholdRowsFromBottom = props.thresholdRowsFromBottom
	v32.maxNumRows = props.maxNumRows

	local createElement = React.createElement
	local fragment = React.Fragment

	local join = Cryo.Dictionary.join
	local v41

	if
		fFlagSduiCollectionGridRevealRows
		and (props.initialFeedVisibleRows ~= nil or props.visibleRowsPerReveal ~= nil)
		and props.setDisplayedRowCount ~= nil
		and props.revealRowsComponent ~= nil
	then
		v41 = React.createElement(SduiCollectionGridRevealRows, {
			gridProps = v32,
			sduiContext = props.sduiContext,
			analyticsContext = props.analyticsContext,
			itemCount = #v7,
			itemsPerRow = v10,
			maxNumRows = props.maxNumRows,
			initialFeedVisibleRows = props.initialFeedVisibleRows,
			visibleRowsPerReveal = props.visibleRowsPerReveal,
			startRow = props.startRow,
			setDisplayedRowCount = props.setDisplayedRowCount,
			revealRowsComponent = props.revealRowsComponent,
			containerFrame = state,
			setContainerFrame = setState
		})
	else
		v41 = React.createElement(collectionGrid, v32)
	end

	local v42

	if not props.disableImpressionsDetector then
		local createElement2 = React.createElement
		local v44 = {
			waitForProp = props.startRow,
			maxUpdatesToDelay = props.numUpdatesToDelayImpressions,
			wrappedComponent = 0
		}
		local v45

		if props.shouldUseFrameBoundsForImpressions then
			local createElement3 = React.createElement
			local v47 = {
				parentRef = ref,
				pageContext = sduiContext.routeName or sduiContext.appPage,
				impressionsTag = impressionsTag,
				scrollViewPositionChangedSignal = v16,
				sendImpressions = v20,
				dataUpdatedTimestamp = props.sduiContext.dataUpdatedTimestamp,
				visibilityObserver = 0
			}

			if not fFlagLuaAppSduiGameDwell then
				v19 = nil
			end

			v47.visibilityObserver = v19
			v45 = createElement3(frameBoundsImpressionsTracker, v47)
		else
			local createElement3 = React.createElement
			local v47 = {
				parentRef = ref,
				pageContext = sduiContext.routeName or sduiContext.appPage,
				impressionsTag = impressionsTag,
				scrollViewPositionChangedSignal = v16,
				sendImpressions = v20,
				dataUpdatedTimestamp = props.sduiContext.dataUpdatedTimestamp,
				visibilityObserver = 0
			}

			if not fFlagLuaAppSduiGameDwell then
				v19 = nil
			end

			v47.visibilityObserver = v19
			v45 = createElement3(screenSizeImpressionsTracker, v47)
		end

		v44.wrappedComponent = v45
		v42 = createElement2(waitForPropWrapper, v44)
	end

	return createElement(
		fragment,
		nil,
		join(v29 or v5, {
			CollectionGrid = v41,
			ImpressionDetector = v42,
			FocusNavActions = v31
		})
	)
end

return React.memo(SduiCollectionGrid)
