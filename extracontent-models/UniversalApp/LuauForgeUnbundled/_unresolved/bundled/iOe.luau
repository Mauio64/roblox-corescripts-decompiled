local module = require("@luauforge/bundled/iNY")
local module2 = require("@luauforge/bundled/iOf")
local module3 = require("@luauforge/bundled/iOg")

local module4 = require("@luauforge/bundled/iNZ")
local module5 = require("@luauforge/bundled/iOa")
local module6 = require("@luauforge/bundled/iOc")
local module7 = require("@luauforge/bundled/iNM")
local module8 = require("@luauforge/bundled/iOd")
local module9 = require("@luauforge/bundled/iNR")

local getGameTileHiddenStore = module6.getGameTileHiddenStore
local getOverflowMenuSignalStore = module4.getOverflowMenuSignalStore
local getSduiComponentWrapper = module7.getSduiComponentWrapper
local sduiTileOverflowMenu = module8.SduiTileOverflowMenu
local twoByOneTile = module9.TwoByOneTile
local useSduiReportExperienceLaunched = module8.useSduiReportExperienceLaunched
local useUidRefString = module7.useUidRefString
local sduiComponentType = module7.SduiComponentType
local sduiErrorType = module7.SduiErrors.SduiErrorType

local fFlagLuaAppEnableFlexibleFeatureTileVariants = require("@luauforge/bundled/iNN").FFlagLuaAppEnableFlexibleFeatureTileVariants

local fFlagLuaAppDropUnsupportedTwoByOneAdLinks = require("@luauforge/bundled/iNN").FFlagLuaAppDropUnsupportedTwoByOneAdLinks

local fFlagLuaAppNotInterestedTileFeedbackButton = require("@luauforge/bundled/iNN").FFlagLuaAppNotInterestedTileFeedbackButton
local fFlagLuaAppSponsoredTileFootnoteText = require("@luauforge/bundled/iNN").FFlagLuaAppSponsoredTileFootnoteText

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
	local v19

	if fFlagLuaAppNotInterestedTileFeedbackButton then
		local v20 = module.useMemo(function()
			if not v16 then
				return signal
			end

			local getFeedbackOpeners = getGameTileHiddenStore(props.collectionId).getFeedbackOpeners
			return module2.createComputed(function(p2): boolean
				return getFeedbackOpeners(p2)[v5] ~= nil
			end)
		end, { v16, props.collectionId, v5 })

		v19 = module3.useSignalState(v20)
	else
		v19 = nil
	end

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
			extraLocalProps = {
				parentRef = p2,
				canGiveFeedback = if fFlagLuaAppNotInterestedTileFeedbackButton then v19 else nil
			},
			sduiContext = props.sduiContext
		})
	end or nil

	local v20 = props.badgeText and props.badgeAnalyticsId and {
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
	local v22 = {}
	v22.rootSize = UDim2.fromScale(1, 1)
	v22.universeId = v5
	v22.placeId = props.rootPlaceId
	local v23 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then props.contentType else nil
	v22.contentType = v23
	local v24 = if fFlagLuaAppEnableFlexibleFeatureTileVariants then props.clickoutUrl else nil
	v22.clickoutUrl = v24
	v22.logoImageAssetId = props.logoAssetId
	local v25 = if props.logoAspectRatio ~= nil then tostring(props.logoAspectRatio) else nil
	v22.logoAspectRatio = v25
	v22.headline = props.titleText
	v22.subtitle = props.subtitle
	v22.ctaText = props.ctaText

	v22.tileVariant = props.tileVariant
	local v26 = if fFlagLuaAppSponsoredTileFootnoteText then props.footnoteText else nil
	v22.footnoteText = v26
	v22.onOpenGameDetails = props.onOpenGameDetails
	v22.badgeOverride = v20
	v22.adId = props.nativeAdData
	v22.isSponsored = true

	v22.disableSponsoredClickRecording = true
	v22.appPage = props.sduiContext.appPage
	v22.topicId = props.collectionId
	v22.setGameHidden = setGameHidden
	v22.isHidden = v18
	v22.renderOverflowMenu = fn2
	v22.renderHiddenState = fn3

	if not props.overflowMenuComponent then
		v15 = nil
	end

	v22.onTouchLongPress = v15
	v22.hoverKey = current
	v22.index = props.index
	v22.placeIdOverride = props.placeIdOverride
	v22.launchDataOverride = props.launchDataOverride
	v22.wideAssetId = props.imageAssetId
	v22.ageRatingLabel = props.ageRatingText
	v22.videoPlaybackContext = props.sduiContext.videoPlaybackContext
	v22.SelectionOrder = props.selectionOrder
	v22.reportExperienceLaunched = v11
	return createElement(twoByOneTile, v22)
end

return module.memo(SduiSponsoredTwoByOneTile)
