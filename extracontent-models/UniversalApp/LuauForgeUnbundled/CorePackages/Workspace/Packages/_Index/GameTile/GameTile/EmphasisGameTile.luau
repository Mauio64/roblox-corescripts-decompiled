local UserGameSettings = UserSettings():GetService("UserGameSettings")

local module = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/GameTileView")
local getGameTileLayoutData = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/getGameTileLayoutData")
require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/GameTileTypes")
local formatExperienceThumbnail = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/formatExperienceThumbnail")
local module4 = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/Footer/GameStats")
local GameTileConstants = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/GameTileConstants")
local GameTileViewConfig = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/GameTileViewConfig")
local CreatorNameMetadata = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/Footer/CreatorNameMetadata")
local AppExperienceActionRow = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/AppExperienceActionRow")
local useIsHoveredTile = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/useIsHoveredTile")
local GridTileTextFooter = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/Footer/GridTileTextFooter")
local ItemLayoutDataParsingUtils = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/ItemLayoutDataParsingUtils")
local HoverTileCoordinator = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/HoverTileCoordinator")
local getTileBadgeByPositionConfigFromEntry = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/getTileBadgeByPositionConfigFromEntry")

local gameCollectionItemTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/DiscoveryTypes").GameCollectionItemTypes
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/React")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RoactUtils")
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local gameInfosReducer = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/GameInfosRodux").GameInfosReducer
local GameHydrationReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/GameHydrationReact")
local apiFetchGameDetails = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/GameDetailRodux").GameDetails.ApiFetchGameDetails
local roactNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RoactServiceTags").RoactNetworking
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RobloxAppHooks").useRoactService
local impressionsTagUtility = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Impressions").ImpressionsTagUtility
local useTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Foundation").Hooks.useTokens
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Style").useDesignTokens
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/AppCommonLib").IsVRAppBuild
local sponsoredGamesRecordClick = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/DiscoveryAnalytics").Requests.sponsoredGamesRecordClick
local useTagAsViewportAutoplayCandidate = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/VideoUtils").useTagAsViewportAutoplayCandidate

local GameTileThumbnailBadges = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/Overlays/GameTileThumbnailBadges")
local fFlagLuaAppTileVideoCandidateOnly = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/SharedFlags").FFlagLuaAppTileVideoCandidateOnly
local fFlagLuaAppHomeThumbnailPrefetch = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/SharedFlags").FFlagLuaAppHomeThumbnailPrefetch

local v5 = if fFlagLuaAppHomeThumbnailPrefetch then require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/resolveGameTileThumbnailUri") else nil

return function(props)
	local v6 = useDesignTokens()
	local v7 = useTokens()

	local universeId = props.entry.universeId

	local v8 = useSelector(function(p2)
		return p2.Personalization[gameInfosReducer.key][universeId]
	end)

	local v9 = GameHydrationReact.useGameInfo(universeId)
	local v10 = GameHydrationReact.useGameVotes(universeId)
	local v11 = useSelector(function(p2)
		return p2.GameDetails[universeId]
	end)

	local v12 = useRoactService(roactNetworking)
	local v13 = useDispatch()
	React.useEffect(function()
		if v11 then
			return
		end

		v13(apiFetchGameDetails.Fetch(v12, { universeId }))
	end, { v11, universeId, v12, v13 })

	local v14 = getGameTileLayoutData(v8, props.topicId)

	local gameTileLayoutType = props.gameTileLayoutType or "Narrow"
	local v15 = gameTileLayoutType == "Wide" or gameTileLayoutType == "Event"

	local v16 = GameHydrationReact.useLargeGameIcon(universeId) or ""
	local v17

	if fFlagLuaAppHomeThumbnailPrefetch then
		v17 = v5({
			iconUrl = v16,
			universeId = universeId,
			placeId = props.entry.placeId,
			useGridTile = v15,
			isEmphasized = true,
			perEntryWideAssetId = props.entry.primaryWideImageAssetId,
			game = v8,
			topicId = props.topicId
		})
	else
		v17 = formatExperienceThumbnail(
			(if props.entry.primaryWideImageAssetId then props.entry.primaryWideImageAssetId else ItemLayoutDataParsingUtils.getWideImageAssetId(v14)) or v8 and v8.primaryWideAssetId or nil,
			props.entry.placeId,
			true
		)

		if not v15 then
			v17 = v16
		end
	end

	local imageAspectRatio = GameTileViewConfig.getImageAspectRatio(gameTileLayoutType)

	local title = v14 and v14.title or v9 and v9.name or ""

	local v18 = not isVRAppBuild() and props.useHoverTile and props.impressionsTag ~= nil and true or false
	local ref = React.useRef(nil)
	local v19 = useIsHoveredTile(ref, `{props.impressionsTag or ""}_{props.index}_{gameTileLayoutType}`, v18)

	local v20 = React.useCallback(function()
		if v19 then
			HoverTileCoordinator.default:reset()
		end

		local v21 = {
			source = props.source,
			index = props.index,
			referralSource = props.referralSource,
			onPeekViewClosed = props.onPeekViewClosed,
			experienceJoinData = {
				tileType = props.entry.tileType or gameCollectionItemTypes.GameCollectionItemType.EmphasisTile,
				nativeAdData = props.entry.adId
			}
		}

		props.navigateToGameDetails(universeId, v21)

		props.reportGameDetailOpened(props.index, universeId)

		if props.entry.isSponsored then
			sponsoredGamesRecordClick(v12, props.entry.adId)
		end
	end, {
		universeId,
		props.source,
		props.onPeekViewClosed,
		props.entry.isSponsored,
		props.entry.adId,
		props.reportGameDetailOpened,
		v12,
		props.navigateToGameDetails,
		props.referralSource,
		props.index,
		v19
	})

	local showDescription = props.showDescription or false

	local upVotes = v10 and v10.upVotes or 0
	local downVotes = v10 and v10.downVotes or 0

	local hasVerifiedBadge = v11 and v11.creator and v11.creator.hasVerifiedBadge
	local description = v11 and v11.description or ""
	local licenseDescription = if v11 then v11.licenseDescription or nil else nil
	local v21 = if v11 then v11.localizedFiatPrice or nil else nil

	local v22 = licenseDescription or v21

	local hideGameStats = props.hideGameStats or showDescription or v22 ~= nil

	local name = v9 and v9.creator and v9.creator.name

	if name == "" or not name then
		name = v11 and v11.creator and v11.creator.name
	end

	local v23 = v22 and 2 or 3
	local v24 = React.useMemo(function()
		local total = 0

		if name and name ~= "" then
			total += 1
		end

		if showDescription then
			total += v23
		end

		if not hideGameStats then
			total += 1
		end

		if v22 then
			total += 1
		end

		return total
	end, { name, showDescription, hideGameStats, v22, v23 })

	local isContained = props.isContained or false

	local playButtonHeight = GameTileViewConfig.getElementSizes(v6, props.textSizeOffset, 1, v7, true, v24).playButtonHeight

	local v25 = React.useCallback(function(...)
		if v19 then
			HoverTileCoordinator.default:reset()
		end

		if props.reportExperienceLaunched then
			props.reportExperienceLaunched(...)
		end
	end, { v19, props.reportExperienceLaunched })

	local v26 = React.useMemo(function()
		return React.createElement(AppExperienceActionRow, {
			universeId = universeId,
			referralSource = props.referralSource,
			launchSource = "FeaturedSearchTile",
			reportExperienceLaunched = v25,
			openGameDetails = v20,
			entry = props.entry,
			launchExperienceEventContext = props.launchExperienceEventContext,
			showButtonText = imageAspectRatio > 1,
			horizontalPadding = 0,
			verticalPadding = 0,
			height = playButtonHeight,
			index = props.index,
			isUnifiedGameTileEnabled = true
		})
	end, {
		universeId,
		props.referralSource,
		v25,
		v20,
		props.entry,
		props.launchExperienceEventContext,
		playButtonHeight,
		props.index,
		imageAspectRatio
	})

	local v27 = React.useMemo(function()
		local createElement = React.createElement
		local fragment = React.Fragment
		local children = {
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			ExtraMetadata = 0,
			CreatorName = 0,
			GameStats = 0,
			Description = 0
		}

		local v29 = if v22 then React.createElement(GridTileTextFooter, {
			text = v22,
			LayoutOrder = 1,
			useLargerFont = true,
			isUnifiedGameTile = true
		}) else nil
		children.ExtraMetadata = v29

		children.CreatorName = React.createElement(CreatorNameMetadata, {
			name = name,
			hasVerifiedBadge = hasVerifiedBadge,
			LayoutOrder = 2
		})

		local createElement2 = React.createElement
		local v32 = {
			totalUpVotes = upVotes,
			totalDownVotes = downVotes,
			playerCount = 0
		}

		local v33 = if props.playerCountStyle == GameTileConstants.PlayerCountStyleValues.Footer then props.entry.playerCount else nil
		v32.playerCount = v33
		children.GameStats = createElement2(module4, {
			stats = v32,
			isGridTile = v15,
			hideGameStats = hideGameStats,
			gameTileLayoutType = gameTileLayoutType,
			LayoutOrder = 3,
			useLargerFont = true,
			isUnifiedGameTile = true
		})

		local v34 = if showDescription then React.createElement(GridTileTextFooter, {
			text = description,
			LayoutOrder = 4,
			linesOfText = v23,
			useLargerFont = true,
			isUnifiedGameTile = true,
			TextYAlignment = Enum.TextYAlignment.Top,
			ClipsDescendants = true,
			TextWrapped = true
		}) else nil
		children.Description = v34
		return createElement(fragment, {}, children)
	end, {
		name,
		upVotes,
		downVotes,
		props.playerCountStyle,
		props.entry.playerCount,
		v15,
		hideGameStats,
		gameTileLayoutType,
		showDescription,
		description,
		v22,
		hasVerifiedBadge,
		v23
	})

	local state, setState = React.useState(Vector2.new(0, 0))

	local v28 = React.useMemo(function()
		local tileHeight = GameTileViewConfig.getTileHeight(
			v6,
			state.X,
			gameTileLayoutType,
			isContained,
			false,
			false,
			props.textSizeOffset,
			nil,
			1,
			v24,
			v7,
			true
		)

		return state.Y - tileHeight
	end, {
		v6,
		state,
		gameTileLayoutType,
		isContained,
		props.textSizeOffset,
		1,
		v24,
		v7
	})

	local ref2 = React.useRef(nil)
	React.useEffect(function()
		impressionsTagUtility.AddTag(ref2, props.impressionsTag, props.index)
		return function()
			impressionsTagUtility.RemoveTag(ref2, props.impressionsTag, props.index)
		end
	end, { props.impressionsTag, props.index })

	useTagAsViewportAutoplayCandidate(
		ref2,
		props.videoPlaybackContext,
		if fFlagLuaAppTileVideoCandidateOnly then false else nil
	)

	local v31 = getTileBadgeByPositionConfigFromEntry(props.entry)
	local v32

	if v31 then
		v32 = React.createElement(GameTileThumbnailBadges, { tileBadgesByPosition = v31 })
	end

	local createElement = React.createElement
	local v34 = {
		BackgroundTransparency = 1,
		LayoutOrder = props.layoutOrder,
		ZIndex = -props.index
	}

	local createElement2 = React.createElement
	local v37 = {
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromScale(0, 0),
		Size = props.size,
		BackgroundTransparency = 1,
		ref = ref2,
		[React.Change.AbsoluteSize] = function(p2)
			setState(p2.AbsoluteSize)
		end
	}

	local createElement3 = React.createElement
	local v40 = {
		forwardRef = ref,
		SelectionOrder = props.SelectionOrder,
		isDisabled = props.isDisabled,
		onActivated = v20,
		onSelectionGained = props.onSelectionGained,
		onSelectionLost = props.onSelectionLost,
		image = v17,
		title = title,
		numLinesForTitle = 1,
		numLinesForMetadata = v24,
		isHovered = v19,
		footerMetadata = v27,
		isUnifiedGameTile = true,
		imageAspectRatio = imageAspectRatio,
		isContained = isContained,
		extraFooterContent = 0,
		extraFooterSpace = 0,
		hidePlayButton = true,
		reducedMotion = 0,
		thumbnailOverlay = 0
	}

	if showDescription then
		v26 = nil
	end

	v40.extraFooterContent = v26

	if showDescription then
		v28 = nil
	end

	v40.extraFooterSpace = v28

	v40.reducedMotion = UserGameSettings.ReducedMotion
	v40.thumbnailOverlay = v32
	return createElement("Frame", v34, {
		EmphasisTileContainer = createElement2("Frame", v37, {
			GameTileView = createElement3(module, v40)
		})
	})
end
