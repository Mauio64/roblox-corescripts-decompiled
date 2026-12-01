local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local parent = SponsoredTiles.Parent
local GameTile = require(parent.GameTile)

local formatExperienceThumbnail = GameTile.formatExperienceThumbnail
local useIsHoveredTile = GameTile.useIsHoveredTile
local useNavigateToGameDetails = GameTile.useNavigateToGameDetails
local GameTileThumbnailBadges = GameTile.GameTileThumbnailBadges
local getAvailableGameTileOverflowMenuItems = GameTile.getAvailableGameTileOverflowMenuItems
local SpanTileOverflowMenu = require(SponsoredTiles.SpanTileOverflowMenu.SpanTileOverflowMenu)
local SponsoredTilesTelemetry = require(parent.SponsoredTilesTelemetry)
local TwoByOneTileTelemetry = SponsoredTilesTelemetry.TwoByOneTileTelemetry
require(SponsoredTiles.types)
local SponsoredFootnoteLabel = require(SponsoredTiles.SponsoredFootnoteLabel)
local HiddenTileContent = GameTile.HiddenTileContent
local HoverTileCoordinator = GameTile.HoverTileCoordinator

local React = require(parent.React)
local Foundation = require(parent.Foundation)

local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local Image = Foundation.Image
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Responsive = require(parent.Responsive)
local AppBlox = require(parent.AppBlox)
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useOverflowMenuOpen = AppBlox.useOverflowMenuOpen
local InteractionFeedback = require(parent.InteractionFeedback)
local useTriggerFeedback = InteractionFeedback.useTriggerFeedback
local Impressions = require(parent.Impressions)
local ImpressionsTagUtility = Impressions.ImpressionsTagUtility
local Style = require(parent.Style)
local GetTextSize = Style.GetTextSize
local GamePlayButton = require(parent.GamePlayButton)

local PlayButton = GamePlayButton.PlayButton
local GamePlayButton2 = require(parent.GamePlayButton)
local useOnPlayButtonCallback = GamePlayButton2.useOnPlayButtonCallback
local GamePlayButton3 = require(parent.GamePlayButton)
local usePlayButtonState = GamePlayButton3.usePlayButtonState
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local AppSessionService = RoactServiceTags.AppSessionService
local RobloxAppSessionization = require(parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local SharedFlags = require(parent.SharedFlags)
local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local sponsoredGamesRecordClick = DiscoveryAnalytics.Requests.sponsoredGamesRecordClick
local DiscoveryTypes = require(parent.DiscoveryTypes)
local GameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local useValidTileBadges = GameTile.useValidTileBadges
local VideoUtils = require(parent.VideoUtils)
local useTagAsViewportAutoplayCandidate = VideoUtils.useTagAsViewportAutoplayCandidate
local SponsoredAdViewability = require(parent.SponsoredAdViewability)
local useTagAsSponsoredAdViewabilityCandidate = SponsoredAdViewability.useTagAsSponsoredAdViewabilityCandidate
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local SponsoredTilesTelemetry2 = require(parent.SponsoredTilesTelemetry)
local openAdClickoutUrl = require(SponsoredTiles.openAdClickoutUrl)
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage

local FFlagLuaAppSponsoredTileBadgeContentPadding = require(SponsoredTiles.Flags.FFlagLuaAppSponsoredTileBadgeContentPadding)
local FFlagLuaAppAdClickoutEvent = require(SponsoredTiles.Flags.FFlagLuaAppAdClickoutEvent)

local defineFastInt = game:DefineFastInt("LuaAppTwoByOneTileSmallScreenBreakpoint", 600)

local defineFastInt2 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentLandscape", 20)

local defineFastInt3 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentSquare", 36)

local defineFastInt4 = game:DefineFastInt("LuaAppTwoByOneTileGradientStartOpacityPercent", 30)

local defineFastInt5 = game:DefineFastInt("LuaAppTwoByOneTileGradientEndOpacityPercent", 100)
local defineFastInt6 = game:DefineFastInt("LuaAppTwoByOneTileGradientWidthPercent", 50)
local FFlagLuaAppHomePageFirstImageLoadObserver = SharedFlags.FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagLuaAppFeatureTileHapticsFix = SharedFlags.FFlagLuaAppFeatureTileHapticsFix
local FFlagLuaAppTileVideoCandidateOnly = SharedFlags.FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppDemoModePlayButtonTelemetry = SharedFlags.FFlagLuaAppDemoModePlayButtonTelemetry
local FFlagLuaAppHomeThumbnailPrefetch = SharedFlags.FFlagLuaAppHomeThumbnailPrefetch
local FFlagLuaAppSduiSponsoredTwoByOneTile = SharedFlags.FFlagLuaAppSduiSponsoredTwoByOneTile
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local FFlagLuaAppSponsoredTileFootnoteText = SharedFlags.FFlagLuaAppSponsoredTileFootnoteText
local FFlagLuaAppEnableFlexibleFeatureTileVariants = SharedFlags.FFlagLuaAppEnableFlexibleFeatureTileVariants
local FFlagLuaAppAdClickoutDeeplink = SharedFlags.FFlagLuaAppAdClickoutDeeplink
local resolveGameTileThumbnailUri

if FFlagLuaAppHomeThumbnailPrefetch then
	resolveGameTileThumbnailUri = GameTile.resolveGameTileThumbnailUri
else
	resolveGameTileThumbnailUri = nil
end

local v = FFlagLuaAppFeatureTileHapticsFix and "TileLongPress" or "TwoByOneTileLongPress"
local color = Color3.new(1, 1, 1)
local color2 = Color3.new(0, 0, 0)

local v2 = defineFastInt2 / 100
local v3 = defineFastInt3 / 100
local v4 = defineFastInt4 / 100
local v5 = defineFastInt5 / 100
local v6 = defineFastInt6 / 100

local _ = { JoinGame = "JoinGame", OpenEdp = "OpenEdp" }

local _ = { StandardLight = "StandardLight", OverMedia = "OverMedia" }

local v7 = {
	Default = { ctaStyle = nil, onCtaActivation = "JoinGame", onTileActivation = "OpenEdp" },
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
	local v8 = useNavigateToGameDetails()
	local v9 = useRoactService(RoactNetworking)
	local v10 = useRoactService(AppSessionService)

	local v11 = useLocalization({
		sponsoredText = "Feature.GamePage.Label.Sponsored",
		joinButtonText = "Common.VisitGame.Label.Play"
	})
	local v12

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v12 = props.contentType == OmniRecommendationsContentType.AdLink
	else
		v12 = nil
	end

	local clickoutUrl

	if
		FFlagLuaAppEnableFlexibleFeatureTileVariants
		and v12
		and props.clickoutUrl ~= ""
		and props.ctaText ~= nil
		and props.ctaText ~= ""
	then
		clickoutUrl = props.clickoutUrl
	else
		clickoutUrl = nil
	end

	local v13

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v13 = useNavigation()
	else
		v13 = nil
	end

	local v14

	if props.ctaText then
		v14 = props.ctaText
	else
		v14 = v11.joinButtonText
	end

	local v15 = v7[props.tileVariant] or v7.Default
	local viewGameDetailsButton

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		if props.ctaText == nil or props.ctaText == "" then
			viewGameDetailsButton = false
		else
			viewGameDetailsButton = not v12 or clickoutUrl ~= nil
		end
	else
		viewGameDetailsButton = v15.onCtaActivation == "OpenEdp"
	end

	local v16 = useTokens()
	local udim = UDim.new(0, v16.Radius.Medium)
	local v17, v18, v19, v20, v21, v22, buttonSize, v23, v24

	if Responsive.useResponsive({
		{ Key = "Smaller", maxWidth = defineFastInt }
	}) == "Smaller" then
		v17 = v16.Padding.Medium
		v18 = v16.Padding.Medium
		v19 = v16.Typography.TitleLarge
		v20 = v16.Typography.BodySmall
		v21 = v16.Typography.CaptionSmall
		v22 = v16.Gap.XXSmall
		buttonSize = ButtonSize.Small
		v23 = v16.Size.Size_800
		v24 = v16.Typography.TitleSmall
	else
		v17 = v16.Padding.Large
		v18 = v16.Padding.Large
		v19 = v16.Typography.HeadingMedium
		v20 = v16.Typography.BodyMedium
		v21 = v16.Typography.CaptionMedium
		v22 = v16.Gap.XSmall
		buttonSize = ButtonSize.Medium
		v23 = v16.Size.Size_1000
		v24 = v16.Typography.TitleMedium
	end

	local v25 = v16.Padding.Large * 4

	local width = React.useMemo(function()
		local textSize = GetTextSize(v14, v24.FontSize, v24.Font, Vector2.new(1e999, 1e999))

		return UDim.new(0, textSize.X + v25)
	end, { v14, v24, v25 })
	local color3

	if FFlagLuaAppEnableFlexibleFeatureTileVariants or v15.ctaStyle == "StandardLight" then
		color3 = v16.Color.Extended.White.White_20.Color3
	else
		color3 = v16.LightMode.ActionOverMedia.Background.Color3
	end

	local transparency

	if FFlagLuaAppEnableFlexibleFeatureTileVariants or v15.ctaStyle == "StandardLight" then
		transparency = v16.Color.Extended.White.White_20.Transparency
	else
		transparency = v16.LightMode.ActionOverMedia.Background.Transparency
	end

	local logoAspectRatio = tonumber(props.logoAspectRatio)
	local aspectRatio = not (logoAspectRatio and logoAspectRatio > 0) and 1 or logoAspectRatio
	local v26 = if aspectRatio == 3 then v2 else v3
	local universeId

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		universeId = props.universeId == "0" and "" or props.universeId or ""
	else
		universeId = props.universeId
	end

	local placeId = props.placeId

	local v27 = useValidTileBadges(universeId, props.topicId, props.badgeOverride)

	local hoverKey = props.hoverKey
	local state, setState = React.useState(false)
	local ref = React.useRef(nil)
	local v28 = useTriggerFeedback()
	local v29 = useOverflowMenuOpen(hoverKey)

	local isHovered = useIsHoveredTile(ref, hoverKey, true)

	local ref2 = React.useRef(false)

	local useCallback = React.useCallback
	local function fn()
		if
			props.isSponsored
			and props.adId
			and not (FFlagLuaAppSduiSponsoredTwoByOneTile and props.disableSponsoredClickRecording)
		then
			sponsoredGamesRecordClick(v9, props.adId)
		end
	end

	local isSponsored = props.isSponsored
	local adId = props.adId
	local v30

	if FFlagLuaAppSduiSponsoredTwoByOneTile then
		v30 = props.disableSponsoredClickRecording
	end

	local v31 = useCallback(fn, { v9, isSponsored, adId, v30 })

	local v32 = React.useCallback(function()
		ref2.current = false
	end, {})

	local useCallback2 = React.useCallback
	local function fn2()
		if FFlagLuaAppSduiSponsoredTwoByOneTile and props.onOpenGameDetails then
			props.onOpenGameDetails()
		else
			local v40 = {
				index = props.index,
				placeIdOverride = props.placeIdOverride,
				experienceJoinData = 0
			}
			local launchData

			if props.launchDataOverride then
				launchData = props.launchDataOverride
			end

			v40.experienceJoinData = {
				launchData = launchData,
				tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
				nativeAdData = props.adId
			}

			v8(universeId, v40)

			if not FFlagLuaAppSduiSponsoredTwoByOneTile then
				TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
			end

			if props.reportGameDetailOpened then
				props.reportGameDetailOpened(props.index, universeId)
			end
		end

		if FFlagLuaAppSduiSponsoredTwoByOneTile then
			TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
		end
	end

	local index = props.index
	local placeIdOverride = props.placeIdOverride
	local launchDataOverride = props.launchDataOverride
	local reportGameDetailOpened = props.reportGameDetailOpened
	local adId2 = props.adId
	local v41

	if FFlagLuaAppSduiSponsoredTwoByOneTile then
		v41 = props.onOpenGameDetails
	end

	local v42 = useCallback2(fn2, {
		v8,
		universeId,
		index,
		placeIdOverride,
		launchDataOverride,
		reportGameDetailOpened,
		adId2,
		v41
	})

	local v43 = React.useCallback(function()
		setState(true)

		if props.onSelectionGained then
			props.onSelectionGained()
		end
	end, { props.onSelectionGained })

	local v44 = React.useCallback(function()
		setState(false)

		if props.onSelectionLost then
			props.onSelectionLost()
		end
	end, { props.onSelectionLost })

	local isSponsored2 = props.isSponsored
	local useMemo = React.useMemo
	local function fn3()
		local v45 = {
			isSponsored = isSponsored2,
			enableSponsoredFeedback = props.enableSponsoredFeedback,
			enableReportAd = props.enableReportAd,
			enableReportExperience = 0,
			enableExplicitFeedback = 0
		}
		local enableReportExperience

		if FFlagLuaAppEnableReportExperience and not (FFlagLuaAppEnableFlexibleFeatureTileVariants and v12) then
			enableReportExperience = props.enableReportExperience
		end

		v45.enableReportExperience = enableReportExperience
		local enableExplicitFeedback

		if not (FFlagLuaAppEnableFlexibleFeatureTileVariants and v12) then
			enableExplicitFeedback = props.enableExplicitFeedback
		end

		v45.enableExplicitFeedback = enableExplicitFeedback
		return getAvailableGameTileOverflowMenuItems(v45)
	end

	local enableSponsoredFeedback = props.enableSponsoredFeedback
	local enableReportAd = props.enableReportAd
	local enableReportExperience

	if FFlagLuaAppEnableReportExperience then
		enableReportExperience = props.enableReportExperience
	end

	local enableExplicitFeedback = props.enableExplicitFeedback
	local v46

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v46 = v12
	end

	local availableMenuItems = useMemo(fn3, {
		isSponsored2,
		enableSponsoredFeedback,
		enableReportAd,
		enableReportExperience,
		enableExplicitFeedback,
		v46
	})

	local useCallback3 = React.useCallback
	local function fn4()
		local current = ref2.current
		ref2.current = true

		if FFlagLuaAppSduiSponsoredTwoByOneTile and current == false and props.onTouchLongPress then
			props.onTouchLongPress()
		elseif current == false and next(availableMenuItems) ~= nil then
			if v28 and not v29 then
				local v48 = { universeId = universeId, sortId = props.topicId }

				v28(v, "Press", props.appPage or "Unknown", v48)
			end

			getOverflowMenuSignalStore().openMenu(hoverKey)
		end
	end

	local appPage = props.appPage
	local topicId = props.topicId
	local v49

	if FFlagLuaAppSduiSponsoredTwoByOneTile then
		v49 = props.onTouchLongPress
	end

	local v50 = useCallback3(fn4, {
		hoverKey,
		appPage,
		topicId,
		v28,
		availableMenuItems,
		v29,
		universeId,
		v49
	})

	local reportExperienceLaunched = React.useCallback(function(p: string?)
		if v10 then
			SetGamePlaySession(v10, SessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
		end

		if isHovered then
			HoverTileCoordinator.default:reset()
		end

		if props.reportExperienceLaunched then
			local v52 = {
				placeId = placeId,
				universeId = universeId,
				adId = props.adId,
				tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
				placeIdOverride = props.placeIdOverride,
				launchDataOverride = props.launchDataOverride
			}

			local reportExperienceLaunched = props.reportExperienceLaunched

			local appPage2 = props.appPage
			local twoByOneTile = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
			local twoByOneTile2 = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
			local index2 = props.index

			if not FFlagLuaAppDemoModePlayButtonTelemetry then
				p = nil
			end

			reportExperienceLaunched(v52, appPage2, twoByOneTile, twoByOneTile2, index2, p)
		end
	end, {
		v10,
		props.reportExperienceLaunched,
		placeId,
		universeId,
		props.appPage,
		props.index,
		props.adId,
		props.placeIdOverride,
		props.launchDataOverride,
		isHovered
	})

	local v52 = usePlayButtonState(v9, universeId)

	local appPage2 = props.appPage

	local v56 = {
		launchData = props.launchDataOverride,
		tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
		nativeAdData = props.adId
	}
	local v57

	if props.placeIdOverride then
		v57 = props.placeIdOverride
	else
		v57 = props.placeId
	end

	local v58 = useOnPlayButtonCallback(universeId, appPage2, "TwoByOneTile", nil, "TwoByOneTile", v56, v57)

	local onActivated = React.useCallback(function()
		TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
		TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
		v31()
	end, { v31 })

	local v60 = React.useCallback(function()
		TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
		v31()
		v42()
	end, { v31, v42 })
	local useCallback4 = React.useCallback
	local function fn5()
		TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
		local v61

		if FFlagLuaAppEnableFlexibleFeatureTileVariants then
			v61 = v52.secondaryPlayButtonState or v52.playButtonState
		else
			v61 = v52.playButtonState
		end

		v58(v61, reportExperienceLaunched)
	end

	local playButtonState = v52.playButtonState
	local v62

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v62 = v52.secondaryPlayButtonState
	end

	local v63 = useCallback4(fn5, { v58, playButtonState, v62, reportExperienceLaunched })
	local v64

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v64 = React.useCallback(function(detail: string)
			if props.isSponsored and props.adId then
				sponsoredGamesRecordClick(v9, props.adId)
			end

			if FFlagLuaAppAdClickoutEvent and props.adId ~= nil and props.adId ~= "" then
				SponsoredTilesTelemetry2.Events.adClickout(
					props.adId,
					GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
					detail
				)
			end

			if FFlagLuaAppAdClickoutDeeplink then
				openAdClickoutUrl(v13, detail)
			else
				v13.navigate(AppPage.GenericWebPage, {
					detail = detail,
					extraProps = { showDomainAsTitle = true }
				})
			end
		end, { v13, v9, props.isSponsored, props.adId })
	else
		v64 = nil
	end

	local v65

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v65 = React.useCallback(function()
			TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
			v64(clickoutUrl)
		end, { clickoutUrl, v64 })
	end

	local useCallback5 = React.useCallback
	local function fn6()
		if ref2.current then
			ref2.current = false
			return
		end

		if FFlagLuaAppEnableFlexibleFeatureTileVariants and v12 and clickoutUrl == nil then
			return
		end

		if isHovered then
			HoverTileCoordinator.default:reset()
		end

		if FFlagLuaAppEnableFlexibleFeatureTileVariants and v12 then
			TwoByOneTileTelemetry.logTwoByOneTileActivated()
			v64(clickoutUrl)
		else
			TwoByOneTileTelemetry.logTwoByOneTileActivated()
			v31()

			if FFlagLuaAppEnableFlexibleFeatureTileVariants then
				v63()
			elseif v15.onTileActivation == "OpenEdp" then
				v42()
			elseif v15.onTileActivation == "JoinGame" then
				v63()
			end
		end
	end

	local onTileActivation

	if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
		onTileActivation = v15.onTileActivation
	end

	local v67

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v67 = v12
	end

	local v68

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v68 = clickoutUrl
	end

	local v69

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		v69 = v64
	end

	local v70 = useCallback5(fn6, { isHovered, onTileActivation, v42, v63, v31, v67, v68, v69 })
	local image

	if FFlagLuaAppHomeThumbnailPrefetch then
		image = resolveGameTileThumbnailUri({
			placeId = placeId,
			useGridTile = true,
			isEmphasized = true,
			perEntryWideAssetId = props.wideAssetId,
			topicId = props.topicId
		})
	else
		image = formatExperienceThumbnail(
			props.wideAssetId,
			FFlagLuaAppEnableFlexibleFeatureTileVariants and (placeId or "") or placeId,
			true
		)
	end

	local ageRatingLabel = props.ageRatingLabel

	local ref3 = React.useRef(nil)
	React.useEffect(function()
		ImpressionsTagUtility.AddTag(ref3, props.impressionsTag, props.index)
		return function()
			ImpressionsTagUtility.RemoveTag(ref3, props.impressionsTag, props.index)
		end
	end, { props.impressionsTag, props.index })

	useTagAsViewportAutoplayCandidate(ref3, props.videoPlaybackContext, not FFlagLuaAppTileVideoCandidateOnly and nil)

	useTagAsSponsoredAdViewabilityCandidate(
		ref3,
		props.isSponsored and props.adId ~= nil and not props.isHidden and {
			encryptedAdTrackingData = props.adId,
			tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
			mediaType = "image"
		} or nil
	)

	if props.isHidden then
		local createElement = React.createElement
		local size

		if FFlagLuaAppSduiSponsoredTwoByOneTile then
			size = props.rootSize
		end

		local v75 = {
			Size = size,
			LayoutOrder = props.layoutOrder,
			ZIndex = props.zIndex,
			BackgroundTransparency = 1,
			ref = ref3
		}

		local createElement2 = React.createElement
		local v79 = {
			Size = props.size or UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ref = ref,
			Selectable = false,
			SelectionOrder = props.SelectionOrder
		}
		local hiddenTileContent

		if FFlagLuaAppSduiSponsoredTwoByOneTile and props.renderHiddenState then
			hiddenTileContent = props.renderHiddenState(ref)
		else
			hiddenTileContent = React.createElement(HiddenTileContent, {
				appPage = props.appPage,
				collectionId = props.topicId,
				setGameHidden = props.setGameHidden,
				universeId = universeId,
				parentRef = ref,
				isSponsored = isSponsored2
			})
		end

		return createElement("Frame", v75, {
			TwoByOneTileContainer = createElement2("TextButton", v79, {
				HiddenTileContent = hiddenTileContent
			})
		})
	else
		local footnoteText = props.footnoteText
		local v74

		if ageRatingLabel == nil or ageRatingLabel == "" then
			v74 = false
		else
			v74 = not (FFlagLuaAppEnableFlexibleFeatureTileVariants and v12)
		end

		local v75

		if footnoteText == nil then
			v75 = false
		else
			v75 = footnoteText ~= ""
		end

		local captionSmall = v16.Typography.CaptionSmall
		local color3_2 = v16.DarkMode.Content.Muted.Color3
		local fontFace = normalizeFontFace(captionSmall.Font)

		local createElement = React.createElement
		local size

		if FFlagLuaAppSduiSponsoredTwoByOneTile then
			size = props.rootSize
		end

		local v77 = {
			Size = size,
			LayoutOrder = props.layoutOrder,
			ZIndex = props.zIndex,
			BackgroundTransparency = 1,
			ref = ref3
		}

		local createElement2 = React.createElement
		local v81 = {
			Size = props.size or UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ref = ref,
			SelectionOrder = props.SelectionOrder,
			[React.Event.TouchLongPress] = v50,
			[React.Event.Activated] = v70,
			[React.Event.SelectionGained] = v43,
			[React.Event.SelectionLost] = v44,
			[React.Change.GuiState] = v32
		}
		local children = {
			BackgroundImage = React.createElement("ImageLabel", {
				[React.Tag] = FFlagLuaAppHomePageFirstImageLoadObserver and "observed-image" or nil,
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Image = image,
				ScaleType = Enum.ScaleType.Crop,
				ZIndex = 0
			}, {
				UICorner = React.createElement("UICorner", { CornerRadius = udim })
			}),
			GradientOverlayLeft = React.createElement("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(v6, 0, 1, 0),
				BackgroundColor3 = color,
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				ZIndex = 1
			}, {
				UICorner = React.createElement("UICorner", { CornerRadius = udim }),
				UIGradientLeft = React.createElement("UIGradient", {
					Rotation = 0,
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, v4),
						NumberSequenceKeypoint.new(1, v5)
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
				Size = UDim2.new(1, 0, v6, 0),
				BackgroundColor3 = color,
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				ZIndex = 1
			}, {
				UICorner = React.createElement("UICorner", { CornerRadius = udim }),
				UIGradientBottom = React.createElement("UIGradient", {
					Rotation = 90,
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, v5),
						NumberSequenceKeypoint.new(1, v4)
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

		if v27 then
			local createElement3 = React.createElement
			local v84 = { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 2 }

			local createElement4 = React.createElement
			local padding

			if FFlagLuaAppSponsoredTileBadgeContentPadding then
				padding = v17
			end

			v27 = createElement3("Frame", v84, {
				Badge = createElement4(GameTileThumbnailBadges, {
					tileBadgesByPosition = v27,
					padding = padding
				})
			})
		end

		children.TileBadge = v27

		local createElement3 = React.createElement
		local v84 = { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 3 }

		local v85 = {
			UIPadding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, v17),
				PaddingRight = UDim.new(0, v17),
				PaddingTop = UDim.new(0, v18),
				PaddingBottom = UDim.new(0, v18)
			}),
			Logo = props.logoImageAssetId and React.createElement(Image, {
				Position = UDim2.new(1, 0, 0, 0),
				AnchorPoint = Vector2.new(1, 0),
				Image = "rbxassetid://" .. tostring(props.logoImageAssetId),
				Size = UDim2.new(1, 0, v26, 0),
				aspectRatio = aspectRatio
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
					Padding = UDim.new(0, v22)
				}),
				Headline = React.createElement("TextLabel", {
					LayoutOrder = 1,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Text = props.headline or "",
					FontFace = normalizeFontFace(v19.Font),
					TextSize = v19.FontSize,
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
					FontFace = normalizeFontFace(v20.Font),
					TextSize = v20.FontSize,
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

		local joinButtonContainer = not FFlagLuaAppEnableFlexibleFeatureTileVariants

		if joinButtonContainer then
			if v15.onCtaActivation == "JoinGame" then
				local createElement4 = React.createElement
				local v88 = {
					AutomaticSize = Enum.AutomaticSize.XY,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 0, 1, 0),
					AnchorPoint = Vector2.new(0, 1)
				}

				local createElement5 = React.createElement
				local v90 = {
					universeId = universeId,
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
				local placeId2

				if props.placeIdOverride then
					placeId2 = props.placeIdOverride
				else
					placeId2 = placeId
				end

				v90.placeId = placeId2
				v90.referralSource = props.appPage

				v90.playableText = v14

				v90.buttonSize = buttonSize
				v90.width = width

				v90.onActivated = onActivated
				v90.reportExperienceLaunched = reportExperienceLaunched
				v90.experienceJoinData = props.launchDataOverride and {
					launchData = props.launchDataOverride
				} or nil
				joinButtonContainer = createElement4("Frame", v88, {
					JoinButton = createElement5(PlayButton, v90)
				})
			else
				joinButtonContainer = false
			end
		end

		v85.JoinButtonContainer = joinButtonContainer

		if viewGameDetailsButton then
			local createElement4 = React.createElement
			local v88 = {
				["Size"] = UDim2.new(width.Scale, width.Offset, 0, v23),
				Position = UDim2.new(0, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1),
				BackgroundColor3 = color3,
				BackgroundTransparency = transparency,
				Text = v14,
				TextColor3 = v16.LightMode.ActionOverMedia.Foreground.Color3,
				FontFace = normalizeFontFace(v24.Font),
				TextSize = v24.FontSize
			}
			local activated = React.Event.Activated

			if FFlagLuaAppEnableFlexibleFeatureTileVariants and v12 then
				v60 = v65
			end

			v88[activated] = v60
			viewGameDetailsButton = createElement4("TextButton", v88, {
				UICorner = React.createElement("UICorner", {
					CornerRadius = UDim.new(0, v16.Radius.Medium)
				})
			})
		end

		v85.ViewGameDetailsButton = viewGameDetailsButton
		local bottomRightLabelStack

		if FFlagLuaAppSponsoredTileFootnoteText and (v74 or v75) then
			local createElement4 = React.createElement
			local v89 = {
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1 - width.Scale, -width.Offset - v16.Gap.XSmall, 0, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(1, 1),
				Position = UDim2.new(1, 0, 1, 0)
			}
			local v90 = {
				UIListLayout = React.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				MaturityLabel = 0,
				FootnoteLabel = 0
			}
			local maturityLabel

			if v74 then
				maturityLabel = React.createElement("TextLabel", {
					AutomaticSize = Enum.AutomaticSize.X,
					Size = UDim2.new(0, 0, 0, v16.Size.Size_400),
					BackgroundTransparency = 1,
					LayoutOrder = 1,
					Text = ageRatingLabel,
					TextSize = captionSmall.FontSize,
					FontFace = Font.new(fontFace.Family, Enum.FontWeight.Regular, fontFace.Style),
					TextColor3 = color3_2,
					TextXAlignment = Enum.TextXAlignment.Right,
					TextTruncate = Enum.TextTruncate.SplitWord
				})
			end

			v90.MaturityLabel = maturityLabel
			local footnoteLabel

			if v75 then
				footnoteLabel = React.createElement(SponsoredFootnoteLabel, {
					text = footnoteText,
					layoutOrder = 2,
					textXAlignment = Enum.TextXAlignment.Right,
					maxWidth = v16.Size.Size_2500 * 3
				})
			end

			v90.FootnoteLabel = footnoteLabel
			bottomRightLabelStack = createElement4("Frame", v89, v90)
		end

		v85.BottomRightLabelStack = bottomRightLabelStack
		local bottomRightLabel

		if not (FFlagLuaAppSponsoredTileFootnoteText or FFlagLuaAppEnableFlexibleFeatureTileVariants and v12) then
			bottomRightLabel = React.createElement("TextLabel", {
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 0, v21.FontSize * v21.LineHeight),
				BackgroundTransparency = 1,
				Text = ageRatingLabel,
				TextSize = v21.FontSize,
				FontFace = normalizeFontFace(v21.Font),
				TextColor3 = v16.Color.Extended.Gray.Gray_400.Color3,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.SplitWord,
				AnchorPoint = Vector2.new(1, 1),
				Position = UDim2.new(1, 0, 1, 0)
			})
		end

		v85.BottomRightLabel = bottomRightLabel
		children.ContentOverlay = createElement3("Frame", v84, v85)
		local overflowMenu

		if FFlagLuaAppSduiSponsoredTwoByOneTile and props.renderOverflowMenu then
			overflowMenu = props.renderOverflowMenu({
				isHovered = isHovered,
				isSelected = state,
				menuKey = hoverKey,
				parentRef = ref
			})
		else
			local createElement4 = React.createElement
			local v90 = {
				hoverKey = hoverKey,
				parentRef = ref,
				zIndex = 4,
				universeId = universeId,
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
			local contentType

			if FFlagLuaAppEnableFlexibleFeatureTileVariants then
				contentType = props.contentType
			end

			v90.contentType = contentType
			v90.setGameHidden = props.setGameHidden or function() end
			v90.isHovered = isHovered
			v90.isSelected = state
			v90.availableMenuItems = availableMenuItems
			overflowMenu = createElement4(SpanTileOverflowMenu, v90)
		end

		children.OverflowMenu = overflowMenu
		return createElement("Frame", v77, {
			TwoByOneTileContainer = createElement2("TextButton", v81, children)
		})
	end
end
