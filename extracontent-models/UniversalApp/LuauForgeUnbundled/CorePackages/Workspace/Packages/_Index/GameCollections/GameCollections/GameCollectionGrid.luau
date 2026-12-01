local useControllerBarFocusNavigationBindings = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/GameCollectionNavigationBindings").useControllerBarFocusNavigationBindings
local useGetGameTileHeight = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useGetGameTileHeight")
local useIsHoldToPlayEnabledForGames = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useIsHoldToPlayEnabledForGames")
local useRenderGameCollectionItem = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useRenderGameCollectionItem")
local useGameCollectionLayoutParams = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useGameCollectionLayoutParams")
local useGameSortAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useGameSortAnalytics")
local module6 = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/Impressions/GameSortImpressionsDetector")
local useGameSortData = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useGameSortData")
local useGameSortImpressionsParams = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/Impressions/useGameSortImpressionsParams")
local useGameSortTooltipParams = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useGameSortTooltipParams")
local WaitForPropWrapper = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/Impressions/WaitForPropWrapper")
local useSizeAdjustedEntries = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/useSizeAdjustedEntries")
local usePersonalizedRecommendationsMenuItems = require("@game/CorePackages/Workspace/Packages/_Index/GameCollections/GameCollections/usePersonalizedRecommendationsMenuItems")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SignalsReact")
local t = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/t")
local DiscoveryUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/DiscoveryUtils")
local validateProps = DiscoveryUtils.validateProps
local composeRefs = DiscoveryUtils.composeRefs
local GameTile = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/GameTile")
local getGameTileCollectionItemSize = GameTile.getGameTileCollectionItemSize
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore
local gameTileConstants = GameTile.GameTileConstants
require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/VideoUtils")
require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/AppCommonLib")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/Responsive")
local usePreferredInput = Responsive.usePreferredInput
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/UniversalAppPolicy").useAppPolicy
require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/Foundation")
local collectionGrid = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/CollectionViews").CollectionGrid
local useCollectionLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/CollectionViews").useCollectionLayout
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/RobloxAppEnums").AppPage
local DiscoveryAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/DiscoveryAnalytics")
local useTextSizeOffset = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/UIBlox").Core.Style.useTextSizeOffset
local HoldToPlay = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/HoldToPlay")
local holdToPlayLauncher = HoldToPlay.HoldToPlayLauncher
local useHoldToPlayStateAndCallbacks = HoldToPlay.useHoldToPlayStateAndCallbacks
require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/DiscoveryTypes")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/Cryo")
require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/CollectionViews")
local fFlagLuaAppEnableReportExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SharedFlags").FFlagLuaAppEnableReportExperience
local fFlagLuaAppCompositionAlways = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SharedFlags").FFlagLuaAppCompositionAlways
local fFlagLuaAppNarrowTileHideRating = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SharedFlags").FFlagLuaAppNarrowTileHideRating
local fFlagLuaAppNarrowTileHidePlayerCount = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SharedFlags").FFlagLuaAppNarrowTileHidePlayerCount
local fFlagLuaAppRfyRevealRows = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SharedFlags").FFlagLuaAppRfyRevealRows
local fFlagLuaAppSortHeaderAnchorTag = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SharedFlags").FFlagLuaAppSortHeaderAnchorTag

local fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/SharedFlags").FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local defineFastInt = game:DefineFastInt("LuaAppGameGridBufferRowsBelowScreen", 2)
local defineFastInt2 = game:DefineFastInt("LuaAppGameGridBufferRowsAboveScreen", 1)

local strictInterface = t.strictInterface
local v5 = {}
v5.entries = t.optional(t.table)
v5.title = t.optional(t.string)
v5.headerComponent = t.optional(t.table)
local v6 = if fFlagLuaAppSortHeaderAnchorTag then t.optional(t.string) else nil
v5.headerTag = v6

local v7 = if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then t.optional(t.string) else nil
v5.personalizedRecommendationsSurfaceKey = v7

v5.verticalScrollingFrameRef = t.table
v5.gridContainerRef = t.optional(t.union(t.table, t.callback))
local v8 = if fFlagLuaAppRfyRevealRows then t.optional(t.number) else nil
v5.LayoutOrder = v8
local v9 = if fFlagLuaAppRfyRevealRows then t.optional(t.number) else nil
v5.ZIndex = v9
v5.maxNumRows = t.optional(t.number)
v5.useGridTiles = t.optional(t.boolean)
v5.gameSortId = t.string
v5.sortIndex = t.number
v5.pageContext = t.string
v5.scrollViewPositionChangedSignal = t.optional(t.table)
v5.friendFooterEnabled = t.optional(t.boolean)
v5.playerCountStyle = t.optional(t.string)
v5.isSponsoredFooterAllowed = t.optional(t.boolean)
v5.componentType = t.optional(t.string)
v5.gameTileLayoutType = t.optional(t.string)
v5.infoText = t.optional(t.string)
v5.linkPath = t.optional(t.string)
v5.gridSupportAllowed = t.optional(t.boolean)
v5.isHoverSupportEnabled = t.optional(t.boolean)
v5.onItemsPerRowChanged = t.optional(t.callback)
v5.startRow = t.optional(t.number)
v5.playButtonStyle = t.optional(t.string)

local v10 = if not fFlagLuaAppCompositionAlways then t.optional(t.number) else nil
v5.sideMargin = v10

v5.shouldHideTileMetadata = t.optional(t.boolean)
v5.shouldHideTileTitle = t.optional(t.boolean)
v5.containedTile = t.optional(t.boolean)

v5.numUpdatesToDelayImpressions = t.optional(t.number)
v5.selectionOrderBase = t.optional(t.number)
v5.enableExplicitFeedback = t.optional(t.boolean)
v5.sponsoredUserCohort = t.optional(t.string)
v5.enableSponsoredFeedback = t.optional(t.boolean)
v5.enableReportAd = t.optional(t.boolean)
local v11 = if fFlagLuaAppEnableReportExperience then t.optional(t.boolean) else nil
v5.enableReportExperience = v11

v5.searchParams = t.optional(t.table)
v5.layoutOverrides = t.optional(t.table)
v5.isSponsoredRatingFooterAllowed = t.optional(t.boolean)
v5.launchExperienceEventContextOverride = t.optional(t.string)
v5.appCompositionEnabled = t.optional(t.boolean)

v5.videoPlaybackContext = t.optional(t.table)
local v12 = strictInterface(v5)

local function GameCollectionGrid(props)
	validateProps(v12, props)

	local v13 = useAppPolicy(function(p2)
		return p2.useGridPageLayout()
	end)

	local v14 = usePreferredInput()

	local v17 = props.isHoverSupportEnabled and v13 and v14 == Responsive.Input.Pointer

	local gameTileLayoutType = props.gameTileLayoutType or "Narrow"
	local v18 = fFlagLuaAppCompositionAlways or props.appCompositionEnabled

	local v19 = useBreakpointXOrSmaller(Responsive.Keys.Small)

	if v18 then
		if gameTileLayoutType ~= "Narrow" then
			v19 = false
		end
	else
		v19 = v18
	end

	local v20 = if fFlagLuaAppNarrowTileHideRating then v19 else nil
	local v21 = if fFlagLuaAppNarrowTileHidePlayerCount then v19 else nil
	local v22 = if v18 then getGameTileCollectionItemSize(gameTileLayoutType) else nil

	local state, setState = React.useState(nil)

	local ref = React.useRef(state)
	ref.current = state

	local v23 = React.useMemo(function()
		return composeRefs(setState, props.gridContainerRef)
	end, { props.gridContainerRef })

	local v24 = useGameSortData(
		props.gameSortId,
		props.pageContext,
		props.searchParams and props.searchParams.searchUuid
	)

	local v26 = useGameCollectionLayoutParams(gameTileLayoutType, state, false, (React.useMemo(function()
		local sideMargin = if not v13 then props.sideMargin else nil

		if not (props.layoutOverrides or sideMargin) then
			return nil
		end

		local join = Cryo.Dictionary.join
		local layoutOverrides = props.layoutOverrides or {}

		if props.layoutOverrides and props.layoutOverrides.sideMargin then
			sideMargin = props.layoutOverrides.sideMargin
		end

		return join(layoutOverrides, { sideMargin = sideMargin })
	end, { props.layoutOverrides, v13, props.sideMargin })))

	local v27 = useCollectionLayout(v22)
	local itemsPerRow = v27.itemsPerRow

	local entries = props.entries
	local v29 = if v18 then v27.gutter else v26.columnGap
	local v30 = if v18 then v27.verticalGap else v26.verticalPadding
	local v31 = useSizeAdjustedEntries(entries, v29, v30)

	local v32 = v18 and (itemsPerRow or 0) or v26.numColumns or 0

	local v33, v34 = useGameSortAnalytics(
		v24.sort,
		v24.isOmni,
		props.sortIndex,
		props.pageContext,
		nil,
		v31,
		v32,
		props.startRow
	)

	local v35 = GameTile.useVideoAnalytics(v24.sort, v24.isOmni, props.pageContext, props.sortIndex, v31)
	local v36, v37

	if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
		v36 = usePersonalizedRecommendationsMenuItems(props.personalizedRecommendationsSurfaceKey)

		v37 = not (props.title == nil) and props.title ~= ""
	end

	local v38, v39 = useGameSortTooltipParams(v24.sort, v24.isOmni, props.infoText)

	local v40, v41, v42 = useGameSortImpressionsParams(
		v24.sort,
		v24.isOmni,
		props.sortIndex,
		props.pageContext,
		props.useGridTiles,
		props.componentType,
		v24.gamesApiSortPageId,
		props.gameSortId,
		props.scrollViewPositionChangedSignal,
		v32,
		props.startRow,
		v31,
		props.searchParams
	)

	local searchUuid = if props.searchParams then props.searchParams.searchUuid else nil
	local v43 = React.useMemo(function()
		local v44 = `GameGrid_{props.pageContext}`

		if searchUuid then
			v44 ..= `_{searchUuid}`
		end

		return v44 .. `_{props.gameSortId}_{props.sortIndex}`
	end, { props.pageContext, searchUuid, props.gameSortId, props.sortIndex })

	local v44 = useIsHoldToPlayEnabledForGames()
	local v45 = useHoldToPlayStateAndCallbacks()

	local v48 = if v44 then v45.holdToPlayEventHandler else nil
	local v49 = useControllerBarFocusNavigationBindings(nil, v48)

	React.useEffect(function()
		if v49 then
			v49(state)
		end
	end, { v49, state })

	local shouldHideTileTitle = props.shouldHideTileTitle or false
	local shouldHideTileMetadata = props.shouldHideTileMetadata or false
	local containedTile = props.containedTile or false

	local v50 = useTextSizeOffset()
	local titleTextLines = gameTileConstants.TileTextLines[gameTileLayoutType]
		and gameTileConstants.TileTextLines[gameTileLayoutType].titleTextLines
	local v53

	if fFlagLuaAppNarrowTileHideRating or fFlagLuaAppNarrowTileHidePlayerCount then
		v53 = v20 or v21
	end

	local v54 = useGetGameTileHeight(
		v17,
		gameTileLayoutType,
		containedTile,
		shouldHideTileMetadata,
		shouldHideTileTitle,
		v50,
		nil,
		titleTextLines,
		v53
	)

	local gameTileHiddenStore = getGameTileHiddenStore(props.gameSortId)
	local v55 = SignalsReact.useSignalState(gameTileHiddenStore.getHiddenGames)
	local setGameHidden = gameTileHiddenStore.setGameHidden
	local v56

	if gameTileLayoutType == "Narrow" and not props.playerCountStyle then
		v56 = gameTileConstants.PlayerCountStyleValues.Footer
	else
		v56 = props.playerCountStyle
	end

	local isSponsoredFooterAllowed = props.isSponsoredFooterAllowed

	local friendFooterEnabled = props.friendFooterEnabled
	local v58 = props.pageContext == appPage.Home
	local v59

	if props.launchExperienceEventContextOverride then
		v59 = props.launchExperienceEventContextOverride
	else
		v59 = DiscoveryAnalytics.Constants.Context.ExperienceTile
	end

	local gameSortId = if v24.isOmni then props.gameSortId else nil

	local playButtonStyle = props.playButtonStyle

	local onHoldableFocused = if v44 then v45.onHoldableFocused else nil

	local onHoldableUnfocused = if v44 then v45.onHoldableUnfocused else nil

	local shouldDisableHoldable = if v44 then v45.shouldDisableHoldable else nil

	local selectionOrderBase = props.selectionOrderBase
	local enableExplicitFeedback = props.enableExplicitFeedback

	local pageContext = props.pageContext
	local sponsoredUserCohort = props.sponsoredUserCohort
	local enableSponsoredFeedback = props.enableSponsoredFeedback
	local enableReportAd = props.enableReportAd
	local enableReportExperience = if fFlagLuaAppEnableReportExperience then props.enableReportExperience else nil
	local v68 = #v31
	local isSponsoredRatingFooterAllowed = props.isSponsoredRatingFooterAllowed

	if not fFlagLuaAppNarrowTileHideRating then
		v20 = nil
	end

	if not fFlagLuaAppNarrowTileHidePlayerCount then
		v21 = nil
	end

	local v72 = useRenderGameCollectionItem(
		v56,
		isSponsoredFooterAllowed,
		gameTileLayoutType,
		friendFooterEnabled,
		v58,
		v43,
		v17,
		v33,
		v34,
		v59,
		nil,
		nil,
		nil,
		gameSortId,
		nil,
		nil,
		playButtonStyle,
		containedTile,
		shouldHideTileTitle,
		shouldHideTileMetadata,
		onHoldableFocused,
		onHoldableUnfocused,
		shouldDisableHoldable,
		v50,
		titleTextLines,
		nil,
		nil,
		v35,
		nil,
		selectionOrderBase,
		enableExplicitFeedback,
		v55,
		setGameHidden,
		pageContext,
		sponsoredUserCohort,
		enableSponsoredFeedback,
		enableReportAd,
		enableReportExperience,
		v68,
		isSponsoredRatingFooterAllowed,
		nil,
		nil,
		nil,
		v19,
		v20,
		v21,
		props.videoPlaybackContext
	)

	if not fFlagLuaAppCompositionAlways then
		local ref2 = React.useRef(0)
		React.useEffect(function()
			if not v18 and v26.numColumns ~= ref2.current then
				ref2.current = v26.numColumns

				if props.onItemsPerRowChanged then
					props.onItemsPerRowChanged(v26.numColumns)
				end
			end
		end, { v26.numColumns, props.onItemsPerRowChanged, ref2, v18 })
	end

	if not v24.gameSortDataFound then
		return nil
	end

	local createElement = React.createElement
	local v74 = {
		parentRef = ref,
		pageContext = props.pageContext,
		impressionsTag = v43,
		scrollViewPositionChangedSignal = v41,
		sendGameImpressions = v40,
		dataUpdatedTimestamp = 0
	}

	local v75 = if v24.gameSortContents then v24.gameSortContents.updatedTimestamp or nil else nil
	v74.dataUpdatedTimestamp = v75
	local element = createElement(module6, v74)

	local createElement2 = React.createElement
	local fragment = React.Fragment
	local createElement3 = React.createElement

	if not v18 then
		v22 = nil
	end

	local v79 = if fFlagLuaAppRfyRevealRows then props.LayoutOrder else nil
	local v80 = if fFlagLuaAppRfyRevealRows then props.ZIndex else nil
	local v78 = {
		collectionItemSize = v22,
		LayoutOrder = v79,
		ZIndex = v80,
		title = props.title,
		headerMenuItems = 0,
		subtitle = 0,
		onViewableItemsChanged = 0,
		containerRef = 0,
		tooltipInfoText = 0,
		hideHeaderButton = true,
		items = 0,
		onActivateInfoIcon = 0,
		verticalScrollingFrameRef = 0,
		renderItem = 0,
		getItemHeight = 0,
		numColumns = 0,
		columnGap = 0,
		sideMargin = 0,
		verticalPadding = 0,
		maxNumRows = 0,
		bufferRowsBelowScreen = 0,
		bufferRowsAboveScreen = 0,
		headerComponent = 0,
		headerTag = 0,
		testId = 0
	}

	if not (fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and v37) then
		v36 = nil
	end

	v78.headerMenuItems = v36

	v78.subtitle = v24.sort and v24.sort.subtitle or nil
	v78.onViewableItemsChanged = v42
	v78.containerRef = v23
	v78.tooltipInfoText = v39

	v78.items = v31
	v78.onActivateInfoIcon = v38
	v78.verticalScrollingFrameRef = props.verticalScrollingFrameRef
	v78.renderItem = v72
	v78.getItemHeight = v54
	local v81 = if not v18 then v26.numColumns else nil
	v78.numColumns = v81
	local v82 = if not v18 then v26.columnGap else nil
	v78.columnGap = v82
	local v83 = if not v18 then v26.sideMargin else nil
	v78.sideMargin = v83
	local v84 = if not v18 then v26.verticalPadding else nil
	v78.verticalPadding = v84
	v78.maxNumRows = props.maxNumRows
	v78.bufferRowsBelowScreen = defineFastInt
	v78.bufferRowsAboveScreen = defineFastInt2
	v78.headerComponent = props.headerComponent
	local v85 = if fFlagLuaAppSortHeaderAnchorTag then props.headerTag else nil
	v78.headerTag = v85
	local v86 = if props.gameSortId then `--{props.gameSortId}-game-collection-grid` else nil
	v78.testId = v86
	local children = {
		GameGrid = createElement3(collectionGrid, v78),
		GameSortImpressionsDetector = React.createElement(WaitForPropWrapper, {
			waitForProp = props.startRow,
			maxUpdatesToDelay = props.numUpdatesToDelayImpressions,
			wrappedComponent = element
		}),
		HoldToPlayLauncher = 0
	}

	local v87 = if v44 and v45.shouldRenderHoldToPlayLauncher then React.createElement(holdToPlayLauncher, {
		selectedIndex = v45.selectedIndex,
		selectedEntry = v45.selectedEntry,
		selectedNavigationUniverseId = v45.selectedNavigationUniverseId,
		holdState = v45.holdState,
		holdProgress = v45.holdProgress,
		cancelHold = v45.cancelHold,
		launchContext = DiscoveryAnalytics.Constants.Context.HoldToPlayLauncher,
		referralSource = props.pageContext,
		reportExperienceLaunched = v34
	}) else nil
	children.HoldToPlayLauncher = v87
	return createElement2(fragment, nil, children)
end

return React.memo(GameCollectionGrid)
