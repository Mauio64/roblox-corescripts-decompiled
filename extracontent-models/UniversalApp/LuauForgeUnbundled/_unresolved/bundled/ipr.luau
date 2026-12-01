local module = require("@luauforge/bundled/ioY")
local module2 = require("@luauforge/bundled/ips")
local module3 = require("@luauforge/bundled/ipt")

local module4 = require("@luauforge/bundled/ipm")
local module5 = require("@luauforge/bundled/ipn")
local module6 = require("@luauforge/bundled/ipp")
local module7 = require("@luauforge/bundled/ipa")
local module8 = require("@luauforge/bundled/ipq")
local module9 = require("@luauforge/bundled/ipf")

local getGameTileHiddenStore = module6.getGameTileHiddenStore
local getOverflowMenuSignalStore = module4.getOverflowMenuSignalStore
local getSduiComponentWrapper = module7.getSduiComponentWrapper
local sduiTileOverflowMenu = module8.SduiTileOverflowMenu
local twoByOneTile = module9.TwoByOneTile
local useSduiReportExperienceLaunched = module8.useSduiReportExperienceLaunched
local useUidRefString = module7.useUidRefString
local sduiComponentType = module7.SduiComponentType
local sduiErrorType = module7.SduiErrors.SduiErrorType

local fFlagLuaAppEnableFlexibleFeatureTileVariants = require("@luauforge/bundled/ipb").FFlagLuaAppEnableFlexibleFeatureTileVariants

local fFlagLuaAppDropUnsupportedTwoByOneAdLinks = require("@luauforge/bundled/ipb").FFlagLuaAppDropUnsupportedTwoByOneAdLinks

local fFlagLuaAppSponsoredTileFootnoteText = require("@luauforge/bundled/ipb").FFlagLuaAppSponsoredTileFootnoteText

local signal = module2.createSignal(false)

local function SduiSponsoredTwoByOneTile(props)
	local v5

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v5 = props.universeId == "0" and "" or props.universeId or ""
	else
		v5 = props.universeId
	end

	local rootPlaceId = fFlagLuaAppEnableFlexibleFeatureTileVariants and (props.rootPlaceId or "") or nil
	local v6

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v6 = props.contentType == "Game" or props.contentType == nil
	end

	local v7

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v7 = not (props.universeId == nil or props.universeId == "") and props.universeId ~= "0"
	else
		v7 = nil
	end

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		if props.contentType == "AdLink" then
			v7 = not (props.clickoutUrl == nil) and props.clickoutUrl ~= ""
		elseif not v6 then
			v7 = false
		end
	else
		v7 = if fFlagLuaAppDropUnsupportedTwoByOneAdLinks then props.contentType ~= "AdLink" else nil
	end

	local current = useUidRefString().current

	local sduiContext = props.sduiContext
	local analyticsContext = props.analyticsContext

	local v9 = props.placeIdOverride

	if not v9 then
		v9 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then rootPlaceId else props.rootPlaceId
	end

	if not fFlagLuaAppEnableFlexibleFeatureTileVariants then
		rootPlaceId = props.rootPlaceId
	end

	local v10 = useSduiReportExperienceLaunched(
		sduiContext,
		analyticsContext,
		v5,
		v9,
		rootPlaceId,
		nil,
		props.launchDataOverride
	)

	local v11 = module.useCallback(function(p2, p3, p4, p5, p6, p7)
		v10(p7)
	end, { v10 })

	local useCallback = module.useCallback
	local function fn(p2)
		local gameTileOverflowMenuAction = module5.Events.gameTileOverflowMenuAction
		local v12 = {
			universeId = v5,
			sortId = props.collectionId,
			contentType = 0,
			actionType = 0
		}
		local v13 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then props.contentType else nil
		v12.contentType = v13
		v12.actionType = p2 and "GameTileOverflowMenuClosed" or "GameTileOverflowMenuOpened"
		gameTileOverflowMenuAction(v12, props.sduiContext.appPage or "Unknown")
	end

	local collectionId = props.collectionId
	local v13 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then props.contentType else nil
	local v14 = useCallback(fn, { v5, collectionId, v13, props.sduiContext.appPage })

	local triggerFeedback = props.sduiContext.dependencies.triggerFeedback
	local v15 = module.useCallback(function()
		local overflowMenuSignalStore = getOverflowMenuSignalStore()

		if triggerFeedback and not overflowMenuSignalStore.getIsMenuOpen(current) then
			triggerFeedback("TileLongPress", "Press", props.sduiContext.appPage or "Unknown", {
				universeId = v5,
				sortId = props.collectionId
			})
		end

		overflowMenuSignalStore.openMenu(current)
		v14(false)
	end, {
		current,
		v14,
		props.collectionId,
		props.sduiContext.appPage,
		triggerFeedback,
		v5
	})
	local v16

	if props.collectionId == nil or props.collectionId == "" or props.overflowMenuComponent == nil then
		v16 = false
	else
		v16 = props.hiddenStateComponent ~= nil
	end

	local v17 = module.useMemo(function()
		if not v16 then
			return signal
		end

		local getHiddenGames = getGameTileHiddenStore(props.collectionId).getHiddenGames
		return module2.createComputed(function(p2): boolean
			return getHiddenGames(p2)[v5] == true
		end)
	end, { v16, props.collectionId, v5 })

	local v18 = module3.useSignalState(v17)

	local setGameHidden = if v16 then getGameTileHiddenStore(props.collectionId).setGameHidden else nil

	local fn2 = props.overflowMenuComponent and function(props2)
		return module.createElement(sduiTileOverflowMenu, {
			componentConfig = props.overflowMenuComponent,
			debugName = "SduiSponsoredTwoByOneTile.OverflowMenu",
			isHovered = props2.isHovered,
			isSelected = props2.isSelected,
			menuKey = props2.menuKey,
			onMenuOpenChanged = v14,
			parentRef = props2.parentRef,
			sduiContext = props.sduiContext,
			zIndex = 5
		})
	end or nil

	local fn3 = props.hiddenStateComponent and function(p2)
		return module.createElement(getSduiComponentWrapper(props.hiddenStateComponent), {
			componentConfig = props.hiddenStateComponent,
			debugName = "SduiSponsoredTwoByOneTile.HiddenState",
			extraLocalProps = { parentRef = p2 },
			sduiContext = props.sduiContext
		})
	end or nil

	local v19 = props.badgeText and props.badgeAnalyticsId and {
		ImageTopLeft = {
			{
				analyticsId = props.badgeAnalyticsId,
				tileBadgeType = "Text",
				text = props.badgeText,
				tileBadgeComponentType = "Pill"
			}
		}
	} or nil

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		module.useEffect(function()
			if not v7 then
				props.sduiContext.dependencies.logger.reportError(
					sduiErrorType.InvalidProps,
					{
						componentType = sduiComponentType.SponsoredTwoByOneTile,
						propName = "contentType",
						message = `Missing destination for 2x1, contentType: {props.contentType}, clickoutUrl: {props.clickoutUrl}, universeId: {props.universeId}`
					},
					props.sduiContext.appPage
				)
			end
		end, {
			v7,
			props.sduiContext,
			props.clickoutUrl,
			props.contentType,
			props.universeId
		})
	end

	if
		(fFlagLuaAppEnableFlexibleFeatureTileVariants or fFlagLuaAppDropUnsupportedTwoByOneAdLinks)
		and v7 == false
	then
		return nil
	end

	local createElement = module.createElement
	local v21 = {}
	v21.rootSize = UDim2.fromScale(1, 1)
	v21.universeId = v5
	v21.placeId = props.rootPlaceId
	local v22 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then props.contentType else nil
	v21.contentType = v22
	local v23 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then props.clickoutUrl else nil
	v21.clickoutUrl = v23
	v21.logoImageAssetId = props.logoAssetId
	local v24 = if props.logoAspectRatio ~= nil then tostring(props.logoAspectRatio) else nil
	v21.logoAspectRatio = v24
	v21.headline = props.titleText
	v21.subtitle = props.subtitle
	v21.ctaText = props.ctaText

	v21.tileVariant = props.tileVariant
	local v25 = if fFlagLuaAppSponsoredTileFootnoteText then props.footnoteText else nil
	v21.footnoteText = v25
	v21.onOpenGameDetails = props.onOpenGameDetails
	v21.badgeOverride = v19
	v21.adId = props.nativeAdData
	v21.isSponsored = true

	v21.disableSponsoredClickRecording = true
	v21.appPage = props.sduiContext.appPage
	v21.topicId = props.collectionId
	v21.setGameHidden = setGameHidden
	v21.isHidden = v18
	v21.renderOverflowMenu = fn2
	v21.renderHiddenState = fn3

	if not props.overflowMenuComponent then
		v15 = nil
	end

	v21.onTouchLongPress = v15
	v21.hoverKey = current
	v21.index = props.index
	v21.placeIdOverride = props.placeIdOverride
	v21.launchDataOverride = props.launchDataOverride
	v21.wideAssetId = props.imageAssetId
	v21.ageRatingLabel = props.ageRatingText
	v21.videoPlaybackContext = props.sduiContext.videoPlaybackContext
	v21.SelectionOrder = props.selectionOrder
	v21.reportExperienceLaunched = v11
	return createElement(twoByOneTile, v21)
end

return module.memo(SduiSponsoredTwoByOneTile)
