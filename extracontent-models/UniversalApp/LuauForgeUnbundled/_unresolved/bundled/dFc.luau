local module = require("@luauforge/bundled/dBZ")
local module2 = require("@luauforge/bundled/dBk")
local validateProps = require("@luauforge/bundled/dAK").validateProps
local module3 = require("@luauforge/bundled/dBm")
local gameTileConstants = module3.GameTileConstants
local getGameTileCollectionItemSize = module3.getGameTileCollectionItemSize
require("@luauforge/bundled/dFd")
require("@luauforge/bundled/dAZ")
local module4 = require("@luauforge/bundled/dCr")
local usePreferredInput = module4.usePreferredInput
local useBreakpointXOrSmaller = module4.useBreakpointXOrSmaller
local useAppPolicy = require("@luauforge/bundled/dBO").useAppPolicy
require("@luauforge/bundled/dCh")
local module5 = require("@luauforge/bundled/dCs")
local collectionCarousel = module5.CollectionCarousel
local useCollectionLayout = module5.useCollectionLayout
local module6 = require("@luauforge/bundled/dCz")
local useCountdownSubtitleTextBinding = module6.useCountdownSubtitleTextBinding
local useGetGameTileHeight = module6.useGetGameTileHeight
local useRenderGameCollectionItem = module6.useRenderGameCollectionItem
local useGameCollectionLayoutParams = module6.useGameCollectionLayoutParams
local isSeeAllTileEnabled = module6.isSeeAllTileEnabled
local useGameSortHeaderButtonParams = module6.useGameSortHeaderButtonParams
local useIsHoldToPlayEnabledForGames = module6.useIsHoldToPlayEnabledForGames
local waitForPropWrapper = module6.WaitForPropWrapper
local module7 = require("@luauforge/bundled/dAp")

local useControllerBarFocusNavigationBindings = module6.GameCollectionNavigationBindings.useControllerBarFocusNavigationBindings
local useGameSortAnalytics = module6.useGameSortAnalytics
local useGameSortData = module6.useGameSortData
local useGameSortImpressionsParams = module6.useGameSortImpressionsParams
local useGameSortTooltipParams = module6.useGameSortTooltipParams
local usePersonalizedRecommendationsMenuItems = module6.usePersonalizedRecommendationsMenuItems
local appPage = require("@luauforge/bundled/dBo").AppPage
local scrollDetector = require("@luauforge/bundled/dFe").ScrollDetector
local frameBoundsImpressionsTracker = require("@luauforge/bundled/dCc").FrameBoundsImpressionsTracker
local screenSizeImpressionsTracker = require("@luauforge/bundled/dCc").ScreenSizeImpressionsTracker
local holdToPlayLauncher = require("@luauforge/bundled/dFf").HoldToPlayLauncher
local useHoldToPlayStateAndCallbacks = require("@luauforge/bundled/dFf").useHoldToPlayStateAndCallbacks
local useTextSizeOffset = require("@luauforge/bundled/dBe").Core.Style.useTextSizeOffset
local hoverTileCoordinator = require("@luauforge/bundled/dBm").HoverTileCoordinator
local useVideoAnalytics = require("@luauforge/bundled/dBm").useVideoAnalytics
local module8 = require("@luauforge/bundled/dAo")
local omniFeedConstants = module8.OmniFeedConstants
local module9 = require("@luauforge/bundled/dFg")
local enum = module9.Analytics.Enum
local socialUpsellType = module9.Enum.SocialUpsellType

local module10 = require("@luauforge/bundled/dFh")
local module11 = require("@luauforge/bundled/dFj")
local module12 = require("@luauforge/bundled/dFk")

local fFlagLuaAppHeaderButtonText = require("@luauforge/bundled/dAL").FFlagLuaAppHeaderButtonText
local fFlagLuaAppHomeGameCarouselRemount = require("@luauforge/bundled/dAL").FFlagLuaAppHomeGameCarouselRemount
local fFlagLuaAppUseFrameBoundsImpressions = require("@luauforge/bundled/dAL").FFlagLuaAppUseFrameBoundsImpressions
local fFlagLuaAppCompositionAlways = require("@luauforge/bundled/dAL").FFlagLuaAppCompositionAlways
local fFlagLuaAppNarrowTileHideRating = require("@luauforge/bundled/dAL").FFlagLuaAppNarrowTileHideRating
local fFlagLuaAppNarrowTileHidePlayerCount = require("@luauforge/bundled/dAL").FFlagLuaAppNarrowTileHidePlayerCount

local fFlagLuaAppUsePrevalidatedVideoGamePlayability = require("@luauforge/bundled/dAL").FFlagLuaAppUsePrevalidatedVideoGamePlayability
local fFlagLuaAppContinueSortInstantPlay = require("@luauforge/bundled/dAL").FFlagLuaAppContinueSortInstantPlay

local fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require("@luauforge/bundled/dAL").FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local strictInterface = module2.strictInterface
local v5 = {}
v5.useGridTiles = module2.optional(module2.boolean)

local v6 = if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then module2.optional(module2.string) else nil
v5.personalizedRecommendationsSurfaceKey = v6

v5.gameSortId = module2.string
v5.sortIndex = module2.number
v5.pageContext = module2.string
v5.scrollViewPositionChangedSignal = module2.optional(module2.table)
v5.friendFooterEnabled = module2.optional(module2.boolean)
v5.playerCountStyle = module2.optional(module2.string)
v5.isSponsoredFooterAllowed = module2.optional(module2.boolean)
v5.componentType = module2.optional(module2.string)
v5.hideSeeAll = module2.optional(module2.boolean)
v5.gameTileLayoutType = module2.optional(module2.string)
v5.infoText = module2.optional(module2.string)
v5.endTimestamp = module2.optional(module2.number)
v5.countdownString = module2.optional(module2.string)
v5.linkPath = module2.optional(module2.string)
v5.subtitleLinkPath = module2.optional(module2.string)
v5.ampUpsellFeatureName = module2.optional(module2.string)
v5.ampUpsellNamespace = module2.optional(module2.string)
v5.refreshFeed = module2.optional(module2.callback)
v5.gridSupportAllowed = module2.optional(module2.boolean)
v5.isHoverSupportEnabled = module2.optional(module2.boolean)
v5.startRow = module2.optional(module2.number)
v5.playButtonStyle = module2.optional(module2.string)
local v7 = if not fFlagLuaAppCompositionAlways then module2.optional(module2.number) else nil
v5.sideMargin = v7
v5.backgroundMuralUrl = module2.optional(module2.string)
local v8 = if fFlagLuaAppHeaderButtonText then module2.optional(module2.string) else nil
v5.headerButtonText = v8
v5.shouldHideTileMetadata = module2.optional(module2.boolean)
v5.shouldHideTileTitle = module2.optional(module2.boolean)
v5.containedTile = module2.optional(module2.boolean)
v5.shouldUseFrameBoundsForImpressions = module2.optional(module2.boolean)
v5.layoutOverrides = module2.optional(module2.table)
v5.numUpdatesToDelayImpressions = module2.optional(module2.number)
v5.selectionOrderBase = module2.optional(module2.number)
v5.defaultContainerSize = module2.optional(module2.Vector2)
v5.appCompositionEnabled = module2.optional(module2.boolean)

local v9 = if fFlagLuaAppUsePrevalidatedVideoGamePlayability then module2.optional(module2.boolean) else nil
v5.hasPrevalidatedVideoGamePlayability = v9

v5.videoPlaybackContext = module2.optional(module2.table)
local v10 = if fFlagLuaAppContinueSortInstantPlay then module2.optional(module2.boolean) else nil
v5.enableInstantPlay = v10
local v11 = if fFlagLuaAppContinueSortInstantPlay then module2.optional(module2.string) else nil
v5.instantPlayTreatment = v11
local v12 = strictInterface(v5)

local function GameCollectionCarousel(props)
	validateProps(v12, props)

	local v13 = useAppPolicy(function(p2)
		return p2.useGridPageLayout()
	end)

	local v14 = usePreferredInput()
	local v15 = props.isHoverSupportEnabled and v13 and v14 == module4.Input.Pointer

	local gameTileLayoutType = props.gameTileLayoutType or "Narrow"
	local v16 = fFlagLuaAppCompositionAlways or props.appCompositionEnabled

	local v17 = useBreakpointXOrSmaller(module4.Keys.Small)

	if v16 then
		if gameTileLayoutType ~= "Narrow" then
			v17 = false
		end
	else
		v17 = v16
	end

	local v18 = if fFlagLuaAppNarrowTileHideRating then v17 else nil
	local v19 = if fFlagLuaAppNarrowTileHidePlayerCount then v17 else nil
	local v20 = if v16 then getGameTileCollectionItemSize(gameTileLayoutType) else nil

	local state, setState = module.useState(nil)

	local ref = module.useRef(state)
	ref.current = state

	local ref2 = module.useRef(nil)
	local viewportVideoAutoplayController

	if props.videoPlaybackContext then
		viewportVideoAutoplayController = props.videoPlaybackContext.viewportVideoAutoplayController
	else
		viewportVideoAutoplayController = nil
	end

	local v21 = module.useCallback(function()
		if viewportVideoAutoplayController then
			viewportVideoAutoplayController:onScrollStart()
		end
	end, { viewportVideoAutoplayController })
	local v22 = module.useCallback(function(p2)
		if viewportVideoAutoplayController then
			viewportVideoAutoplayController:onScrollSettled("X", p2, ref)
		end
	end, { viewportVideoAutoplayController, ref })

	local v23 = useGameSortData(props.gameSortId, props.pageContext)
	local entries = v23.gameSortContents and v23.gameSortContents.entries or {}

	local v24 = module11(props.gameSortId)
	module.useEffect(function()
		if v23.sort and v23.sort.dataSource == module8.DataSourceType.ExploreApi then
			v24()
		end
	end, { props.gameSortId, v23.sort })

	local v25 = module12(
		v23.gameSortContents,
		v23.sort,
		v23.gameSortFetchingStatus,
		props.pageContext,
		v23.sortIndex
	)

	local v26, v27, v28, v29 = useGameSortAnalytics(
		v23.sort,
		v23.isOmni,
		props.sortIndex,
		props.pageContext,
		ref2,
		entries,
		#entries,
		props.startRow
	)

	local v30 = module.useCallback(function()
		if not props.refreshFeed then
			return
		end

		props.refreshFeed(omniFeedConstants.OmniRecommendationsRequestIntent.AmpUpsellFeatureGranted)
	end, { props.refreshFeed })

	local v31 = module.useMemo(function()
		local v33 = if props.pageContext == appPage.Home then enum.UpsellEntrySurfaceType.Homepage else nil
		return {
			upsellEntrySurface = v33,
			upsellComponent = enum.UpsellComponent.Carousel,
			upsellStage = enum.UpsellStage.Fae,
			upsellPurpose = socialUpsellType.FacialAgeEstimation
		}
	end, { props.pageContext })

	local v32 = module10(props.ampUpsellFeatureName, props.ampUpsellNamespace, v30, "gameCarousel", v31)

	local sort = v23.sort
	local isOmni = v23.isOmni
	local sortIndex = v23.sortIndex
	local gamesApiSortPageId = v23.gamesApiSortPageId
	local gameSortId = props.gameSortId
	local pageContext = props.pageContext
	local linkPath = props.linkPath
	local subtitleLinkPath = props.subtitleLinkPath
	local v34 = if fFlagLuaAppHeaderButtonText then props.headerButtonText else nil
	local v35, v36, v37 = useGameSortHeaderButtonParams(
		v28,
		sort,
		isOmni,
		sortIndex,
		gamesApiSortPageId,
		gameSortId,
		pageContext,
		linkPath,
		subtitleLinkPath,
		v34,
		v32
	)
	local v38, v39

	if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
		v38 = usePersonalizedRecommendationsMenuItems(props.personalizedRecommendationsSurfaceKey)

		v39 = v23.sort

		if v39 then
			v39 = not (v23.sort.displayName == nil) and v23.sort.displayName ~= ""
		end
	end

	local v40, v41 = useGameSortTooltipParams(v23.sort, v23.isOmni, props.infoText)

	local v42, v43, v44 = useGameSortImpressionsParams(
		v23.sort,
		v23.isOmni,
		props.sortIndex,
		props.pageContext,
		props.useGridTiles,
		props.componentType,
		v23.gamesApiSortPageId,
		props.gameSortId,
		props.scrollViewPositionChangedSignal,
		nil,
		props.startRow,
		entries
	)

	local formatted = `GameCarousel_{props.gameSortId}{props.sortIndex}`

	local v45 = useVideoAnalytics(v23.sort, v23.isOmni, props.pageContext, props.sortIndex, entries)

	local v46 = useIsHoldToPlayEnabledForGames()
	local v47 = useHoldToPlayStateAndCallbacks()

	local v49 = if v46 then v47.holdToPlayEventHandler else nil
	local v50 = useControllerBarFocusNavigationBindings(v35, v49)

	module.useEffect(function()
		if v50 then
			v50(state)
		end
	end, { v50, state })
	local v51

	if props.layoutOverrides then
		v51 = props.layoutOverrides
	else
		v51 = not v13 and { sideMargin = props.sideMargin } or nil
	end

	local v52 = useGameCollectionLayoutParams(
		gameTileLayoutType,
		state,
		false,
		v51,
		props.defaultContainerSize
	)

	local v53 = useCollectionLayout(v20).itemsPerRow

	local backgroundMuralUrl = props.backgroundMuralUrl
	local shouldHideTileTitle = props.shouldHideTileTitle or false
	local shouldHideTileMetadata = props.shouldHideTileMetadata or false
	local v54

	if props.containedTile == nil then
		if v13 and props.gridSupportAllowed and props.gameTileLayoutType == "Narrow" then
			v54 = true
		else
			v54 = not (backgroundMuralUrl == nil) and backgroundMuralUrl ~= ""
		end
	else
		v54 = props.containedTile
	end

	local titleTextLines = gameTileConstants.TileTextLines[gameTileLayoutType]
		and gameTileConstants.TileTextLines[gameTileLayoutType].titleTextLines
	local v55 = useTextSizeOffset()
	local v58

	if fFlagLuaAppNarrowTileHideRating or fFlagLuaAppNarrowTileHidePlayerCount then
		v58 = v18 or v19
	end

	local v59 = useGetGameTileHeight(
		v15,
		gameTileLayoutType,
		v54,
		shouldHideTileMetadata,
		shouldHideTileTitle,
		v55,
		nil,
		titleTextLines,
		v58
	)

	local hideSeeAll = props.hideSeeAll
	local maxTilesToShow = v52.maxTilesToShow

	if not v16 then
		v53 = v52.numColumns
	end

	local maxTilesToShow2

	if isSeeAllTileEnabled(hideSeeAll, maxTilesToShow, v53, #entries, v35) then
		maxTilesToShow2 = v52.maxTilesToShow or #entries + 1
	end

	local v61

	if gameTileLayoutType == "Narrow" and not props.playerCountStyle then
		v61 = gameTileConstants.PlayerCountStyleValues.Footer
	else
		v61 = props.playerCountStyle
	end

	local isSponsoredFooterAllowed = props.isSponsoredFooterAllowed

	local friendFooterEnabled = props.friendFooterEnabled
	local v63 = props.pageContext == appPage.Home

	local experienceTile = module7.Constants.Context.ExperienceTile

	local topicId = if v23.isOmni and v23.sort then v23.sort.topicId else nil

	local playButtonStyle = props.playButtonStyle

	local onHoldableFocused = if v46 then v47.onHoldableFocused else nil
	local onHoldableUnfocused = if v46 then v47.onHoldableUnfocused else nil
	local shouldDisableHoldable = if v46 then v47.shouldDisableHoldable else nil

	local selectionOrderBase = props.selectionOrderBase

	local pageContext2 = props.pageContext

	if not fFlagLuaAppNarrowTileHideRating then
		v18 = nil
	end

	if not fFlagLuaAppNarrowTileHidePlayerCount then
		v19 = nil
	end

	local videoPlaybackContext = props.videoPlaybackContext
	local hasPrevalidatedVideoGamePlayability

	if fFlagLuaAppUsePrevalidatedVideoGamePlayability then
		hasPrevalidatedVideoGamePlayability = props.hasPrevalidatedVideoGamePlayability
	end

	local enableInstantPlay = if fFlagLuaAppContinueSortInstantPlay then props.enableInstantPlay else nil
	local v82 = if fFlagLuaAppContinueSortInstantPlay then props.instantPlayTreatment else nil
	local v83 = useRenderGameCollectionItem(
		v61,
		isSponsoredFooterAllowed,
		gameTileLayoutType,
		friendFooterEnabled,
		v63,
		formatted,
		v15,
		v26,
		v27,
		experienceTile,
		nil,
		nil,
		v35,
		topicId,
		maxTilesToShow2,
		nil,
		playButtonStyle,
		v54,
		shouldHideTileTitle,
		shouldHideTileMetadata,
		onHoldableFocused,
		onHoldableUnfocused,
		shouldDisableHoldable,
		v55,
		titleTextLines,
		nil,
		nil,
		v45,
		nil,
		selectionOrderBase,
		nil,
		nil,
		nil,
		pageContext2,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		v17,
		v18,
		v19,
		videoPlaybackContext,
		hasPrevalidatedVideoGamePlayability,
		enableInstantPlay,
		v82
	)

	local v84 = useCountdownSubtitleTextBinding(
		props.endTimestamp,
		props.countdownString,
		v23.sort and v23.sort.subtitle or ""
	)

	if not (props.endTimestamp and props.countdownString) then
		v84 = if v23.sort then v23.sort.subtitle or nil else nil
	end

	local v85 = module.useCallback(function()
		hoverTileCoordinator.default:reset()
	end, {})

	if not v23.gameSortDataFound then
		return nil
	end

	local v86, createElement, v87, v88, updatedTimestamp

	if fFlagLuaAppUseFrameBoundsImpressions or props.shouldUseFrameBoundsForImpressions then
		local createElement2 = module.createElement
		local v90 = {
			parentRef = ref2,
			pageContext = props.pageContext,
			impressionsTag = formatted,
			scrollViewPositionChangedSignal = v43,
			sendImpressions = v42,
			dataUpdatedTimestamp = 0
		}

		local v91 = if v23.gameSortContents then v23.gameSortContents.updatedTimestamp or nil else nil
		v90.dataUpdatedTimestamp = v91
		v86 = createElement2(frameBoundsImpressionsTracker, v90)

		if not v86 then
			createElement = module.createElement
			v87 = screenSizeImpressionsTracker
			v88 = {
				parentRef = ref2,
				pageContext = props.pageContext,
				impressionsTag = formatted,
				scrollViewPositionChangedSignal = v43,
				sendImpressions = v42,
				dataUpdatedTimestamp = 0
			}

			if v23.gameSortContents then
				updatedTimestamp = v23.gameSortContents.updatedTimestamp or nil
			end

			v88.dataUpdatedTimestamp = updatedTimestamp
			v86 = createElement(v87, v88)
		end
	else
		createElement = module.createElement
		v87 = screenSizeImpressionsTracker
		v88 = {
			parentRef = ref2,
			pageContext = props.pageContext,
			impressionsTag = formatted,
			scrollViewPositionChangedSignal = v43,
			sendImpressions = v42,
			dataUpdatedTimestamp = 0
		}

		if v23.gameSortContents then
			updatedTimestamp = v23.gameSortContents.updatedTimestamp or nil
		end

		v88.dataUpdatedTimestamp = updatedTimestamp
		v86 = createElement(v87, v88)
	end

	local v89 = (not fFlagLuaAppHomeGameCarouselRemount or props.pageContext ~= appPage.Home)
		and "GameCarousel"
		or `GameCarousel_{props.gameSortId}`

	local createElement2 = module.createElement
	local fragment = module.Fragment

	local createElement3 = module.createElement

	if not v16 then
		v20 = nil
	end

	local v92 = {
		collectionItemSize = v20,
		title = v23.sort and v23.sort.displayName or "",
		headerMenuItems = 0,
		subtitle = 0,
		backgroundMuralUrl = 0,
		onViewableItemsChanged = 0,
		onChangeCanvasPosition = 0,
		containerRef = 0,
		scrollingFrameRef = 0,
		tooltipInfoText = 0,
		hideHeaderButton = 0,
		items = 0,
		onActivateHeader = 0,
		onActivateSubtitle = 0,
		hideSubtitleChevron = 0,
		onActivateInfoIcon = 0,
		renderItem = 0,
		getItemHeight = 0,
		numColumns = 0,
		fractionalItemAmount = 0,
		columnGap = 0,
		sideMargin = 0,
		maxItemsToShow = 0,
		headerButtonText = 0,
		thresholdFromEnd = 0,
		onReachedThresholdFromEnd = 0,
		onScrollButtonEnter = 0,
		enableHoverOverflow = 0,
		testId = 0
	}

	if not (fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and v39) then
		v38 = nil
	end

	v92.headerMenuItems = v38

	v92.subtitle = v84
	v92.backgroundMuralUrl = backgroundMuralUrl
	v92.onViewableItemsChanged = v44
	v92.onChangeCanvasPosition = v44
	v92.containerRef = setState
	v92.scrollingFrameRef = ref2
	v92.tooltipInfoText = v41
	v92.hideHeaderButton = props.hideSeeAll
	v92.items = entries
	v92.onActivateHeader = v35

	if not (props.subtitleLinkPath or v32) then
		v37 = nil
	end

	v92.onActivateSubtitle = v37

	v92.hideSubtitleChevron = not props.subtitleLinkPath
	v92.onActivateInfoIcon = v40
	v92.renderItem = v83
	v92.getItemHeight = v59
	local v93 = if not v16 then v52.numColumns else nil
	v92.numColumns = v93
	local v94 = if not v16 then v52.fractionalItemAmount else nil
	v92.fractionalItemAmount = v94
	local v95 = if not v16 then v52.columnGap else nil
	v92.columnGap = v95
	local v96 = if not v16 then v52.sideMargin else nil
	v92.sideMargin = v96
	v92.maxItemsToShow = v52.maxTilesToShow
	v92.headerButtonText = v36
	v92.thresholdFromEnd = v52.loadMoreThreshold
	v92.onReachedThresholdFromEnd = v25
	v92.onScrollButtonEnter = v85

	if not v16 then
		v15 = nil
	end

	v92.enableHoverOverflow = v15
	local v97 = if props.gameSortId then `--{props.gameSortId}-game-collection-carousel` else nil
	v92.testId = v97
	local children = {
		[v89] = createElement3(collectionCarousel, v92),
		GameSortImpressionsDetector = module.createElement(waitForPropWrapper, {
			waitForProp = props.startRow,
			maxUpdatesToDelay = props.numUpdatesToDelayImpressions,
			wrappedComponent = v86
		}),
		ScrollDetector = module.createElement(scrollDetector, {
			scrollingFrameRef = ref2,
			sendScrollEvent = v29,
			onScrollStart = v21,
			onScrollSettled = v22
		})
	}

	local v98 = if v46 and v47.shouldRenderHoldToPlayLauncher then module.createElement(holdToPlayLauncher, {
		selectedIndex = v47.selectedIndex,
		selectedEntry = v47.selectedEntry,
		selectedNavigationUniverseId = v47.selectedNavigationUniverseId,
		holdState = v47.holdState,
		holdProgress = v47.holdProgress,
		cancelHold = v47.cancelHold,
		launchContext = module7.Constants.Context.HoldToPlayLauncher,
		referralSource = props.pageContext,
		reportExperienceLaunched = v27
	}) else nil
	children.HoldToPlayLauncher = v98
	return createElement2(fragment, nil, children)
end

return module.memo(GameCollectionCarousel)
