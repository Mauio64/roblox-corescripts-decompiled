local GameTile = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/GameTile")

local formatExperienceThumbnail = GameTile.formatExperienceThumbnail
local useIsHoveredTile = GameTile.useIsHoveredTile
local useNavigateToGameDetails = GameTile.useNavigateToGameDetails
local gameTileThumbnailBadges = GameTile.GameTileThumbnailBadges
local getAvailableGameTileOverflowMenuItems = GameTile.getAvailableGameTileOverflowMenuItems
local SpanTileOverflowMenu = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/SpanTileOverflowMenu/SpanTileOverflowMenu")
local twoByOneTileTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/SponsoredTilesTelemetry").TwoByOneTileTelemetry
require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/types")
local SponsoredFootnoteLabel = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/SponsoredFootnoteLabel")
local hiddenTileContent = GameTile.HiddenTileContent
local hoverTileCoordinator = GameTile.HoverTileCoordinator

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/Foundation")

local buttonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local image = Foundation.Image
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/Responsive")
local AppBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/AppBlox")
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useOverflowMenuOpen = AppBlox.useOverflowMenuOpen
local useTriggerFeedback = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/InteractionFeedback").useTriggerFeedback
local impressionsTagUtility = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/Impressions").ImpressionsTagUtility
local getTextSize = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/Style").GetTextSize
local playButton = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/GamePlayButton").PlayButton
local useOnPlayButtonCallback = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/GamePlayButton").useOnPlayButtonCallback
local usePlayButtonState = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/GamePlayButton").usePlayButtonState
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/Localization").Hooks.useLocalization
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/RobloxAppHooks").useRoactService
local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/RoactServiceTags")
local roactNetworking = RoactServiceTags.RoactNetworking
local appSessionService = RoactServiceTags.AppSessionService
local RobloxAppSessionization = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/RobloxAppSessionization")
local setGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local sessionType = RobloxAppSessionization.SessionType
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/SharedFlags")
local sponsoredGamesRecordClick = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/DiscoveryAnalytics").Requests.sponsoredGamesRecordClick
local DiscoveryTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/DiscoveryTypes")
local gameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local useValidTileBadges = GameTile.useValidTileBadges
local useTagAsViewportAutoplayCandidate = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/VideoUtils").useTagAsViewportAutoplayCandidate
local useTagAsSponsoredAdViewabilityCandidate = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/SponsoredAdViewability").useTagAsSponsoredAdViewabilityCandidate
local omniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local SponsoredTilesTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/SponsoredTilesTelemetry")
local openAdClickoutUrl = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/openAdClickoutUrl")
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/Navigation").useNavigation
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/RobloxAppEnums").AppPage

local FFlagLuaAppSponsoredTileBadgeContentPadding = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/Flags/FFlagLuaAppSponsoredTileBadgeContentPadding")
local FFlagLuaAppAdClickoutEvent = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/Flags/FFlagLuaAppAdClickoutEvent")

local defineFastInt = game:DefineFastInt("LuaAppTwoByOneTileSmallScreenBreakpoint", 600)

local defineFastInt2 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentLandscape", 20)

local defineFastInt3 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentSquare", 36)

local defineFastInt4 = game:DefineFastInt("LuaAppTwoByOneTileGradientStartOpacityPercent", 30)

local defineFastInt5 = game:DefineFastInt("LuaAppTwoByOneTileGradientEndOpacityPercent", 100)
local defineFastInt6 = game:DefineFastInt("LuaAppTwoByOneTileGradientWidthPercent", 50)
local fFlagLuaAppHomePageFirstImageLoadObserver = SharedFlags.FFlagLuaAppHomePageFirstImageLoadObserver
local fFlagLuaAppFeatureTileHapticsFix = SharedFlags.FFlagLuaAppFeatureTileHapticsFix
local fFlagLuaAppTileVideoCandidateOnly = SharedFlags.FFlagLuaAppTileVideoCandidateOnly
local fFlagLuaAppDemoModePlayButtonTelemetry = SharedFlags.FFlagLuaAppDemoModePlayButtonTelemetry
local fFlagLuaAppHomeThumbnailPrefetch = SharedFlags.FFlagLuaAppHomeThumbnailPrefetch
local fFlagLuaAppSduiSponsoredTwoByOneTile = SharedFlags.FFlagLuaAppSduiSponsoredTwoByOneTile
local fFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local fFlagLuaAppSponsoredTileFootnoteText = SharedFlags.FFlagLuaAppSponsoredTileFootnoteText
local fFlagLuaAppEnableFlexibleFeatureTileVariants = SharedFlags.FFlagLuaAppEnableFlexibleFeatureTileVariants
local fFlagLuaAppAdClickoutDeeplink = SharedFlags.FFlagLuaAppAdClickoutDeeplink

local resolveGameTileThumbnailUri = if fFlagLuaAppHomeThumbnailPrefetch then GameTile.resolveGameTileThumbnailUri else nil
local v5 = fFlagLuaAppFeatureTileHapticsFix and "TileLongPress" or "TwoByOneTileLongPress"
local color = Color3.new(1, 1, 1)
local color2 = Color3.new(0, 0, 0)

local v6 = defineFastInt2 / 100
local v7 = defineFastInt3 / 100
local v8 = defineFastInt4 / 100
local v9 = defineFastInt5 / 100
local v10 = defineFastInt6 / 100

local v11 = { JoinGame = "JoinGame", OpenEdp = "OpenEdp" }

local v12 = { StandardLight = "StandardLight", OverMedia = "OverMedia" }

local v13 = {
	Default = {
		ctaStyle = nil,
		onCtaActivation = "JoinGame",
		onTileActivation = "OpenEdp"
	},
	Variant1 = { ctaStyle = nil, onCtaActivation = nil, onTileActivation = "JoinGame" },
	Variant2 = {
		ctaStyle = "StandardLight",
		onCtaActivation = "OpenEdp",
		onTileActivation = "JoinGame"
	},
	Variant3 = {
		ctaStyle = "OverMedia",
		onCtaActivation = "OpenEdp",
		onTileActivation = "JoinGame"
	}
}

return function(props)
	local v14 = useNavigateToGameDetails()
	local v15 = useRoactService(roactNetworking)
	local v16 = useRoactService(appSessionService)

	local v17 = useLocalization({
		sponsoredText = "Feature.GamePage.Label.Sponsored",
		joinButtonText = "Common.VisitGame.Label.Play"
	})
	local v18

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v18 = props.contentType == omniRecommendationsContentType.AdLink
	else
		v18 = nil
	end

	local clickoutUrl

	if
		fFlagLuaAppEnableFlexibleFeatureTileVariants
		and v18
		and props.clickoutUrl ~= ""
		and props.ctaText ~= nil
		and props.ctaText ~= ""
	then
		clickoutUrl = props.clickoutUrl
	else
		clickoutUrl = nil
	end

	local v19 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then useNavigation() else nil

	local v20 = if props.ctaText then props.ctaText else v17.joinButtonText

	local v21 = v13[props.tileVariant] or v13.Default
	local v22

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v22 = not (props.ctaText == nil or props.ctaText == "") and (not v18 or clickoutUrl ~= nil)
	else
		v22 = v21.onCtaActivation == "OpenEdp"
	end

	local v23 = useTokens()
	local udim = UDim.new(0, v23.Radius.Medium)
	local v24, v25, v26, v27, v28, v29, v30, v31, v32

	if Responsive.useResponsive({
		{ Key = "Smaller", maxWidth = defineFastInt }
	}) == "Smaller" then
		v24 = v23.Padding.Medium
		v25 = v23.Padding.Medium
		v26 = v23.Typography.TitleLarge
		v27 = v23.Typography.BodySmall
		v28 = v23.Typography.CaptionSmall
		v29 = v23.Gap.XXSmall
		v30 = buttonSize.Small
		v31 = v23.Size.Size_800
		v32 = v23.Typography.TitleSmall
	else
		v24 = v23.Padding.Large
		v25 = v23.Padding.Large
		v26 = v23.Typography.HeadingMedium
		v27 = v23.Typography.BodyMedium
		v28 = v23.Typography.CaptionMedium
		v29 = v23.Gap.XSmall
		v30 = buttonSize.Medium
		v31 = v23.Size.Size_1000
		v32 = v23.Typography.TitleMedium
	end

	local v33 = v23.Padding.Large * 4

	local v34 = React.useMemo(function()
		local textSize = getTextSize(v20, v32.FontSize, v32.Font, Vector2.new(1e999, 1e999))

		return UDim.new(0, textSize.X + v33)
	end, { v20, v32, v33 })
	local color3

	if fFlagLuaAppEnableFlexibleFeatureTileVariants or v21.ctaStyle == "StandardLight" then
		color3 = v23.Color.Extended.White.White_20.Color3
	else
		color3 = v23.LightMode.ActionOverMedia.Background.Color3
	end

	local transparency

	if fFlagLuaAppEnableFlexibleFeatureTileVariants or v21.ctaStyle == "StandardLight" then
		transparency = v23.Color.Extended.White.White_20.Transparency
	else
		transparency = v23.LightMode.ActionOverMedia.Background.Transparency
	end

	local logoAspectRatio = tonumber(props.logoAspectRatio)
	local v35 = not (logoAspectRatio and logoAspectRatio > 0) and 1 or logoAspectRatio
	local v36 = if v35 == 3 then v6 else v7
	local v37

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v37 = props.universeId == "0" and "" or props.universeId or ""
	else
		v37 = props.universeId
	end

	local placeId = props.placeId

	local v38 = useValidTileBadges(v37, props.topicId, props.badgeOverride)

	local hoverKey = props.hoverKey
	local state, setState = React.useState(false)
	local ref = React.useRef(nil)
	local v39 = useTriggerFeedback()
	local v40 = useOverflowMenuOpen(hoverKey)

	local v41 = useIsHoveredTile(ref, hoverKey, true)

	local ref2 = React.useRef(false)

	local useCallback = React.useCallback
	local function fn()
		if
			props.isSponsored
			and props.adId
			and not (fFlagLuaAppSduiSponsoredTwoByOneTile and props.disableSponsoredClickRecording)
		then
			sponsoredGamesRecordClick(v15, props.adId)
		end
	end

	local isSponsored = props.isSponsored
	local adId = props.adId
	local v43 = if fFlagLuaAppSduiSponsoredTwoByOneTile then props.disableSponsoredClickRecording else nil
	local v44 = useCallback(fn, { v15, isSponsored, adId, v43 })

	local v45 = React.useCallback(function()
		ref2.current = false
	end, {})

	local useCallback2 = React.useCallback
	local function fn2()
		if fFlagLuaAppSduiSponsoredTwoByOneTile and props.onOpenGameDetails then
			props.onOpenGameDetails()
		else
			local v46 = {
				index = props.index,
				placeIdOverride = props.placeIdOverride,
				experienceJoinData = 0
			}

			local v48 = if props.launchDataOverride then props.launchDataOverride else nil
			v46.experienceJoinData = {
				launchData = v48,
				tileType = gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
				nativeAdData = props.adId
			}

			v14(v37, v46)

			if not fFlagLuaAppSduiSponsoredTwoByOneTile then
				twoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
			end

			if props.reportGameDetailOpened then
				props.reportGameDetailOpened(props.index, v37)
			end
		end

		if fFlagLuaAppSduiSponsoredTwoByOneTile then
			twoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
		end
	end

	local index = props.index
	local placeIdOverride = props.placeIdOverride
	local launchDataOverride = props.launchDataOverride
	local reportGameDetailOpened = props.reportGameDetailOpened
	local adId2 = props.adId
	local v47 = if fFlagLuaAppSduiSponsoredTwoByOneTile then props.onOpenGameDetails else nil
	local v48 = useCallback2(fn2, {
		v14,
		v37,
		index,
		placeIdOverride,
		launchDataOverride,
		reportGameDetailOpened,
		adId2,
		v47
	})

	local v49 = React.useCallback(function()
		setState(true)

		if props.onSelectionGained then
			props.onSelectionGained()
		end
	end, { props.onSelectionGained })

	local v50 = React.useCallback(function()
		setState(false)

		if props.onSelectionLost then
			props.onSelectionLost()
		end
	end, { props.onSelectionLost })

	local isSponsored2 = props.isSponsored
	local useMemo = React.useMemo
	local function fn3()
		local v52 = {
			isSponsored = isSponsored2,
			enableSponsoredFeedback = props.enableSponsoredFeedback,
			enableReportAd = props.enableReportAd,
			enableReportExperience = 0,
			enableExplicitFeedback = 0
		}

		local v53 = if fFlagLuaAppEnableReportExperience and not (fFlagLuaAppEnableFlexibleFeatureTileVariants and v18) then props.enableReportExperience else nil
		v52.enableReportExperience = v53

		local v54 = if not (fFlagLuaAppEnableFlexibleFeatureTileVariants and v18) then props.enableExplicitFeedback else nil
		v52.enableExplicitFeedback = v54
		return getAvailableGameTileOverflowMenuItems(v52)
	end

	local enableSponsoredFeedback = props.enableSponsoredFeedback
	local enableReportAd = props.enableReportAd
	local enableReportExperience = if fFlagLuaAppEnableReportExperience then props.enableReportExperience else nil
	local v53 = useMemo(fn3, {
		isSponsored2,
		enableSponsoredFeedback,
		enableReportAd,
		enableReportExperience,
		props.enableExplicitFeedback,
		if fFlagLuaAppEnableFlexibleFeatureTileVariants then v18 else nil
	})

	local useCallback3 = React.useCallback
	local function fn4()
		local current = ref2.current
		ref2.current = true

		if fFlagLuaAppSduiSponsoredTwoByOneTile and current == false and props.onTouchLongPress then
			props.onTouchLongPress()
		elseif current == false and next(v53) ~= nil then
			if v39 and not v40 then
				local v54 = { universeId = v37, sortId = props.topicId }

				v39(v5, "Press", props.appPage or "Unknown", v54)
			end

			getOverflowMenuSignalStore().openMenu(hoverKey)
		end
	end

	local appPage2 = props.appPage
	local topicId = props.topicId

	local v55 = if fFlagLuaAppSduiSponsoredTwoByOneTile then props.onTouchLongPress else nil
	local v56 = useCallback3(fn4, {
		hoverKey,
		appPage2,
		topicId,
		v39,
		v53,
		v40,
		v37,
		v55
	})

	local v57 = React.useCallback(function(p2)
		if v16 then
			setGamePlaySession(v16, sessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
		end

		if v41 then
			hoverTileCoordinator.default:reset()
		end

		if props.reportExperienceLaunched then
			local v58 = {
				placeId = placeId,
				universeId = v37,
				adId = props.adId,
				tileType = gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
				placeIdOverride = props.placeIdOverride,
				launchDataOverride = props.launchDataOverride
			}

			local reportExperienceLaunched = props.reportExperienceLaunched

			local appPage3 = props.appPage
			local twoByOneTile = gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
			local twoByOneTile2 = gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
			local index2 = props.index

			if not fFlagLuaAppDemoModePlayButtonTelemetry then
				p2 = nil
			end

			reportExperienceLaunched(v58, appPage3, twoByOneTile, twoByOneTile2, index2, p2)
		end
	end, {
		v16,
		props.reportExperienceLaunched,
		placeId,
		v37,
		props.appPage,
		props.index,
		props.adId,
		props.placeIdOverride,
		props.launchDataOverride,
		v41
	})

	local v58 = usePlayButtonState(v15, v37)

	local appPage3 = props.appPage

	local v63 = {
		launchData = props.launchDataOverride,
		tileType = gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
		nativeAdData = props.adId
	}

	local v64 = if props.placeIdOverride then props.placeIdOverride else props.placeId
	local v65 = useOnPlayButtonCallback(v37, appPage3, "TwoByOneTile", nil, "TwoByOneTile", v63, v64)

	local v66 = React.useCallback(function()
		twoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
		twoByOneTileTelemetry.logTwoByOneTileCtaActivated()
		v44()
	end, { v44 })

	local v67 = React.useCallback(function()
		twoByOneTileTelemetry.logTwoByOneTileCtaActivated()
		v44()
		v48()
	end, { v44, v48 })
	local useCallback4 = React.useCallback
	local function fn5()
		twoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()

		local v69 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then v58.secondaryPlayButtonState or v58.playButtonState else v58.playButtonState
		v65(v69, v57)
	end

	local playButtonState = v58.playButtonState
	local v69 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then v58.secondaryPlayButtonState else nil
	local v70 = useCallback4(fn5, { v65, playButtonState, v69, v57 })
	local v71

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v71 = React.useCallback(function(p2)
			if props.isSponsored and props.adId then
				sponsoredGamesRecordClick(v15, props.adId)
			end

			if FFlagLuaAppAdClickoutEvent and props.adId ~= nil and props.adId ~= "" then
				SponsoredTilesTelemetry.Events.adClickout(
					props.adId,
					gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
					p2
				)
			end

			if fFlagLuaAppAdClickoutDeeplink then
				openAdClickoutUrl(v19, p2)
			else
				v19.navigate(appPage.GenericWebPage, {
					detail = p2,
					extraProps = { showDomainAsTitle = true }
				})
			end
		end, { v19, v15, props.isSponsored, props.adId })
	else
		v71 = nil
	end

	local v72

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v72 = React.useCallback(function()
			twoByOneTileTelemetry.logTwoByOneTileCtaActivated()
			v71(clickoutUrl)
		end, { clickoutUrl, v71 })
	end

	local useCallback5 = React.useCallback
	local function fn6()
		if ref2.current then
			ref2.current = false
			return
		end

		if fFlagLuaAppEnableFlexibleFeatureTileVariants and v18 and clickoutUrl == nil then
			return
		end

		if v41 then
			hoverTileCoordinator.default:reset()
		end

		if fFlagLuaAppEnableFlexibleFeatureTileVariants and v18 then
			twoByOneTileTelemetry.logTwoByOneTileActivated()
			v71(clickoutUrl)
		else
			twoByOneTileTelemetry.logTwoByOneTileActivated()
			v44()

			if fFlagLuaAppEnableFlexibleFeatureTileVariants then
				v70()
			elseif v21.onTileActivation == "OpenEdp" then
				v48()
			elseif v21.onTileActivation == "JoinGame" then
				v70()
			end
		end
	end

	local onTileActivation = if not fFlagLuaAppEnableFlexibleFeatureTileVariants then v21.onTileActivation else nil
	local v74 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then v18 else nil
	local v75 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then clickoutUrl else nil
	local v77 = useCallback5(fn6, {
		v41,
		onTileActivation,
		v48,
		v70,
		v44,
		v74,
		v75,
		if fFlagLuaAppEnableFlexibleFeatureTileVariants then v71 else nil
	})
	local v78

	if fFlagLuaAppHomeThumbnailPrefetch then
		v78 = resolveGameTileThumbnailUri({
			placeId = placeId,
			useGridTile = true,
			isEmphasized = true,
			perEntryWideAssetId = props.wideAssetId,
			topicId = props.topicId
		})
	else
		v78 = formatExperienceThumbnail(
			props.wideAssetId,
			fFlagLuaAppEnableFlexibleFeatureTileVariants and (placeId or "") or placeId,
			true
		)
	end

	local ageRatingLabel = props.ageRatingLabel

	local ref3 = React.useRef(nil)
	React.useEffect(function()
		impressionsTagUtility.AddTag(ref3, props.impressionsTag, props.index)
		return function()
			impressionsTagUtility.RemoveTag(ref3, props.impressionsTag, props.index)
		end
	end, { props.impressionsTag, props.index })

	useTagAsViewportAutoplayCandidate(
		ref3,
		props.videoPlaybackContext,
		if fFlagLuaAppTileVideoCandidateOnly then false else nil
	)

	useTagAsSponsoredAdViewabilityCandidate(
		ref3,
		props.isSponsored and props.adId ~= nil and not props.isHidden and {
			encryptedAdTrackingData = props.adId,
			tileType = gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
			mediaType = "image"
		} or nil
	)

	if props.isHidden then
		local createElement = React.createElement
		local v84 = if fFlagLuaAppSduiSponsoredTwoByOneTile then props.rootSize else nil
		local v83 = {
			Size = v84,
			LayoutOrder = props.layoutOrder,
			ZIndex = props.zIndex,
			BackgroundTransparency = 1,
			ref = ref3
		}

		local createElement2 = React.createElement
		local v87 = {
			Size = props.size or UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ref = ref,
			Selectable = false,
			SelectionOrder = props.SelectionOrder
		}

		local v89 = if fFlagLuaAppSduiSponsoredTwoByOneTile and props.renderHiddenState then props.renderHiddenState(ref) else React.createElement(hiddenTileContent, {
			appPage = props.appPage,
			collectionId = props.topicId,
			setGameHidden = props.setGameHidden,
			universeId = v37,
			parentRef = ref,
			isSponsored = isSponsored2
		})
		return createElement("Frame", v83, {
			TwoByOneTileContainer = createElement2("TextButton", v87, {
				HiddenTileContent = v89
			})
		})
	else
		local footnoteText = props.footnoteText
		local v82

		if ageRatingLabel == nil or ageRatingLabel == "" then
			v82 = false
		else
			v82 = not (fFlagLuaAppEnableFlexibleFeatureTileVariants and v18)
		end

		local v83 = not (footnoteText == nil) and footnoteText ~= ""
		local captionSmall = v23.Typography.CaptionSmall
		local color3_2 = v23.DarkMode.Content.Muted.Color3
		local fontFace = normalizeFontFace(captionSmall.Font)

		local createElement = React.createElement
		local v86 = if fFlagLuaAppSduiSponsoredTwoByOneTile then props.rootSize else nil
		local v85 = {
			Size = v86,
			LayoutOrder = props.layoutOrder,
			ZIndex = props.zIndex,
			BackgroundTransparency = 1,
			ref = ref3
		}

		local createElement2 = React.createElement
		local v89 = {
			Size = props.size or UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ref = ref,
			SelectionOrder = props.SelectionOrder,
			[React.Event.TouchLongPress] = v56,
			[React.Event.Activated] = v77,
			[React.Event.SelectionGained] = v49,
			[React.Event.SelectionLost] = v50,
			[React.Change.GuiState] = v45
		}
		local children = {
			BackgroundImage = React.createElement("ImageLabel", {
				[React.Tag] = fFlagLuaAppHomePageFirstImageLoadObserver and "observed-image" or nil,
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Image = v78,
				ScaleType = Enum.ScaleType.Crop,
				ZIndex = 0
			}, {
				UICorner = React.createElement("UICorner", { CornerRadius = udim })
			}),
			GradientOverlayLeft = React.createElement("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(v10, 0, 1, 0),
				BackgroundColor3 = color,
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				ZIndex = 1
			}, {
				UICorner = React.createElement("UICorner", { CornerRadius = udim }),
				UIGradientLeft = React.createElement("UIGradient", {
					Rotation = 0,
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, v8),
						NumberSequenceKeypoint.new(1, v9)
					}),
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, color2),
						ColorSequenceKeypoint.new(1, color2)
					})
				})
			}),
			GradientOverlayBottom = React.createElement("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(1, 0, v10, 0),
				BackgroundColor3 = color,
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				ZIndex = 1
			}, {
				UICorner = React.createElement("UICorner", { CornerRadius = udim }),
				UIGradientBottom = React.createElement("UIGradient", {
					Rotation = 90,
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, v9),
						NumberSequenceKeypoint.new(1, v8)
					}),
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, color2),
						ColorSequenceKeypoint.new(1, color2)
					})
				})
			}),
			TileBadge = 0,
			ContentOverlay = 0,
			OverflowMenu = 0
		}

		if v38 then
			v38 = React.createElement(
				"Frame",
				{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 2 },
				{
					Badge = React.createElement(gameTileThumbnailBadges, {
						tileBadgesByPosition = v38,
						padding = if FFlagLuaAppSponsoredTileBadgeContentPadding then v24 else nil
					})
				}
			)
		end

		children.TileBadge = v38

		local createElement4 = React.createElement
		local v92 = {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 3
		}

		local v93 = {
			UIPadding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, v24),
				PaddingRight = UDim.new(0, v24),
				PaddingTop = UDim.new(0, v25),
				PaddingBottom = UDim.new(0, v25)
			}),
			Logo = props.logoImageAssetId and React.createElement(image, {
				Position = UDim2.new(1, 0, 0, 0),
				AnchorPoint = Vector2.new(1, 0),
				Image = "rbxassetid://" .. tostring(props.logoImageAssetId),
				Size = UDim2.new(1, 0, v36, 0),
				aspectRatio = v35
			}),
			HeaderFrame = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Position = UDim2.new(0, 0, 0.47, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				BackgroundTransparency = 1
			}, {
				UIListLayout = React.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, v29)
				}),
				Headline = React.createElement("TextLabel", {
					LayoutOrder = 1,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Text = props.headline or "",
					FontFace = normalizeFontFace(v26.Font),
					TextSize = v26.FontSize,
					TextColor3 = color,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextWrapped = true
				}),
				Subtitle = React.createElement("TextLabel", {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Text = props.subtitle or "",
					FontFace = normalizeFontFace(v27.Font),
					TextSize = v27.FontSize,
					TextColor3 = color,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextWrapped = true
				})
			}),
			JoinButtonContainer = 0,
			ViewGameDetailsButton = 0,
			BottomRightLabelStack = 0,
			BottomRightLabel = 0
		}

		local v94 = not fFlagLuaAppEnableFlexibleFeatureTileVariants

		if v94 then
			if v21.onCtaActivation == "JoinGame" then
				local createElement5 = React.createElement
				local v96 = {
					AutomaticSize = Enum.AutomaticSize.XY,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 0, 1, 0),
					AnchorPoint = Vector2.new(0, 1)
				}

				local createElement6 = React.createElement
				local v99 = {
					universeId = v37,
					placeId = 0,
					referralSource = 0,
					eventContext = "TwoByOneTile",
					launchSource = "TwoByOneTile",
					playableText = 0,
					hidePlayableIcon = true,
					buttonSize = 0,
					width = 0,
					preferSecondaryPlayButton = true,
					onActivated = 0,
					reportExperienceLaunched = 0,
					experienceJoinData = 0
				}

				local v100 = if props.placeIdOverride then props.placeIdOverride else placeId
				v99.placeId = v100
				v99.referralSource = props.appPage

				v99.playableText = v20

				v99.buttonSize = v30
				v99.width = v34

				v99.onActivated = v66
				v99.reportExperienceLaunched = v57
				v99.experienceJoinData = props.launchDataOverride
					and { launchData = props.launchDataOverride }
					or nil
				v94 = createElement5("Frame", v96, {
					JoinButton = createElement6(playButton, v99)
				})
			else
				v94 = false
			end
		end

		v93.JoinButtonContainer = v94

		if v22 then
			local createElement5 = React.createElement
			local v96 = {
				["Size"] = UDim2.new(v34.Scale, v34.Offset, 0, v31),
				Position = UDim2.new(0, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1),
				BackgroundColor3 = color3,
				BackgroundTransparency = transparency,
				Text = v20,
				TextColor3 = v23.LightMode.ActionOverMedia.Foreground.Color3,
				FontFace = normalizeFontFace(v32.Font),
				TextSize = v32.FontSize
			}
			local activated = React.Event.Activated

			if fFlagLuaAppEnableFlexibleFeatureTileVariants and v18 then
				v67 = v72
			end

			v96[activated] = v67
			v22 = createElement5("TextButton", v96, {
				UICorner = React.createElement("UICorner", {
					CornerRadius = UDim.new(0, v23.Radius.Medium)
				})
			})
		end

		v93.ViewGameDetailsButton = v22
		local v95

		if fFlagLuaAppSponsoredTileFootnoteText and (v82 or v83) then
			local createElement5 = React.createElement
			local v97 = {
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1 - v34.Scale, -v34.Offset - v23.Gap.XSmall, 0, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(1, 1),
				Position = UDim2.new(1, 0, 1, 0)
			}
			local v98 = {
				UIListLayout = React.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				MaturityLabel = 0,
				FootnoteLabel = 0
			}

			local v99 = if v82 then React.createElement("TextLabel", {
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 0, v23.Size.Size_400),
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				Text = ageRatingLabel,
				TextSize = captionSmall.FontSize,
				FontFace = Font.new(fontFace.Family, Enum.FontWeight.Regular, fontFace.Style),
				TextColor3 = color3_2,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.SplitWord
			}) else nil
			v98.MaturityLabel = v99

			local v100 = if v83 then React.createElement(SponsoredFootnoteLabel, {
				text = footnoteText,
				layoutOrder = 2,
				textXAlignment = Enum.TextXAlignment.Right,
				maxWidth = v23.Size.Size_2500 * 3
			}) else nil
			v98.FootnoteLabel = v100
			v95 = createElement5("Frame", v97, v98)
		end

		v93.BottomRightLabelStack = v95

		local v96 = if not (fFlagLuaAppSponsoredTileFootnoteText or fFlagLuaAppEnableFlexibleFeatureTileVariants and v18) then React.createElement("TextLabel", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 0, v28.FontSize * v28.LineHeight),
			BackgroundTransparency = 1,
			Text = ageRatingLabel,
			TextSize = v28.FontSize,
			FontFace = normalizeFontFace(v28.Font),
			TextColor3 = v23.Color.Extended.Gray.Gray_400.Color3,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.SplitWord,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, 0, 1, 0)
		}) else nil
		v93.BottomRightLabel = v96
		children.ContentOverlay = createElement4("Frame", v92, v93)
		local v97

		if fFlagLuaAppSduiSponsoredTwoByOneTile and props.renderOverflowMenu then
			v97 = props.renderOverflowMenu({
				isHovered = v41,
				isSelected = state,
				menuKey = hoverKey,
				parentRef = ref
			})
		else
			local createElement5 = React.createElement
			local v99 = {
				hoverKey = hoverKey,
				parentRef = ref,
				zIndex = 4,
				universeId = v37,
				placeId = placeId,
				adId = props.adId,
				payerName = props.payerName,
				sponsoredUserCohort = props.sponsoredUserCohort,
				appPage = props.appPage,
				topicId = props.topicId,
				isSponsored = props.isSponsored,
				contentType = 0,
				setGameHidden = 0,
				isHovered = 0,
				isSelected = 0,
				availableMenuItems = 0
			}
			local v100 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then props.contentType else nil
			v99.contentType = v100
			v99.setGameHidden = props.setGameHidden or function() end
			v99.isHovered = v41
			v99.isSelected = state
			v99.availableMenuItems = v53
			v97 = createElement5(SpanTileOverflowMenu, v99)
		end

		children.OverflowMenu = v97
		return createElement("Frame", v85, {
			TwoByOneTileContainer = createElement2("TextButton", v89, children)
		})
	end
end
