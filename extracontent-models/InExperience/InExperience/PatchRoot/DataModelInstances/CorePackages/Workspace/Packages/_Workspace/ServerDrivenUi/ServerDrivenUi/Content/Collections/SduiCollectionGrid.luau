local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local parent = ServerDrivenUi.Parent
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiErrorPaths = SharedFlags.FFlagSduiErrorPaths

local React = require(parent.React)
require(parent.AppCommonLib)
local Cryo = require(parent.Cryo)
local SignalsReact = require(parent.SignalsReact)
local CollectionViews = require(parent.CollectionViews)
local CollectionGrid = CollectionViews.CollectionGrid
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local useCollectionLayout = CollectionViews.useCollectionLayout
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local GameCollections = require(parent.GameCollections)
local WaitForPropWrapper = GameCollections.WaitForPropWrapper
local Impressions = require(parent.Impressions)
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local usePreferredTextSizeLineBudget = SduiSharedUtilities.usePreferredTextSizeLineBudget

local SduiCoreSystem = require(parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local getImpressionsTag = require(ServerDrivenUi.Analytics.getImpressionsTag)
local sendLegacyGameImpressionsForSdui = require(ServerDrivenUi.Analytics.sendLegacyGameImpressionsForSdui)
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiCollectionAnalyticsBuilder = SduiCoreSystem.SduiCollectionAnalyticsBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper

local SduiCollectionItem = require(ServerDrivenUi.Content.Collections.SduiCollectionItem)
local SduiCollectionGridRevealRows = require(ServerDrivenUi.Content.Collections.SduiCollectionGridRevealRows)
local VideoUtils = require(parent.VideoUtils)
local getViewportAutoplayAnchorTileTag = VideoUtils.getViewportAutoplayAnchorTileTag
local VideoUtils2 = require(parent.VideoUtils)
local ViewportAutoplayGridCellTag = VideoUtils2.ViewportAutoplayGridCellTag
local RoactUtils = require(parent.RoactUtils)
local combineReactTags = RoactUtils.combineReactTags
local SduiSharedContent = require(parent.SduiSharedContent)
local useCollectionAnalyticsContext = SduiSharedContent.useCollectionAnalyticsContext
local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local createGameDwellObserver = DiscoveryAnalytics.Dwell.createGameDwellObserver

local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppLayoutParamsInContext = SharedFlags2.FFlagLuaAppLayoutParamsInContext
local SharedFlags3 = require(parent.SharedFlags)
local FFlagLuaAppCompositionAlways = SharedFlags3.FFlagLuaAppCompositionAlways
local SharedFlags4 = require(parent.SharedFlags)
local FFlagSduiFixSearchTelemetry = SharedFlags4.FFlagSduiFixSearchTelemetry
local SharedFlags5 = require(parent.SharedFlags)
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlags5.FFlagSduiPreferredTextSizeLineBudgets
local SharedFlags6 = require(parent.SharedFlags)
local FFlagSduiCollectionGridRevealRows = SharedFlags6.FFlagSduiCollectionGridRevealRows
local SharedFlags7 = require(parent.SharedFlags)
local FFlagLuaAppSduiSearchResultsVideoPreview = SharedFlags7.FFlagLuaAppSduiSearchResultsVideoPreview
local SharedFlags8 = require(parent.SharedFlags)
local FFlagLuaAppSduiFullBleedHero = SharedFlags8.FFlagLuaAppSduiFullBleedHero
local SharedFlags9 = require(parent.SharedFlags)
local FFlagLuaAppSduiGameDwell = SharedFlags9.FFlagLuaAppSduiGameDwell
local SharedFlags10 = require(parent.SharedFlags)
local FFlagLuaAppSduiGameDwellDeferSend = SharedFlags10.FFlagLuaAppSduiGameDwellDeferSend

local function cellSizeFromSpan(spanOverride, p: number, p2: number) -- 1 equivalent call inferred from this helper
	local colSpan = spanOverride.colSpan or 1
	local rowSpan = spanOverride.rowSpan or 1
	return UDim2.new(colSpan, p * (colSpan - 1), rowSpan, p2 * (rowSpan - 1))
end

local v = {}

local function SduiCollectionGrid(props)
	local v2 = FFlagLuaAppCompositionAlways or props.appCompositionEnabled or props.sduiContext.appCompositionEnabled

	local layoutOrder = props.layoutOrder
	local sduiContext = props.sduiContext

	local items = React.useMemo(function()
		if props.items == nil then
			return v
		end

		for _, item in props.items do
			if props.itemTemplateKey and item.templateKey == nil then
				item.templateKey = props.itemTemplateKey
			end
		end

		return props.items
	end, { props.items, props.itemTemplateKey })

	local state, setState = React.useState(nil)
	local ref = React.useRef(nil)
	ref.current = state
	local v3

	if not FFlagLuaAppCompositionAlways then
		if FFlagLuaAppLayoutParamsInContext then
			local v4 = React.useCallback(function(p)
				return sduiContext.getPageLayoutConfig(props.collectionItemSize)(p)
			end, { props.collectionItemSize, sduiContext.getPageLayoutConfig })
			v3 = SignalsReact.useSignalState(v4)
		else
			local collectionItemSize = props.collectionItemSize or CollectionItemSize.Small
			local v4

			if props.layoutOverrides then
				v4 = Cryo.Dictionary.join(props.layoutOverrides, {
					overrideLoadMoreThreshold = 1e999,
					sideMargin = props.pageSideMargin
				})
			else
				v4 = { overrideLoadMoreThreshold = 1e999, sideMargin = props.pageSideMargin }
			end

			v3 = useCollectionLayoutParams(collectionItemSize, state, false, v4)
		end
	end

	local count = 0

	if items then
		for _, v4 in items do
			if not v4.isBlank then
				count += 1
			end
		end
	end

	local v4 = useCollectionLayout(props.collectionItemSize)
	local itemsPerRow2 = v4.itemsPerRow

	if not v2 then
		itemsPerRow2 = v3.numColumns
	end

	local v5

	if v2 then
		v5 = v4.gutter
	else
		v5 = v3 and v3.columnGap or 0
	end

	local v6

	if v2 then
		v6 = v4.verticalGap
	else
		v6 = v3 and v3.verticalPadding or 0
	end

	local v7 = findAnalyticsField("componentType", props.analyticsContext.analyticsData or v)
		or SduiBuilder.getComponentType(props.componentConfig, sduiContext)

	local parentAnalyticsContext, v8 = useCollectionAnalyticsContext(
		props.analyticsContext,
		v7,
		itemsPerRow2,
		count,
		sduiContext,
		props.startRow,
		props.componentConfig.__isClientBinding
	)

	local ref2 = React.useRef({})

	local scrollViewPositionChangedSignal2, v9 = useCollectionImpressionsSignal(props.scrollViewPositionChangedSignal)

	local onViewableItemsChanged = React.useCallback(function(_: number, _: number)
		if props.onCollectionViewabilityChanged then
			props.onCollectionViewabilityChanged()
		end

		if v9 then
			v9()
		end
	end, { v9, props.onCollectionViewabilityChanged })

	local impressionsTag = props.impressionsTag
		or getImpressionsTag(props.index, v8.current, sduiContext, props.debugName)
	local visibilityObserver

	if FFlagLuaAppSduiGameDwell then
		local current = v8.current
		local dwellLoggingEnabled = props.dwellLoggingEnabled == true
		local useMemo = React.useMemo
		local function fn()
			if not dwellLoggingEnabled then
				return nil
			end

			local v10 = {
				pageContext = sduiContext.routeName or sduiContext.appPage,
				getCollectionData = function()
					return v8.current
				end,
				getItemData = function(p: number)
					return ref2.current[p]
				end,
				collectionItemSize = props.collectionItemSize,
				scrollViewPositionChangedSignal = 0
			}
			local scrollViewPositionChangedSignal

			if FFlagLuaAppSduiGameDwellDeferSend then
				scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal
			end

			v10.scrollViewPositionChangedSignal = scrollViewPositionChangedSignal
			return (createGameDwellObserver(v10))
		end

		local routeName = sduiContext.routeName
		local appPage = sduiContext.appPage

		local collectionItemSize = props.collectionItemSize
		local scrollViewPositionChangedSignal

		if FFlagLuaAppSduiGameDwellDeferSend then
			scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal
		end

		local collectionId

		if current then
			collectionId = current.collectionId
		end

		local collectionPosition

		if current then
			collectionPosition = current.collectionPosition
		end

		local collectionComponentType

		if current then
			collectionComponentType = current.collectionComponentType
		end

		local itemsPerRow

		if current then
			itemsPerRow = current.itemsPerRow
		end

		local v10

		if current then
			v10 = current.startRowNumber
		end

		visibilityObserver = useMemo(fn, {
			dwellLoggingEnabled,
			routeName,
			appPage,
			v8,
			ref2,
			collectionItemSize,
			scrollViewPositionChangedSignal,
			collectionId,
			collectionPosition,
			collectionComponentType,
			itemsPerRow,
			v10
		})
	end

	local sendImpressions = React.useCallback(function(list)
		if items == nil or #items == 0 then
			if list and #list > 0 then
				local v10

				if parentAnalyticsContext then
					v10 = SduiParseHelpers.stringifyValue(parentAnalyticsContext.analyticsData)
				end

				sduiContext.dependencies.logger.reportError(
					SduiErrors.SduiErrorType.FailedToLogImpressions,
					{
						componentType = "CollectionGrid",
						name = impressionsTag,
						message = `Failed to log impressions. No configs. indexes: {table.concat(list, ",")} analytics: {v10}`
					},
					sduiContext.appPage
				)
			end
		else
			assert(items, "itemConfigs must exist")

			if
				(props.impressionEventName or not v8.current or v8.current.contentType ~= "Game")
				and not props.sendGameImpressions
			then
				reportUnifiedLoggingImpressions(
					sduiContext,
					list,
					ref2.current,
					v8.current,
					props.startRow,
					props.impressionEventName,
					props.skipItemImpressionsLog,
					impressionsTag
				)
				return
			end

			if v8.current and v8.current.contentType == "Game" then
				sendLegacyGameImpressionsForSdui(
					list,
					ref2.current,
					items,
					parentAnalyticsContext,
					v8.current,
					props.startRow,
					sduiContext,
					props.sendGameImpressions,
					v8.current.itemsPerRow,
					impressionsTag
				)
			end

			reportUnifiedLoggingImpressions(sduiContext, list, ref2.current, v8.current)
		end
	end, {
		items,
		props.startRow,
		sduiContext,
		v8,
		ref2,
		parentAnalyticsContext,
		props.sendGameImpressions,
		impressionsTag,
		props.impressionEventName,
		props.skipItemImpressionsLog
	})

	React.useLayoutEffect(function()
		if props.setLogImpressions then
			props.setLogImpressions(sendImpressions)
		end
	end, { sendImpressions, props.setLogImpressions })

	local scale = useTokens().Config.UI.Scale
	local v10

	if FFlagSduiPreferredTextSizeLineBudgets then
		v10 = usePreferredTextSizeLineBudget(props.preferredTextSizeLineCount)
	else
		v10 = nil
	end

	local useCallback = React.useCallback
	local function fn(p: number)
		local v11 = p * props.itemHeightFromWidth.Scale + props.itemHeightFromWidth.Offset * scale + (v10 or 0)

		if FFlagLuaAppSduiFullBleedHero and props.maxItemHeight then
			return (math.min(v11, props.maxItemHeight * scale))
		end

		return v11
	end

	local itemHeightFromWidth = props.itemHeightFromWidth
	local v11

	if FFlagSduiPreferredTextSizeLineBudgets then
		v11 = v10
	end

	local v12

	if FFlagLuaAppSduiFullBleedHero then
		v12 = props.maxItemHeight
	end

	local getItemHeight = useCallback(fn, { itemHeightFromWidth, scale, v11, v12 })

	local useCallback2 = React.useCallback
	local function fn2(props2, p: number, size, _: number?)
		local v13

		if FFlagLuaAppSduiSearchResultsVideoPreview and sduiContext.videoPlaybackContext then
			v13 = getViewportAutoplayAnchorTileTag(p)
		end

		if props2 and props2.isBlank then
			local createElement = React.createElement

			local tag = React.Tag

			if not FFlagLuaAppSduiSearchResultsVideoPreview then
				v13 = nil
			end

			return createElement("Frame", {
				BackgroundTransparency = 1,
				LayoutOrder = p,
				[tag] = v13
			}), "blank"
		else
			if not props2 then
				sduiContext.dependencies.logger.reportError(
					SduiErrors.SduiErrorType.NilItem,
					{
						componentType = "CollectionGrid",
						name = impressionsTag,
						message = `Nil item in SduiCollectionGrid.renderItem at index {p}`
					},
					sduiContext.appPage
				)
				return React.createElement(React.Fragment), "nil"
			end

			local v14 = findAnalyticsField("componentType", props2.analyticsData or v)
				or SduiBuilder.getComponentType(props2, sduiContext)

			if not v14 then
				sduiContext.dependencies.logger.reportError(
					SduiErrors.SduiErrorType.NilComponentType,
					{
						componentType = "CollectionGrid",
						name = impressionsTag,
						message = `Nil componentType in CollectionGrid.renderItem at index {p}`
					},
					sduiContext.appPage
				)
				return React.createElement(React.Fragment), "nil"
			end

			local localAnalyticsData = {
				itemPosition = p,
				itemComponentType = v14,
				componentType = v14,
				topicContentsIndex = props2.realIndex,
				topicDataPosition = 0
			}
			local topicDataPosition

			if FFlagSduiFixSearchTelemetry then
				topicDataPosition = props2.realIndex
			end

			localAnalyticsData.topicDataPosition = topicDataPosition

			local current = ref2.current
			local buildAndValidateItemAnalyticsData = SduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData

			local analyticsData = props2.analyticsData
			local v15

			if FFlagSduiErrorPaths then
				v15 = props2.errorContext
			end

			current[p] = buildAndValidateItemAnalyticsData(
				sduiContext,
				analyticsData,
				nil,
				localAnalyticsData,
				v14,
				nil,
				v15
			)
			local v16

			if FFlagLuaAppSduiSearchResultsVideoPreview and sduiContext.videoPlaybackContext then
				v16 = ViewportAutoplayGridCellTag
			end

			local colSpan

			if
				FFlagLuaAppSduiSearchResultsVideoPreview
				and v16
				and props2.spanOverride
				and (props2.spanOverride.colSpan or 1) > 1
			then
				colSpan = props2.spanOverride.colSpan
			end

			local sduiComponentWrapper = getSduiComponentWrapper(props2)
			local createElement = React.createElement
			local v17 = {
				componentConfig = props2,
				sduiContext = sduiContext,
				parentAnalyticsContext = 0,
				extraLocalProps = 0,
				debugName = 0,
				localAnalyticsData = 0
			}
			local parentAnalyticsContext2

			if not props2.__isClientBinding then
				parentAnalyticsContext2 = parentAnalyticsContext
			end

			v17.parentAnalyticsContext = parentAnalyticsContext2
			local extraLocalProps = {
				scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal,
				verticalScrollingFrameRef = props.verticalScrollingFrameRef,
				index = p,
				selectionOrder = 0,
				alignmentType = 0,
				cellVerticalPadding = 0
			}
			local selectionOrder

			if not (props.disableSelectionOrder or not props.selectionOrderBase) then
				selectionOrder = props.selectionOrderBase + p
			end

			extraLocalProps.selectionOrder = selectionOrder
			local alignmentType

			if props2.spanOverride ~= nil then
				alignmentType = props2.spanOverride.alignmentType
			end

			extraLocalProps.alignmentType = alignmentType
			local cellVerticalPadding

			if props2.spanOverride ~= nil then
				cellVerticalPadding = v6
			end

			extraLocalProps.cellVerticalPadding = cellVerticalPadding
			v17.extraLocalProps = extraLocalProps

			v17.debugName = `{v14}_{p}`
			v17.localAnalyticsData = localAnalyticsData
			local element = createElement(sduiComponentWrapper, v17)

			local createElement2 = React.createElement
			local v18 = {
				index = p,
				impressionsTag = impressionsTag,
				size = size,
				zIndex = -p,
				innerWrapperSize = 0,
				tag = 0,
				autoplayColSpan = 0,
				autoplayCellHorizontalPadding = 0
			}
			local innerWrapperSize

			if props2.spanOverride ~= nil then
				innerWrapperSize = cellSizeFromSpan(props2.spanOverride, v5, v6) -- inferred equivalent call
			end

			v18.innerWrapperSize = innerWrapperSize
			local tag

			if FFlagLuaAppSduiSearchResultsVideoPreview then
				tag = combineReactTags(v13, v16)
			end

			v18.tag = tag
			local autoplayColSpan

			if FFlagLuaAppSduiSearchResultsVideoPreview then
				autoplayColSpan = colSpan
			end

			v18.autoplayColSpan = autoplayColSpan
			local autoplayCellHorizontalPadding

			if FFlagLuaAppSduiSearchResultsVideoPreview and colSpan then
				autoplayCellHorizontalPadding = v5
			end

			v18.autoplayCellHorizontalPadding = autoplayCellHorizontalPadding
			return createElement2(SduiCollectionItem, v18, { Item = element }), v14 or "unknown"
		end
	end

	local analyticsContext = props.analyticsContext
	local scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal
	local verticalScrollingFrameRef = props.verticalScrollingFrameRef

	local index = props.index
	local disableSelectionOrder = props.disableSelectionOrder
	local selectionOrderBase = props.selectionOrderBase
	local v13

	if FFlagLuaAppSduiSearchResultsVideoPreview then
		v13 = sduiContext.videoPlaybackContext
	end

	local renderItem = useCallback2(fn2, {
		sduiContext,
		analyticsContext,
		scrollViewPositionChangedSignal,
		verticalScrollingFrameRef,
		parentAnalyticsContext,
		impressionsTag,
		index,
		disableSelectionOrder,
		selectionOrderBase,
		v5,
		v6,
		v13
	})

	local v14 = React.useMemo(function()
		local result

		if props.children then
			result = {}

			for k, child in props.children do
				result[k] = React.cloneElement(child, {
					parentAnalyticsContext = parentAnalyticsContext
				})
			end
		end

		return result
	end, { parentAnalyticsContext, props.children })

	local headerComponent = React.useMemo(function()
		if props.headerComponent then
			return React.cloneElement(props.headerComponent, {
				parentAnalyticsContext = parentAnalyticsContext
			})
		end

		return nil
	end, { parentAnalyticsContext, props.headerComponent })

	local focusNavActions = React.useMemo(function()
		if props.focusNavActionsComponent then
			return React.cloneElement(props.focusNavActionsComponent, {
				parentAnalyticsContext = parentAnalyticsContext,
				extraLocalProps = { guiObject = state }
			})
		end

		return nil
	end, { parentAnalyticsContext, props.focusNavActionsComponent, state })
	local collectionItemSize

	if v2 then
		collectionItemSize = props.collectionItemSize
	end

	local gridProps = {
		collectionItemSize = collectionItemSize,
		verticalScrollingFrameRef = props.verticalScrollingFrameRef,
		containerRef = setState,
		getItemHeight = getItemHeight,
		items = items,
		renderItem = renderItem,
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
	local numColumns

	if not v2 then
		numColumns = v3.numColumns
	end

	gridProps.numColumns = numColumns
	local columnGap

	if not v2 then
		columnGap = v3.columnGap
	end

	gridProps.columnGap = columnGap
	local sideMargin

	if not v2 then
		sideMargin = v3.sideMargin
	end

	gridProps.sideMargin = sideMargin
	gridProps.onViewableItemsChanged = onViewableItemsChanged
	gridProps.LayoutOrder = layoutOrder
	local verticalPadding

	if not v2 then
		verticalPadding = v3.verticalPadding
	end

	gridProps.verticalPadding = verticalPadding

	gridProps.headerComponent = headerComponent
	gridProps.testId = not props.testId and "--sdui-collection-grid" or props.testId
	gridProps.onReachedThresholdFromEnd = props.onReachedThresholdFromEnd
	gridProps.thresholdRowsFromBottom = props.thresholdRowsFromBottom
	gridProps.maxNumRows = props.maxNumRows

	local createElement = React.createElement
	local fragment = React.Fragment

	local join = Cryo.Dictionary.join
	local collectionGrid

	if
		FFlagSduiCollectionGridRevealRows
		and (props.initialFeedVisibleRows ~= nil or props.visibleRowsPerReveal ~= nil)
		and props.setDisplayedRowCount ~= nil
		and props.revealRowsComponent ~= nil
	then
		collectionGrid = React.createElement(SduiCollectionGridRevealRows, {
			gridProps = gridProps,
			sduiContext = props.sduiContext,
			analyticsContext = props.analyticsContext,
			itemCount = #items,
			itemsPerRow = itemsPerRow2,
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
		collectionGrid = React.createElement(CollectionGrid, gridProps)
	end

	local impressionDetector

	if not props.disableImpressionsDetector then
		local createElement2 = React.createElement
		local v15 = {
			waitForProp = props.startRow,
			maxUpdatesToDelay = props.numUpdatesToDelayImpressions,
			wrappedComponent = 0
		}
		local wrappedComponent

		if props.shouldUseFrameBoundsForImpressions then
			local createElement3 = React.createElement
			local v16 = {
				parentRef = ref,
				pageContext = sduiContext.routeName or sduiContext.appPage,
				impressionsTag = impressionsTag,
				scrollViewPositionChangedSignal = scrollViewPositionChangedSignal2,
				sendImpressions = sendImpressions,
				dataUpdatedTimestamp = props.sduiContext.dataUpdatedTimestamp,
				visibilityObserver = 0
			}

			if not FFlagLuaAppSduiGameDwell then
				visibilityObserver = nil
			end

			v16.visibilityObserver = visibilityObserver
			wrappedComponent = createElement3(FrameBoundsImpressionsTracker, v16)
		else
			local createElement3 = React.createElement
			local v16 = {
				parentRef = ref,
				pageContext = sduiContext.routeName or sduiContext.appPage,
				impressionsTag = impressionsTag,
				scrollViewPositionChangedSignal = scrollViewPositionChangedSignal2,
				sendImpressions = sendImpressions,
				dataUpdatedTimestamp = props.sduiContext.dataUpdatedTimestamp,
				visibilityObserver = 0
			}

			if not FFlagLuaAppSduiGameDwell then
				visibilityObserver = nil
			end

			v16.visibilityObserver = visibilityObserver
			wrappedComponent = createElement3(ScreenSizeImpressionsTracker, v16)
		end

		v15.wrappedComponent = wrappedComponent
		impressionDetector = createElement2(WaitForPropWrapper, v15)
	end

	return createElement(
		fragment,
		nil,
		join(v14 or v, {
			CollectionGrid = collectionGrid,
			ImpressionDetector = impressionDetector,
			FocusNavActions = focusNavActions
		})
	)
end

return React.memo(SduiCollectionGrid)
