local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local CollectionViews = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/CollectionViews")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Localization")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Foundation")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppHooks")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppEnums")

local collectionCarousel = CollectionViews.CollectionCarousel
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local useCollectionLayout = CollectionViews.useCollectionLayout
local collectionViewTypes = CollectionViews.CollectionViewTypes
local usePageSideMargin = CollectionViews.usePageSideMargin
local collectionItemSize = collectionViewTypes.CollectionItemSize
local useLocalization = Localization.Hooks.useLocalization
local TileComponents = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Common/TileComponents")
local tile = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Common/Enums").Tile
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Common/Constants")
local useSocialCarouselContext = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Contexts/useSocialCarouselContext")
local useColdStartLayoutReady = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Hooks/useColdStartLayoutReady")
local useAddFriendsTileSeenImpression = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Hooks/useAddFriendsTileSeenImpression")
local useTokens = Foundation.Hooks.useTokens
local useTilesSeenCollection = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Analytics/useTilesSeenCollection")
local FFlagSocialCarouselShowLoadingSkeleton = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselShowLoadingSkeleton")
local defineFastFlag = game:DefineFastFlag("FixCarouselTileSizeScaling", false)
local FFlagFlyoutHideFriendsHeader = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagFlyoutHideFriendsHeader")
local flyoutSidePanelIXP = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedExperimentDefinition").FlyoutSidePanelIXP
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags")
local fFlagEnableFlyoutFriendsHeaderFix = SharedFlags.FFlagEnableFlyoutFriendsHeaderFix
local fFlagLuaAppCompositionAlways = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagLuaAppCompositionAlways
local fFlagLuaAppFriendsSortHeaderByPosition = SharedFlags.FFlagLuaAppFriendsSortHeaderByPosition
local fFlagSocialCarouselInGameTitleMarquee = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagSocialCarouselInGameTitleMarquee
local fFlagSocialCarouselBuildPresence = SharedFlags.FFlagSocialCarouselBuildPresence

local FFlagSocialCarouselLogNewFriendRequestsBadge = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselLogNewFriendRequestsBadge")
local fFlagShowRequestsInCarouselForAllUsers = SharedFlags.FFlagShowRequestsInCarouselForAllUsers
local FFlagSocialCarouselXXSmallTiles = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselXXSmallTiles")
local FFlagSocialCarouselXSmallTileText = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselXSmallTileText")
local marqueeScrollContext = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Stores/MarqueeSession/MarqueeScrollContext").MarqueeScrollContext
local useCarouselMarquee

if fFlagSocialCarouselInGameTitleMarquee then
	useCarouselMarquee = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Components/Carousel/useCarouselMarquee").useCarouselMarquee
else
	useCarouselMarquee = nil
end

local function friendTileMarqueeProps(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13)
	if p2 ~= tile.Friend or p4 == nil then
		return nil, nil, nil, nil, nil, nil, nil
	end

	local v5 = p4[p3] == true and (p5 and "Paused" or "Playing") or "Idle"

	if not p10 then
		p7 = nil
	end

	local v6 = p11 or p12

	if not v6 then
		p8 = nil
	end

	if not v6 then
		p9 = nil
	end

	return v5, p7, p6, p8, p9, p12 and true or nil, p13
end

local v5 = {}
local v6 = {
	[tile.AddFriends] = "add-friends",
	[tile.ShareQR] = "share-qr",
	[tile.StartSquad] = "start-squad",
	[tile.Skeleton] = "skeleton"
}

local function findAddFriendsTileIndex(list)
	if list == nil then
		return nil
	end

	for i, item in ipairs(list) do
		if item and item.tileType == tile.AddFriends then
			return i
		end
	end

	return nil
end

local function Carousel(props)
	local v7 = fFlagLuaAppCompositionAlways or props.appCompositionEnabled
	local v8 = if defineFastFlag then useTokens() else nil
	local v9 = useSocialCarouselContext()
	local v10 = useTilesSeenCollection()
	local state, setState = React.useState(nil)
	local ref = React.useRef(nil)
	local ref2 = React.useRef({ startIndex = 1, endIndex = 1 })
	local ref3 = React.useRef(false)
	local ref4 = React.useRef(nil)
	local ref5 = React.useRef(nil)

	local v11 = if FFlagSocialCarouselShowLoadingSkeleton then not v9.isLoading and v9.friendCount > 0 else v9.friendCount > 0
	local v12

	if v11 then
		v12 = {
			Constants.LOCALIZATION.FRIENDS_LABEL_WITH_COUNT,
			friendCount = v9.friendCount
		}
	else
		v12 = Constants.LOCALIZATION.FRIENDS_LABEL
	end

	local v13 = useLocalization({ friendsLabel = v12 })

	local v14 = if not fFlagLuaAppCompositionAlways then usePageSideMargin(state) else nil

	if v7 then
		v14 = nil
	end

	local v15 = useCollectionLayoutParams(collectionItemSize.XSmall, state, true, {
		sideMargin = v14
	})
	local v16

	if FFlagSocialCarouselXXSmallTiles or FFlagSocialCarouselXSmallTileText then
		v16 = RobloxAppHooks.useDeviceType() == RobloxAppEnums.DeviceType.Phone
	else
		v16 = false
	end

	local v17 = useCollectionLayout(collectionItemSize.XSmall)

	local v18 = if FFlagSocialCarouselXXSmallTiles and v16 then v17.itemsPerRow + 1 else v17.itemsPerRow
	local v19 = if v7 then v18 else v15.numColumns

	local state2, setState2 = React.useState(Vector2.zero)
	local v22 = useColdStartLayoutReady(RobloxAppHooks.useDeviceOrientation() ~= nil, RobloxAppHooks.useScreenSize(), state2.X, v19)
	local v23 = React.useCallback(function(p2)
		setState2(p2)
	end, {})
	local ref6, setState3

	if FFlagSocialCarouselLogNewFriendRequestsBadge then
		local v24 = React.useMemo(function()
			local tiles = v9.tiles

			if tiles == nil then
				return nil
			end

			for i, tile2 in ipairs(tiles) do
				if tile2 and tile2.tileType == tile.AddFriends then
					return i
				end
			end

			return nil
		end, { v9.tiles })
		ref6 = React.useRef(nil)
		local state3
		state3, setState3 = React.useState(nil)

		if state3 == nil or v24 == nil or not (state3.startIndex <= v24 and v24 <= state3.endIndex) then
			v24 = nil
		end

		useAddFriendsTileSeenImpression(v24)
	else
		setState3 = nil
		ref6 = nil
	end

	React.useEffect(function()
		if v19 ~= ref4.current then
			ref4.current = v19
			ref3.current = false

			if ref5.current then
				pcall(task.cancel, ref5.current)
			end

			ref5.current = task.delay(0.2, function()
				ref3.current = true
				ref5.current = nil
			end)
		end
	end, { v19 })

	React.useEffect(function()
		return function()
			if ref5.current then
				pcall(task.cancel, ref5.current)
			end
		end
	end, {})

	local v24 = if FFlagSocialCarouselXSmallTileText and v16 then Constants.XSMALL_TILE_TEXT_HEIGHT else Constants.TILE_TEXT_HEIGHT
	local useCallback = React.useCallback
	local function fn(p2)
		local v25 = if defineFastFlag then v24 * v8.Config.UI.Scale else v24
		return p2 + v25
	end

	local v26 = if FFlagSocialCarouselXSmallTileText then v24 else nil
	local v27 = if FFlagSocialCarouselXSmallTileText and v8 then v8.Config.UI.Scale else nil
	local v28 = useCallback(fn, { v26, v27 })

	local selectionOrderBase = v9.selectionOrderBase
	local isLoading = FFlagSocialCarouselShowLoadingSkeleton and v9.isLoading
	local activeByIndex, v29, onMarqueeFinished, onManualMarqueeStart, onManualMarqueeEnd, marqueeRunId, v30, v31, v32, v33, scrollContext

	if fFlagSocialCarouselInGameTitleMarquee then
		local v34 = v9.source == Constants.ANALYTICS.SRC.HOMEPAGE_FRIENDS_CAROUSEL

		local tiles = v9.tiles
		local v36

		if fFlagSocialCarouselBuildPresence then
			v36 = v9.openGameJoinCardUserId or v9.openBuildCardUserId
		else
			v36 = v9.openGameJoinCardUserId
		end

		local v37 = useCarouselMarquee(ref, tiles, v36, {
			appCompositionEnabled = v7,
			itemsPerRow = v19,
			showSkeleton = isLoading,
			isColdStartLayoutReady = v22,
			defaultSkeletonCount = 5,
			containerFrame = state,
			gutter = v17.gutter,
			carouselPeek = v17.carouselPeek,
			columnGap = v15.columnGap,
			sideMargin = v15.sideMargin,
			fractionalItemAmount = v15.fractionalItemAmount,
			maxTilesToShow = v15.maxTilesToShow
		}, v9.joinPopoverUserIdRef, v9.joinSheetUserIdRef, v9.source, v34)

		activeByIndex = v37.activeByIndex
		v29 = v37.isPaused
		onMarqueeFinished = v37.onMarqueeFinished
		onManualMarqueeStart = v37.onManualMarqueeStart
		onManualMarqueeEnd = v37.onManualMarqueeEnd
		marqueeRunId = v37.marqueeRunId
		v30 = v37.handsOff
		v31 = v37.desktopEnabled
		v32 = v37.consoleEnabled
		v33 = v37.marqueeShortTitlesEnabled == true
		scrollContext = v37.scrollContext
	else
		activeByIndex = nil
		v29 = false
		marqueeRunId = nil
		onMarqueeFinished = nil
		onManualMarqueeStart = nil
		onManualMarqueeEnd = nil
		v30 = false
		v31 = false
		v32 = false
		v33 = false
	end

	local v34 = if FFlagSocialCarouselXXSmallTiles then v16 and v7 == true else nil
	local useCallback2 = React.useCallback
	local function fn2(p2, p3, p4)
		local v35 = if selectionOrderBase then selectionOrderBase + p3 else nil
		local v36, v37, v38, v39, v40, v41, v42

		if fFlagSocialCarouselInGameTitleMarquee then
			local v43 = activeByIndex
			local v44 = v29
			v36 = marqueeRunId
			v37 = onMarqueeFinished
			v38 = onManualMarqueeStart
			v39 = onManualMarqueeEnd
			local v45 = v30
			local v46 = v31
			local v47 = v32
			v40 = v33

			if p2.tileType == tile.Friend and v43 ~= nil then
				v41 = v43[p3] == true and (v44 and "Paused" or "Playing") or "Idle"

				if not v45 then
					v37 = nil
				end

				local v48 = v46 or v47

				if not v48 then
					v38 = nil
				end

				if not v48 then
					v39 = nil
				end

				v42 = v47 and true or nil
			else
				v37 = nil
				v36 = nil
				v38 = nil
				v39 = nil
				v40 = nil
			end
		end

		local v43 = TileComponents[p2.tileType](p2, p3, p4, v35, function(p5, p6, p7)
			if fFlagShowRequestsInCarouselForAllUsers and p7 then
				local current = ref2.current

				if current.startIndex <= p6 and p6 <= current.endIndex then
					v10.addTileToCollection(p5, p6, p7)
				end
			end

			if props.onTileContentChanged then
				props.onTileContentChanged(p5, p6, fFlagShowRequestsInCarouselForAllUsers and p7 or p2)
			end
		end, v34, v41, v37, v36, v38, v39, v42, v40)

		local v44 = v6[p2.tileType]

		if not v44 then
			return v43, p2.tileType
		end

		local sortAnalyticsData = v9.sortAnalyticsData
		local source = v9.source or "carousel"
		local v45 = not sortAnalyticsData and 1 or sortAnalyticsData.sortIndex
		v43 = React.cloneElement(v43, {
			testId = `--social-social-carousel-view-{v44}-{source}-{v45}-{p3}`
		})

		return v43, p2.tileType
	end

	local onTileContentChanged = props.onTileContentChanged
	local source = v9.source
	local sortAnalyticsData = v9.sortAnalyticsData
	local v36 = if fFlagShowRequestsInCarouselForAllUsers then v10 else nil
	local v37 = if fFlagSocialCarouselInGameTitleMarquee then activeByIndex else nil
	local v38 = if fFlagSocialCarouselInGameTitleMarquee then v29 else nil
	local v39 = if fFlagSocialCarouselInGameTitleMarquee then onMarqueeFinished else nil
	local v40 = if fFlagSocialCarouselInGameTitleMarquee then marqueeRunId else nil
	local v41 = if fFlagSocialCarouselInGameTitleMarquee then onManualMarqueeStart else nil
	local v42 = if fFlagSocialCarouselInGameTitleMarquee then onManualMarqueeEnd else nil
	local v43 = if fFlagSocialCarouselInGameTitleMarquee then v30 else nil
	local v44 = if fFlagSocialCarouselInGameTitleMarquee then v31 else nil
	local v45 = if fFlagSocialCarouselInGameTitleMarquee then v32 else nil
	local v47 = useCallback2(fn2, {
		selectionOrderBase,
		v34,
		onTileContentChanged,
		source,
		sortAnalyticsData,
		v36,
		v37,
		v38,
		v39,
		v40,
		v41,
		v42,
		v43,
		v44,
		v45,
		if fFlagSocialCarouselInGameTitleMarquee then v33 else nil
	})

	local v48 = React.useCallback(function(p2, p3)
		if FFlagSocialCarouselLogNewFriendRequestsBadge and setState3 ~= nil and ref6 ~= nil then
			local current = ref6.current

			if current == nil or current.startIndex ~= p2 or current.endIndex ~= p3 then
				local v49 = { startIndex = p2, endIndex = p3 }

				ref6.current = v49
				setState3(v49)
			end
		end

		if v9.unifiedLogging then
			v9.unifiedLogging.onCollectionViewabilityChanged(p2, p3)
		end

		if v9.tiles and state and ref.current and ref3.current then
			local current = ref.current
			local absoluteSize = state.AbsoluteSize
			local canvasPosition = current.CanvasPosition
			local v49 = absoluteSize.X / v19
			local x = canvasPosition.X
			local x2 = absoluteSize.X

			local v50 = math.max(1, math.floor(x / v49) + 1)

			local v51 = math.min(#v9.tiles, (math.ceil((x + x2) / v49)))

			ref2.current = { startIndex = v50, endIndex = v51 }

			for i = v50, v51 do
				local tile2 = v9.tiles[i]

				if tile2 and tile2.id then
					v10.addTileToCollection(tile2.id, i, tile2)
				end
			end
		end
	end, {
		props.onViewableItemsChanged,
		v9.tiles,
		v9.unifiedLogging,
		state,
		ref,
		v19,
		v10,
		setState3,
		ref6
	})

	local v49 = React.useMemo(function()
		local result = {}

		if not FFlagSocialCarouselShowLoadingSkeleton then
			return result
		end

		for i = 1, (v19 or 5) + 1 do
			result[i] = {
				id = "skeleton_" .. i,
				tileType = tile.Skeleton
			}
		end

		return result
	end, { v19 })

	if not isLoading then
		v49 = v9.tiles
	end

	if not v22 then
		v49 = v5
	end

	local createElement = React.createElement
	local v51 = { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ref = 0 }

	local v52 = if fFlagShowRequestsInCarouselForAllUsers then props.carouselFrameRef else nil
	v51.ref = v52
	local v53 = {
		UIPadding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, 0),
			PaddingRight = UDim.new(0, 0)
		}),
		CollectionCarousel = 0,
		ScreenSizeImpressionsTracker = 0
	}

	local createElement2 = React.createElement
	local v55 = {
		containerRef = setState,
		scrollingFrameRef = ref,
		onContainerSizeChanged = v23,
		LayoutOrder = 1,
		title = v13.friendsLabel,
		items = v49,
		renderItem = v47,
		getItemHeight = v28,
		collectionItemSize = 0,
		numColumns = 0,
		fractionalItemAmount = 0,
		columnGap = 0,
		sideMargin = 0,
		maxItemsToShow = 0,
		thresholdFromEnd = 0,
		onViewableItemsChanged = 0,
		onChangeCanvasPosition = 0,
		onActivateHeader = 0,
		headerComponent = 0
	}

	local v56 = if v7 then collectionItemSize.XSmall else nil
	v55.collectionItemSize = v56

	if v7 then
		if not (FFlagSocialCarouselXXSmallTiles and v16) then
			v18 = nil
		end
	else
		v18 = v15.numColumns
	end

	v55.numColumns = v18

	local v57 = if not v7 then v15.fractionalItemAmount else nil
	v55.fractionalItemAmount = v57
	local v58 = if not v7 then v15.columnGap else nil
	v55.columnGap = v58
	local v59 = if not v7 then v15.sideMargin else nil
	v55.sideMargin = v59
	v55.maxItemsToShow = v15.maxTilesToShow
	v55.thresholdFromEnd = v15.loadMoreThreshold

	if isLoading or not v22 then
		v48 = nil
	end

	v55.onViewableItemsChanged = v48
	local v60 = if v9.unifiedLogging and not isLoading and v22 then v9.unifiedLogging.onCollectionViewabilityChanged else nil
	v55.onChangeCanvasPosition = v60

	v55.onActivateHeader = props.onActivateHeader
	local v61

	if fFlagLuaAppFriendsSortHeaderByPosition then
		if v9.hideCarouselHeader then
			v61 = React.createElement(React.Fragment, nil, {})
		end
	elseif v9.hideCarouselHeader then
		v61 = React.createElement(React.Fragment, nil, {})
	elseif FFlagFlyoutHideFriendsHeader then
		local v62

		if fFlagEnableFlyoutFriendsHeaderFix then
			v62 = flyoutSidePanelIXP.isFriendsSortHeaderHiddenInFlyoutIxp()
		else
			v62 = flyoutSidePanelIXP.isFlyoutSidePanelEnabled()
		end

		if v62 then
			v61 = React.createElement(React.Fragment, nil, {})
		end
	end

	v55.headerComponent = v61
	v53.CollectionCarousel = createElement2(collectionCarousel, v55)

	local v62 = if v9.unifiedLogging and v22 then v9.unifiedLogging.renderImpressionsTrackerComponent(ref) else nil
	v53.ScreenSizeImpressionsTracker = v62
	local element = createElement("Frame", v51, v53)

	if scrollContext == nil then
		return element
	end

	return React.createElement(marqueeScrollContext.Provider, { value = scrollContext }, {
		Carousel = element
	})
end

return Carousel
