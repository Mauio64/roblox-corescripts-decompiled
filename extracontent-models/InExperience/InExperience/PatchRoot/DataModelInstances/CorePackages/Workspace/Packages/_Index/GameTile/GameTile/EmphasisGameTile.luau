local GameTile = script:FindFirstAncestor("GameTile")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local GameTileView = require(GameTile.GameTileView)
local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)
require(GameTile.GameTileTypes)
local formatExperienceThumbnail = require(GameTile.formatExperienceThumbnail)
local GameStats = require(GameTile.Footer.GameStats)
local GameTileConstants = require(GameTile.GameTileConstants)
local GameTileViewConfig = require(GameTile.GameTileViewConfig)
local CreatorNameMetadata = require(GameTile.Footer.CreatorNameMetadata)
local AppExperienceActionRow = require(GameTile.AppExperienceActionRow)
local useIsHoveredTile = require(GameTile.useIsHoveredTile)
local GridTileTextFooter = require(GameTile.Footer.GridTileTextFooter)
local ItemLayoutDataParsingUtils = require(GameTile.ItemLayoutDataParsingUtils)
local HoverTileCoordinator = require(GameTile.HoverTileCoordinator)
local getTileBadgeByPositionConfigFromEntry = require(GameTile.getTileBadgeByPositionConfigFromEntry)

local parent = GameTile.Parent
local DiscoveryTypes = require(parent.DiscoveryTypes)
local GameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local GameInfosRodux = require(parent.GameInfosRodux)
local GameInfosReducer = GameInfosRodux.GameInfosReducer
local GameHydrationReact = require(parent.GameHydrationReact)
local GameDetailRodux = require(parent.GameDetailRodux)
local ApiFetchGameDetails = GameDetailRodux.GameDetails.ApiFetchGameDetails
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local Impressions = require(parent.Impressions)
local ImpressionsTagUtility = Impressions.ImpressionsTagUtility
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local AppCommonLib = require(parent.AppCommonLib)
local IsVRAppBuild = AppCommonLib.IsVRAppBuild
local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local sponsoredGamesRecordClick = DiscoveryAnalytics.Requests.sponsoredGamesRecordClick
local VideoUtils = require(parent.VideoUtils)
local useTagAsViewportAutoplayCandidate = VideoUtils.useTagAsViewportAutoplayCandidate

local GameTileThumbnailBadges = require(GameTile.Overlays.GameTileThumbnailBadges)
local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppTileVideoCandidateOnly = SharedFlags.FFlagLuaAppTileVideoCandidateOnly
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppHomeThumbnailPrefetch = SharedFlags2.FFlagLuaAppHomeThumbnailPrefetch
local resolveGameTileThumbnailUri

if FFlagLuaAppHomeThumbnailPrefetch then
	resolveGameTileThumbnailUri = require(GameTile.resolveGameTileThumbnailUri)
else
	resolveGameTileThumbnailUri = nil
end

return function(props)
	local v = useDesignTokens()
	local v2 = useTokens()

	local universeId = props.entry.universeId

	local Game = useSelector(function(p)
		return p.Personalization[GameInfosReducer.key][universeId]
	end)

	local v3 = GameHydrationReact.useGameInfo(universeId)
	local v4 = GameHydrationReact.useGameVotes(universeId)
	local v5 = useSelector(function(p)
		return p.GameDetails[universeId]
	end)

	local v6 = useRoactService(RoactNetworking)
	local v7 = useDispatch()
	React.useEffect(function()
		if v5 then
			return
		end

		v7(ApiFetchGameDetails.Fetch(v6, { universeId }))
	end, { v5, universeId, v6, v7 })

	local gameTileLayoutData = getGameTileLayoutData(Game, props.topicId)

	local gameTileLayoutType = props.gameTileLayoutType or "Narrow"
	local v8 = gameTileLayoutType == "Wide" or gameTileLayoutType == "Event"

	local iconUrl = GameHydrationReact.useLargeGameIcon(universeId) or ""
	local image

	if FFlagLuaAppHomeThumbnailPrefetch then
		image = resolveGameTileThumbnailUri({
			iconUrl = iconUrl,
			universeId = universeId,
			placeId = props.entry.placeId,
			useGridTile = v8,
			isEmphasized = true,
			perEntryWideAssetId = props.entry.primaryWideImageAssetId,
			game = Game,
			topicId = props.topicId
		})
	else
		local v9

		if props.entry.primaryWideImageAssetId then
			v9 = props.entry.primaryWideImageAssetId
		else
			v9 = ItemLayoutDataParsingUtils.getWideImageAssetId(gameTileLayoutData)
		end

		image = formatExperienceThumbnail(v9 or Game and Game.primaryWideAssetId or nil, props.entry.placeId, true)

		if not v8 then
			image = iconUrl
		end
	end

	local imageAspectRatio = GameTileViewConfig.getImageAspectRatio(gameTileLayoutType)

	local title = gameTileLayoutData and gameTileLayoutData.title or v3 and v3.name or ""

	local v9 = not IsVRAppBuild() and props.useHoverTile and props.impressionsTag ~= nil and true or false
	local ref = React.useRef(nil)
	local isHovered = useIsHoveredTile(ref, `{props.impressionsTag or ""}_{props.index}_{gameTileLayoutType}`, v9)

	local v10 = React.useCallback(function()
		if isHovered then
			HoverTileCoordinator.default:reset()
		end

		local v10 = {
			source = props.source,
			index = props.index,
			referralSource = props.referralSource,
			onPeekViewClosed = props.onPeekViewClosed,
			experienceJoinData = {
				tileType = props.entry.tileType or GameCollectionItemTypes.GameCollectionItemType.EmphasisTile,
				nativeAdData = props.entry.adId
			}
		}

		props.navigateToGameDetails(universeId, v10)

		props.reportGameDetailOpened(props.index, universeId)

		if props.entry.isSponsored then
			sponsoredGamesRecordClick(v6, props.entry.adId)
		end
	end, {
		universeId,
		props.source,
		props.onPeekViewClosed,
		props.entry.isSponsored,
		props.entry.adId,
		props.reportGameDetailOpened,
		v6,
		props.navigateToGameDetails,
		props.referralSource,
		props.index,
		isHovered
	})

	local showDescription = props.showDescription or false

	local upVotes = v4 and v4.upVotes or 0
	local downVotes = v4 and v4.downVotes or 0

	local hasVerifiedBadge = v5 and v5.creator and v5.creator.hasVerifiedBadge
	local description = v5 and v5.description or ""
	local licenseDescription

	if v5 then
		licenseDescription = v5.licenseDescription or nil
	end

	local v11

	if v5 then
		v11 = v5.localizedFiatPrice or nil
	end

	local text = licenseDescription or v11

	local hideGameStats = props.hideGameStats or showDescription or text ~= nil

	local name = v3 and v3.creator and v3.creator.name

	if name == "" or not name then
		name = v5 and v5.creator and v5.creator.name
	end

	local linesOfText = text and 2 or 3
	local numLinesForMetadata = React.useMemo(function()
		local total = 0

		if name and name ~= "" then
			total += 1
		end

		if showDescription then
			total += linesOfText
		end

		if not hideGameStats then
			total += 1
		end

		if text then
			total += 1
		end

		return total
	end, { name, showDescription, hideGameStats, text, linesOfText })

	local isContained = props.isContained or false

	local playButtonHeight = GameTileViewConfig.getElementSizes(
		v,
		props.textSizeOffset,
		1,
		v2,
		true,
		numLinesForMetadata
	).playButtonHeight

	local reportExperienceLaunched = React.useCallback(function(...)
		if isHovered then
			HoverTileCoordinator.default:reset()
		end

		if props.reportExperienceLaunched then
			props.reportExperienceLaunched(...)
		end
	end, { isHovered, props.reportExperienceLaunched })

	local extraFooterContent = React.useMemo(function()
		return React.createElement(AppExperienceActionRow, {
			universeId = universeId,
			referralSource = props.referralSource,
			launchSource = "FeaturedSearchTile",
			reportExperienceLaunched = reportExperienceLaunched,
			openGameDetails = v10,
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
		reportExperienceLaunched,
		v10,
		props.entry,
		props.launchExperienceEventContext,
		playButtonHeight,
		props.index,
		imageAspectRatio
	})

	local footerMetadata = React.useMemo(function()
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
		local extraMetadata

		if text then
			extraMetadata = React.createElement(GridTileTextFooter, {
				text = text,
				LayoutOrder = 1,
				useLargerFont = true,
				isUnifiedGameTile = true
			})
		end

		children.ExtraMetadata = extraMetadata

		children.CreatorName = React.createElement(CreatorNameMetadata, {
			name = name,
			hasVerifiedBadge = hasVerifiedBadge,
			LayoutOrder = 2
		})

		local createElement2 = React.createElement
		local stats = { totalUpVotes = upVotes, totalDownVotes = downVotes, playerCount = 0 }
		local playerCount

		if props.playerCountStyle == GameTileConstants.PlayerCountStyleValues.Footer then
			playerCount = props.entry.playerCount
		end

		stats.playerCount = playerCount
		children.GameStats = createElement2(GameStats, {
			stats = stats,
			isGridTile = v8,
			hideGameStats = hideGameStats,
			gameTileLayoutType = gameTileLayoutType,
			LayoutOrder = 3,
			useLargerFont = true,
			isUnifiedGameTile = true
		})
		local description2

		if showDescription then
			description2 = React.createElement(GridTileTextFooter, {
				text = description,
				LayoutOrder = 4,
				linesOfText = linesOfText,
				useLargerFont = true,
				isUnifiedGameTile = true,
				TextYAlignment = Enum.TextYAlignment.Top,
				ClipsDescendants = true,
				TextWrapped = true
			})
		end

		children.Description = description2
		return createElement(fragment, {}, children)
	end, {
		name,
		upVotes,
		downVotes,
		props.playerCountStyle,
		props.entry.playerCount,
		v8,
		hideGameStats,
		gameTileLayoutType,
		showDescription,
		description,
		text,
		hasVerifiedBadge,
		linesOfText
	})

	local state, setState = React.useState(Vector2.new(0, 0))

	local extraFooterSpace = React.useMemo(function()
		local tileHeight = GameTileViewConfig.getTileHeight(
			v,
			state.X,
			gameTileLayoutType,
			isContained,
			false,
			false,
			props.textSizeOffset,
			nil,
			1,
			numLinesForMetadata,
			v2,
			true
		)

		return state.Y - tileHeight
	end, {
		v,
		state,
		gameTileLayoutType,
		isContained,
		props.textSizeOffset,
		1,
		numLinesForMetadata,
		v2
	})

	local ref2 = React.useRef(nil)
	React.useEffect(function()
		ImpressionsTagUtility.AddTag(ref2, props.impressionsTag, props.index)
		return function()
			ImpressionsTagUtility.RemoveTag(ref2, props.impressionsTag, props.index)
		end
	end, { props.impressionsTag, props.index })

	useTagAsViewportAutoplayCandidate(ref2, props.videoPlaybackContext, not FFlagLuaAppTileVideoCandidateOnly and nil)

	local tileBadgeByPositionConfigFromEntry = getTileBadgeByPositionConfigFromEntry(props.entry)
	local thumbnailOverlay

	if tileBadgeByPositionConfigFromEntry then
		thumbnailOverlay = React.createElement(GameTileThumbnailBadges, {
			tileBadgesByPosition = tileBadgeByPositionConfigFromEntry
		})
	end

	local createElement = React.createElement
	local v12 = {
		BackgroundTransparency = 1,
		LayoutOrder = props.layoutOrder,
		ZIndex = -props.index
	}

	local createElement2 = React.createElement
	local v13 = {
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromScale(0, 0),
		Size = props.size,
		BackgroundTransparency = 1,
		ref = ref2,
		[React.Change.AbsoluteSize] = function(p)
			setState(p.AbsoluteSize)
		end
	}

	local createElement3 = React.createElement
	local v14 = {
		forwardRef = ref,
		SelectionOrder = props.SelectionOrder,
		isDisabled = props.isDisabled,
		onActivated = v10,
		onSelectionGained = props.onSelectionGained,
		onSelectionLost = props.onSelectionLost,
		image = image,
		title = title,
		numLinesForTitle = 1,
		numLinesForMetadata = numLinesForMetadata,
		isHovered = isHovered,
		footerMetadata = footerMetadata,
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
		extraFooterContent = nil
	end

	v14.extraFooterContent = extraFooterContent

	if showDescription then
		extraFooterSpace = nil
	end

	v14.extraFooterSpace = extraFooterSpace

	v14.reducedMotion = UserGameSettings.ReducedMotion
	v14.thumbnailOverlay = thumbnailOverlay
	return createElement("Frame", v12, {
		EmphasisTileContainer = createElement2("Frame", v13, {
			GameTileView = createElement3(GameTileView, v14)
		})
	})
end
