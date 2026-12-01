local module = require("@luauforge/bundled/dBZ")
local module2 = require("@luauforge/bundled/dBl")
local roactAnalyticsCommonGameEvents = module2.RoactAnalyticsCommonGameEvents
local roactAnalytics = module2.RoactAnalytics
local appEventIngestService = module2.AppEventIngestService
local module3 = require("@luauforge/bundled/dAE")
local module4 = require("@luauforge/bundled/dAe")
require("@luauforge/bundled/dAZ")
local useSelector = require("@luauforge/bundled/dCw").Hooks.RoactRodux.useSelector
local gameSortImpressionsDetector = require("@luauforge/bundled/dCz").GameSortImpressionsDetector
local sendGameImpressions = require("@luauforge/bundled/dCz").SendGameImpressions
local waitForPropWrapper = require("@luauforge/bundled/dCz").WaitForPropWrapper
local useRoactService = require("@luauforge/bundled/dCq").useRoactService
local useLocalization = require("@luauforge/bundled/dBQ").Hooks.useLocalization
local appPage = require("@luauforge/bundled/dBo").AppPage
local searchTypes = require("@luauforge/bundled/dBo").SearchTypes
local module5 = require("@luauforge/bundled/dAp")
local gamePlayIntent = module5.Events.gamePlayIntent
local context = module5.Constants.Context
local module6 = require("@luauforge/bundled/dBm")
local gameTileConstants = module6.GameTileConstants
local getGameTileCollectionItemSize = module6.getGameTileCollectionItemSize
local layoutConfig = require("@luauforge/bundled/dBo").LayoutConfig
local useResponsiveLayout = require("@luauforge/bundled/dBe").Core.Layout.Responsive.useResponsiveLayout
local module7 = require("@luauforge/bundled/dFB")
local omniFeedConstants = require("@luauforge/bundled/dAo").OmniFeedConstants
local useTokens = require("@luauforge/bundled/dCh").Hooks.useTokens
local useAppPolicy = require("@luauforge/bundled/dBO").useAppPolicy
local isInContextRecommendationsEnabled = require("@luauforge/bundled/dFE").isInContextRecommendationsEnabled

local module8 = require("@luauforge/bundled/dFC")
local module9 = require("@luauforge/bundled/dFu")
local module10 = require("@luauforge/bundled/dCn")
local module11 = require("@luauforge/bundled/dFF")
local module12 = require("@luauforge/bundled/dFH")

local module13 = require("@luauforge/bundled/dDf")

local module14 = require("@luauforge/bundled/dFs")
local module15 = require("@luauforge/bundled/dCs")
local collectionItemSize = module15.CollectionViewTypes.CollectionItemSize
local usePageSideMargin = module15.usePageSideMargin
local module16 = require("@luauforge/bundled/dCz")
local usePersonalizedRecommendationsMenuItems = module16.usePersonalizedRecommendationsMenuItems
local gameCollectionGrid = module16.GameCollectionGrid
local gameCollectionItemBuilder = module16.GameCollectionItemBuilder
local gameCollectionItemTypes = module16.GameCollectionItemTypes
local placeholderGameGrid = module16.PlaceholderGameGrid
local fIntGameGridFlexFeedItemTileNumPerFeed = require("@luauforge/bundled/dAL").FIntGameGridFlexFeedItemTileNumPerFeed
local fIntLuaAppDelayImpressionsMaxUpdates = require("@luauforge/bundled/dAL").FIntLuaAppDelayImpressionsMaxUpdates

local fFlagLuaAppLayoutParamsInContext = require("@luauforge/bundled/dAL").FFlagLuaAppLayoutParamsInContext
local fFlagLuaAppCompositionAlways = require("@luauforge/bundled/dAL").FFlagLuaAppCompositionAlways
local fFlagSignalsNavP3fGameDetails = require("@luauforge/bundled/dAL").FFlagSignalsNavP3fGameDetails
local fFlagLuaAppDemoModePlayButtonTelemetry = require("@luauforge/bundled/dAL").FFlagLuaAppDemoModePlayButtonTelemetry
local getLegacyNavigationStore

if fFlagSignalsNavP3fGameDetails then
	getLegacyNavigationStore = require("@luauforge/bundled/dFG").GetLegacyNavigationStore
else
	getLegacyNavigationStore = nil
end

local fFlagLuaAppEnableNxMRoduxApportioning = require("@luauforge/bundled/dAL").FFlagLuaAppEnableNxMRoduxApportioning

local fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint = require("@luauforge/bundled/dAL").FFlagLuaAppSearchPersonalizedRecommendationsEntryPoint

local v5 = {}
local v6 = {}

local function getEligiblePersonalizationSurfaceKey(value, p2)
	if p2 and typeof(value) == "string" and value ~= "" then
		return value
	end

	return nil
end

local function createMenuOnlyHeader(p2, showHeader, gamesTitle, p3)
	if p2 == nil or showHeader ~= nil then
		return nil
	end

	return module.createElement(module15.CollectionHeader, {
		LayoutOrder = 1,
		title = gamesTitle,
		titleTypography = p3.Typography.HeadingSmall,
		menuItems = p2,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	})
end

return function(data)
	local searchUuid = data.searchUuid
	local feedItemPosition = data[module9.key].feedItemPosition

	local v7 = fFlagLuaAppCompositionAlways and true or data[module9.key].appCompositionEnabled

	local topicLayoutData = data.topicLayoutData or v5
	local v8 = topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.ContainedTile]
	local v9 = topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.ComponentType]
	local v10 = v9 == omniFeedConstants.ComponentTypeDataKeys.GridTile
	local v11 = topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EnableCollectionGrid] or v10

	local v12 = useTokens()
	local v13 = useAppPolicy(function(p2)
		return p2.useGridPageLayout()
	end)
	local v14

	if fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then
		v14 = useAppPolicy(function(p2)
			return isInContextRecommendationsEnabled.isInContextRecommendationsEnabled(
				p2,
				isInContextRecommendationsEnabled.Surface.SearchOmnisearchExperiences
			)
		end)
	end

	local xxLarge = if v10 and not v8 and v13 then v12.Padding.XXLarge else nil

	local v15 = module.useMemo(function()
		return { verticalPadding = xxLarge }
	end, { xxLarge })

	local v16 = useRoactService(roactAnalyticsCommonGameEvents)
	local v17 = useRoactService(roactAnalytics)
	local v18 = useRoactService(appEventIngestService)
	local ref = module.useRef(nil)

	local v19 = if not v11 then `SearchResults_{searchUuid}_{data.topicId}_{feedItemPosition}` else nil
	local v20 = useSelector(function(p2)
		return p2.Search.SearchesInGames[searchUuid]
	end)
	local v21

	if fFlagSignalsNavP3fGameDetails then
		v21 = getLegacyNavigationStore(false).getCurrentPageName(false)
	else
		v21 = useSelector(function(p2)
			return module11(p2)
		end)
	end

	local v22 = useSelector(function(p2)
		return p2.ScreenSize
	end)
	local v23

	if not fFlagLuaAppCompositionAlways then
		if fFlagLuaAppLayoutParamsInContext then
			local sduiContext = data[module9.key].sduiContext

			local small = collectionItemSize.Small
			local v24 = module.useCallback(function(p2)
				return sduiContext.getPageLayoutConfig(small)(p2).sideMargin
			end, { small, sduiContext.getPageLayoutConfig })
			v23 = module7.useSignalState(v24)
		else
			v23 = usePageSideMargin(data[module9.key].verticalScrollingFrameRef.current)
		end
	end

	local state, setState = module.useState(v22)
	local useState = module.useState
	local v24 = if v7 then v22 else Vector2.new(v22.X - 2 * v23, v22.Y)
	local state2, setState2 = useState(v24)

	local function fn(entries)
		local result = {}

		for i, item in ipairs(entries) do
			if item.topicId == data.topicId then
				table.insert(result, item)
			end
		end

		return result
	end

	local v25 = module.useMemo(function()
		return v20 and fn(v20.entries) or v6
	end, { v20 })

	local state3, setState3 = module.useState(v25)

	module.useEffect(function()
		setState3(v25)
	end, { v25 })

	local function fn2(p2)
		if p2 then
			local absoluteContentSize = p2.AbsoluteContentSize

			if state2.X == absoluteContentSize.X and state2.Y == absoluteContentSize.Y then
				return
			end

			if absoluteContentSize.X > 0 and absoluteContentSize.Y > 0 then
				setState2(absoluteContentSize)
			end
		end
	end

	local function fn3(p2)
		if p2 then
			setState(p2.AbsoluteSize)
		end
	end

	local v26 = useResponsiveLayout("columns", layoutConfig.Kind.Experiences.WithFooter)

	local state4, setState4 = module.useState(v26 or 2)
	local function onItemsPerRowChanged(p2)
		setState4(p2)
	end

	local v28 = module15.useCollectionLayout(getGameTileCollectionItemSize(v10 and "Wide" or "Narrow"))

	if v7 then
		state4 = v28.itemsPerRow
	end

	local v29 = not (topicLayoutData.numOfRows and topicLayoutData.numOfRows >= 0) and 1e999
		or topicLayoutData.numOfRows
	local v30

	if v29 and v29 > 0 and v29 ~= 1e999 then
		v30 = v29
	else
		v30 = math.floor(fIntGameGridFlexFeedItemTileNumPerFeed / state4)
	end

	local formatted = `{data.topicId}_{searchUuid}`

	local v31 = nil
	local v32, v33

	if fFlagLuaAppEnableNxMRoduxApportioning then
		v32 = nil
	else
		v33 = module8(formatted, feedItemPosition, state4, v29, state3)
		v32 = v33 or {}
	end

	local v34 = if v20 then v20.emphasis or false else false

	if fFlagLuaAppEnableNxMRoduxApportioning then
		v31 = module.useMemo(function()
			if not (v34 and #state3 > 0) then
				return state3
			end

			local clone = table.clone(state3)
			local clone2 = table.clone(state3[1])
			clone2.componentType = gameCollectionItemTypes.GameCollectionItemType.EmphasisTile
			clone[1] = clone2
			return clone
		end, { state3, v34 })
		v33 = module8(formatted, feedItemPosition, state4, v29, v31)

		v32 = v33 or {}
	end

	local v35 = v32.firstIndex == 1 and v34

	if v35 then
		module3.assert(v29 >= 2, "feed item with emphasis takes at least 2 rows")
	end

	local useMemo = module.useMemo
	local function fn4()
		local clones

		if fFlagLuaAppEnableNxMRoduxApportioning then
			clones = {}
			local layout = v32.layout
			local firstIndex = v32.firstIndex or 1

			if layout and v31 then
				local count = 0

				for i = 1, #layout do
					local v36 = layout[i]

					if not v36 then
						continue
					end

					for j = 1, state4 do
						local v37 = v36[j]

						if not (v37 and v37 > 0) then
							continue
						end

						local v38 = v31[v37]

						if not v38 then
							continue
						end

						local clone = table.clone(v38)
						clone.uiIndex = firstIndex + count
						clone.topicContentsIndex = v37
						table.insert(clones, clone)
						count += 1
					end
				end
			end
		else
			clones = module12(state3, v32, v34, state4, v29)
		end

		if v11 then
			return clones
		end

		for k, v36 in clones do
			local v37 = if v35 and k == 1 then gameCollectionItemTypes.GameCollectionItemType.EmphasisTile else gameCollectionItemTypes.GameCollectionItemType.GameTile
			v36.tileType = v37
		end

		return clones
	end

	local v37 = if fFlagLuaAppEnableNxMRoduxApportioning then v31 else state3
	local v39 = if not fFlagLuaAppEnableNxMRoduxApportioning then v34 else nil
	local v40 = if not fFlagLuaAppEnableNxMRoduxApportioning then state4 else nil
	local v42 = useMemo(fn4, {
		v37,
		v32,
		v39,
		v40,
		if not fFlagLuaAppEnableNxMRoduxApportioning then v29 else nil,
		v11,
		v35
	})

	local useMemo2 = module.useMemo
	local function fn5()
		if not v11 then
			return nil
		end

		if fFlagLuaAppEnableNxMRoduxApportioning then
			if not v32.layout then
				return {}
			end

			local values = v31

			if v31 then
				values = {}

				for i = 1, #v32.layout do
					local v43 = v32.layout[i]

					if not v43 then
						continue
					end

					for j = 1, state4 do
						local v44 = v43[j]

						if not (v44 and v44 > 0) then
							continue
						end

						local v45 = v31[v44]

						if v45 then
							values[v44] = module4.Dictionary.join(v45, {
								topicContentsIndex = v44
							})
						end
					end
				end
			end

			return gameCollectionItemBuilder.BuildCollectionEntries(
				values,
				state4,
				nil,
				nil,
				not v13,
				appPage.SearchPage,
				nil,
				nil,
				v32.layout
			)
		else
			local v44 = v35 and { gameCollectionItemTypes.GameCollectionItemType.EmphasisTile } or nil
			return gameCollectionItemBuilder.BuildCollectionEntries(v42, state4, v35 and {
				{ colSpan = 2, rowSpan = 2 }
			} or nil, v44, not v13, appPage.SearchPage, nil, nil)
		end
	end

	local v44 = if not fFlagLuaAppEnableNxMRoduxApportioning then v35 else nil
	local v45 = if fFlagLuaAppEnableNxMRoduxApportioning then v31 else v42
	local v48 = useMemo2(fn5, {
		v44,
		v45,
		state4,
		v13,
		v11,
		if fFlagLuaAppEnableNxMRoduxApportioning then v32 else nil
	})

	local showHeader = topicLayoutData.showHeader
	local v49, v50

	if fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then
		local v51 = topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.PersonalizedRecommendationsSurfaceKey]

		if not v14 or typeof(v51) ~= "string" or v51 == "" then
			v51 = nil
		end

		v49 = usePersonalizedRecommendationsMenuItems(v51)

		v50 = createMenuOnlyHeader(
			v49,
			showHeader,
			useLocalization({ gamesTitle = "CommonUI.Features.Label.Games" }).gamesTitle,
			v12
		)
	end

	local function fn6()
		if next(v32) == nil then
			return nil
		end

		if fFlagLuaAppEnableNxMRoduxApportioning then
			local v51 = v32.layout and #v32.layout or nil

			if v51 then
				return v51
			end

			if state4 and state4 > 0 then
				return (math.ceil(#v42 / state4))
			end

			v51 = 0
			return v51
		else
			local v51 = not (#v42 > 0) and 0 or v42[#v42].uiIndex

			local v52 = not (v51 and state4 and state4 > 0) and 0 or math.ceil(v51 / state4)

			if v29 and not (v29 < 0 or v52 < v29) then
				return v29
			end

			return v52
		end
	end

	local v55 = module.useMemo(fn6, {
		v32,
		v42,
		state4,
		if not fFlagLuaAppEnableNxMRoduxApportioning then v29 else nil
	})

	local feedItemStartRow = data[module9.key].feedItemStartRow
	module14(appPage.SearchPage, data.searchUuid, feedItemPosition, v55)

	local v56 = module.useCallback(function(p2)
		if p2 and feedItemStartRow and state4 and state4 > 0 then
			return feedItemStartRow + math.ceil(p2 / state4) - 1
		end

		return nil
	end, { state4, feedItemStartRow })

	local fn7 = not v11 and function(p2)
		local v57 = v42[p2]

		local v58 = v56(v57.uiIndex or p2)

		if v57 ~= nil then
			local placeIdOverride = v57.placeIdOverride or v57.placeId
			local isSponsored = v57.isSponsored
			local adId = v57.adId
			local v59 = #v42
			local universeId = v57.universeId
			local topicContentsIndex = v57.topicContentsIndex or p2

			v16.reportOpenGameDetailFromSearch(
				placeIdOverride,
				p2,
				v59,
				isSponsored,
				adId,
				universeId,
				v21,
				feedItemPosition,
				data.topicId,
				v58,
				topicContentsIndex,
				v57.tileType or gameCollectionItemTypes.GameCollectionItemType.GameTile
			)
		end
	end or nil

	local fn8 = not v11 and function(data2, p2, p3, p4, p5, actionType)
		local v57 = v56(data2.uiIndex or data2.index)
		local topicContentsIndex = data2.topicContentsIndex or data2.index

		local searchExperienceTile = context.SearchExperienceTile
		local v60 = {
			placeId = data2.placeIdOverride or data2.placeId,
			rootPlaceId = tonumber(data2.placeId),
			sortEntryIndex = tostring(data2.index),
			sortIndex = feedItemPosition,
			gameSetTypeId = data.topicId,
			rowOnPage = v57,
			topicDataPosition = topicContentsIndex,
			universeId = data2.universeId,
			nativeAdData = data2.adId,
			pageName = v21,
			launchData = data2.launchDataOverride,
			tileType = data2.tileType or gameCollectionItemTypes.GameCollectionItemType.GameTile,
			actionType = 0
		}

		if not fFlagLuaAppDemoModePlayButtonTelemetry then
			actionType = nil
		end

		v60.actionType = actionType
		gamePlayIntent(v18, searchExperienceTile, v60)
	end or nil

	local fn9 = not v11 and function(p2)
		if not v20 then
			return
		end

		local v57 = {
			searchUuid = searchUuid,
			emphasisFlag = v35 and 1 or 0,
			seeAllFlag = 1,
			sortPos = feedItemPosition,
			gameSetTypeId = data.topicId
		}

		sendGameImpressions.sendFromSearch(
			v18,
			v17,
			p2,
			v42,
			appPage.SearchPage,
			v57,
			state4,
			feedItemStartRow
		)
	end or nil

	local footer = gameTileConstants.PlayerCountStyleValues.Footer

	local v57 = module.useMemo(function()
		return { searchUuid = searchUuid, hasEmphasizedTile = v35 }
	end, { searchUuid, v35 })

	if v33 == nil and #state3 > 0 then
		local createElement = module.createElement

		if v7 then
			onItemsPerRowChanged = nil
		end

		local v59 = {
			onItemsPerRowChanged = onItemsPerRowChanged,
			appCompositionEnabled = v7,
			useGridTiles = v10,
			componentType = v9,
			gameTileLayoutType = v10 and "Wide" or "Narrow",
			gridSupportAllowed = true,
			isHoverSupportEnabled = true,
			numRows = v30,
			sideMargin = nil,
			verticalScrollingFrameRef = 0,
			shouldHideTileMetadata = false,
			shouldHideTileTitle = false,
			containedTile = 0,
			headerComponent = 0
		}

		if v7 then
			v23 = nil
		end

		v59.sideMargin = v23
		v59.verticalScrollingFrameRef = data[module9.key].verticalScrollingFrameRef

		v59.containedTile = v8

		if showHeader then
			local createElement2 = module.createElement
			local v61 = {
				LayoutOrder = 1,
				selectionType = searchTypes.Games,
				menuItems = 0
			}

			if not fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then
				v49 = nil
			end

			v61.menuItems = v49
			v50 = createElement2(module13, v61)
		elseif not fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then
			v50 = nil
		end

		v59.headerComponent = v50
		return createElement(placeholderGameGrid, v59)
	else
		local v58

		if v11 then
			local createElement = module.createElement
			local v61

			if showHeader then
				v61 = module.createElement(module13, {
					LayoutOrder = 1,
					selectionType = searchTypes.Games,
					menuItems = if fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then v49 else nil
				})
			elseif fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then
				v61 = v50
			end

			local v60 = {
				entries = v48,
				headerComponent = v61,
				verticalScrollingFrameRef = data[module9.key].verticalScrollingFrameRef,
				maxNumRows = v29,
				useGridTiles = v10,
				gameSortId = data.topicId,
				sortIndex = feedItemPosition,
				pageContext = appPage.SearchPage,
				scrollViewPositionChangedSignal = data[module9.key].scrollViewPositionChangedSignal,
				friendFooterEnabled = false,
				playerCountStyle = footer,
				isSponsoredFooterAllowed = true,
				componentType = v9,
				gameTileLayoutType = v10 and "Wide" or "Narrow",
				gridSupportAllowed = true,
				isHoverSupportEnabled = true,
				onItemsPerRowChanged = onItemsPerRowChanged,
				startRow = feedItemStartRow,
				playButtonStyle = "Default",
				sideMargin = if not v7 then v23 else nil,
				appCompositionEnabled = v7,
				shouldHideTileMetadata = false,
				shouldHideTileTitle = false,
				numUpdatesToDelayImpressions = fIntLuaAppDelayImpressionsMaxUpdates,
				selectionOrderBase = data[module9.key].selectionOrderBase,
				searchParams = v57,
				containedTile = v8,
				layoutOverrides = 0,
				launchExperienceEventContextOverride = 0
			}

			if v7 then
				v15 = nil
			end

			v60.layoutOverrides = v15
			v60.launchExperienceEventContextOverride = context.SearchExperienceTile
			v58 = createElement(gameCollectionGrid, v60)
		end

		local v59

		if not v11 then
			v59 = module.createElement(gameSortImpressionsDetector, {
				parentRef = ref,
				pageContext = appPage.SearchPage,
				impressionsTag = v19,
				scrollViewPositionChangedSignal = data[module9.key].scrollViewPositionChangedSignal,
				sendGameImpressions = fn9
			})
		end

		if v11 then
			return v58
		end

		local createElement = module.createElement
		local v61 = {
			Size = UDim2.new(1, 0, 0, 0),
			Position = UDim2.new(0, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			[module.Change.AbsoluteSize] = fn3,
			ref = ref
		}

		local children = {
			Layout = module.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 16),
				[module.Change.AbsoluteContentSize] = fn2
			}),
			Padding = 0,
			Header = 0,
			GameGrid = 0,
			GameSortImpressionsDetector = 0
		}

		local v63 = if #v42 ~= 0 and not v7 then module.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, v23),
			PaddingRight = UDim.new(0, v23)
		}) else nil
		children.Padding = v63

		if #v42 == 0 then
			v50 = nil
		elseif showHeader then
			local createElement3 = module.createElement
			local v65 = {
				LayoutOrder = 1,
				selectionType = searchTypes.Games,
				menuItems = 0
			}

			if not fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then
				v49 = nil
			end

			v65.menuItems = v49
			v50 = createElement3(module13, v65)
		elseif not fFlagLuaAppSearchPersonalizedRecommendationsEntryPoint then
			v50 = nil
		end

		children.Header = v50

		children.GameGrid = module.createElement(module10, {
			LayoutOrder = 2,
			entries = v42,
			source = "SearchResults",
			reportGameDetailOpened = fn7,
			horizontalAlignment = Enum.HorizontalAlignment.Left,
			windowSize = Vector2.new(state2.X, state.Y),
			screenSize = v22,
			searchResultGrid = true,
			gameEmphasis = v35,
			currentSidePadding = v23,
			scrollViewPositionChangedSignal = data[module9.key].scrollViewPositionChangedSignal,
			impressionsTag = v19,
			reportExperienceLaunched = fn8,
			launchExperienceEventContext = context.SearchExperienceTile,
			onItemsPerRowChanged = onItemsPerRowChanged,
			playerCountStyle = footer,
			enableCollectionLayout = topicLayoutData.enableCollectionLayout
		})

		children.GameSortImpressionsDetector = module.createElement(waitForPropWrapper, {
			waitForProp = feedItemStartRow,
			maxUpdatesToDelay = fIntLuaAppDelayImpressionsMaxUpdates,
			wrappedComponent = v59
		})
		v58 = createElement("Frame", v61, children)
		return v58
	end
end
