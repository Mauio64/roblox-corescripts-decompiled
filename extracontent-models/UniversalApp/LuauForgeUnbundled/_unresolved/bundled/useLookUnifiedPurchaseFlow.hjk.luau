local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")

local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local Promise = require(CorePackages.Packages.Promise)
local ixpServiceWrapper = require("@luauforge/bundled/fNf").IXPServiceWrapper

local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local module2 = require("@luauforge/bundled/eAF")

local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute

local module4 = require("@luauforge/bundled/ehk")
local module5 = require("@luauforge/bundled/ehk")
require("@luauforge/bundled/eaM")
local widgetConstants = AvatarExperienceCatalog.WidgetConstants
require("@luauforge/bundled/egN")

local module6 = require("@luauforge/bundled/eyY")
local module7 = require("@luauforge/bundled/fRU")
local module8 = require("@luauforge/bundled/haw")
local cartIdService = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").Lib.CartIdService

local module9 = require("@luauforge/bundled/fRD")
local module10 = require("@luauforge/bundled/fRC")
local module11 = require("@luauforge/bundled/ezM")
local navigateWithLock = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Thunks.NavigateWithLock

local addUnifiedEventLogging = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").addUnifiedEventLogging
local sendUnifiedEventLog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").sendUnifiedEventLog

local buildDiscoveryPurchaseAttempt = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").buildDiscoveryPurchaseAttempt

local v5 = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").sendPassthroughUnifiedEventLog
local unifiedEventLogEnums = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").UnifiedEventLogEnums
local unifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface

local unifiedEventLoggingUtils = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").Utils.UnifiedEventLoggingUtils

local getMarketplaceUnifiedLookType = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").Utils.getMarketplaceUnifiedLookType

local mapMarketplaceSurfaceToUnifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").Utils.mapMarketplaceSurfaceToUnifiedLoggingSurface

local unifiedEventLogConstants = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").UnifiedEventLogConstants

local productPurchaseSurface = require("@luauforge/bundled/fRG").Enums.ProductPurchaseSurface

local fFlagAXCatalogMakeupSupport = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXCatalogMakeupSupport

local fFlagAXUnifiedEventStrictPayloads = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXUnifiedEventStrictPayloads

if not fFlagAXUnifiedEventStrictPayloads then
	v5 = sendUnifiedEventLog
end

local useAvatarSaveContext = require("@luauforge/bundled/hbv").Context.useAvatarSaveContext

local module12 = require("@luauforge/bundled/eiW")
local module13 = require("@luauforge/bundled/eiD")
local module14 = require("@luauforge/bundled/hjl")
local module15 = require("@luauforge/bundled/hjm")

local module16 = require("@luauforge/bundled/hjo")

local fFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUnifiedPurchaseFlowMarketplaceUIImprovements

local fFlagAddPerformanceMetricsToUnifiedPurchaseModal = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAddPerformanceMetricsToUnifiedPurchaseModal
local defineFastFlag = game:DefineFastFlag("AXFixUnifiedPurchaseFlowSessionTag", false)

local fFlagAXMISEnableMultiShoppingUnifiedEvents = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXMISEnableMultiShoppingUnifiedEvents

local fFlagAXRenameBackToAddToAvatar = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXRenameBackToAddToAvatar

local fFlagAXDiscoveryItemPurchaseAttribution = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXDiscoveryItemPurchaseAttribution

local fFlagSkipCompletionModalForMarketplace = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSkipCompletionModalForMarketplace

local defineFastFlag2 = game:DefineFastFlag("HideLookDiscountPercentWithIneligibleItems", false)

local fFlagPurchasePromptFetchCartPricingForLooks = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagPurchasePromptFetchCartPricingForLooks
local defineFastFlag3 = game:DefineFastFlag("AXTempPreventOffersFetchForLook", false)

local fFlagAXFixHomeAvatarsUnifiedPurchase = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXFixHomeAvatarsUnifiedPurchase
local fFlagAppIaHomeCampaignSubTab = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppIaHomeCampaignSubTab
local defineFastFlag4 = game:DefineFastFlag("AXFetchCartPricingForLooksExposure", false)
local fFlagMomentsAvatarLookTryOn = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagMomentsAvatarLookTryOn

local fFlagAXEnableUnifiedLoggingAvatarMoment = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXEnableUnifiedLoggingAvatarMoment

local fFlagMomentsAvatarRecommendationActions = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagMomentsAvatarRecommendationActions

local defineFastString = game:DefineFastString(
	"AXFetchCartPricingForLooksLayerName",
	"AvatarExperience.UA.MarketplaceView"
)

local useShouldFetchCartPricingForLookPurchasePrompt = AvatarExperienceCatalog.Hooks.useShouldFetchCartPricingForLookPurchasePrompt

local function getAvatarEditorCategoryIndexesByName(p2, p3)
	local v6 = module12()
	local v7 = nil
	local v8 = nil

	for k, v10 in v6 do
		if v10.Name ~= p2 then
			continue
		end

		if p3 and v10.Subcategories then
			for k2, subcategory in v10.Subcategories do
				if subcategory.Name == p3 then
					return k, k2
				end
			end

			return k, v7
		end

		v8 = k
		break
	end

	return v8, v7
end

local function isMomentsShopLook(p2): boolean
	return p2 ~= nil and p2.surface == unifiedLoggingSurface.SHOP_AVATAR_MOMENT
end

local function selectCentralOverlayType(p2)
	if p2.CentralOverlay == nil then
		return nil
	end

	return p2.CentralOverlay.OverlayType
end

local function useLookUnifiedPurchaseFlow(state)
	local v6 = useDispatch()
	local v7 = useNavigation()
	local v8 = useAvatarRoute()
	local v9 = module2(module6)
	local v10 = module2(module7)
	local v11 = module2(module8)
	local v12 = useAvatarSaveContext()
	local v13

	if fFlagMomentsAvatarRecommendationActions then
		v13 = useSelector(selectCentralOverlayType)
	else
		v13 = nil
	end

	local v14

	if fFlagPurchasePromptFetchCartPricingForLooks then
		v14 = useSelector(function(p2)
			return p2.AvatarExperience.Common.Collectibles.CollectiblesItemInfo
		end)
	else
		v14 = nil
	end

	local v15 = useShouldFetchCartPricingForLookPurchasePrompt()
	local v16 = fFlagPurchasePromptFetchCartPricingForLooks and state.isTryOnFromOutsideAX and true or v15

	if defineFastFlag3 then
		v16 = false
	end

	local function fn()
		local purchaseInfoForLookId, v17, v18, v19 = module14.getPurchaseInfoForLookId(
			state.tryOnItems,
			state.lookDetailsObj,
			state.lookId
		)
		local joined

		if state.lookAnalyticsInfo then
			joined = Cryo.Dictionary.join(state.lookAnalyticsInfo, {
				totalRobux = state.totalPrice,
				assetIds = v19
			})
		end

		if joined and #v19 > 0 then
			v10.widgetInteractionV2(joined, widgetConstants.ActionType.PURCHASE_ATTEMPT)
		end

		if fFlagAXFixHomeAvatarsUnifiedPurchase then
			local surface = state.lookAnalyticsInfo and state.lookAnalyticsInfo.surface
				or v7.getParam(module4.NavigationParams.fromSurface)

			if fFlagAXDiscoveryItemPurchaseAttribution then
				surface = mapMarketplaceSurfaceToUnifiedLoggingSurface(surface)
			end

			local v20 = not (state.lookAnalyticsInfo == nil) and state.lookAnalyticsInfo.widgetType ~= nil
			local v21

			if fFlagAppIaHomeCampaignSubTab and surface == unifiedLoggingSurface.DISCOVERY_HOMEPAGE then
				v21 = v7.getParam(module4.NavigationParams.fromCategory)
			end

			if fFlagAXDiscoveryItemPurchaseAttribution then
				local v23 = {
					surface = surface,
					itemId = state.lookId,
					itemType = unifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK,
					itemPrice = state.totalPrice,
					hasWidgetAttribution = v20,
					cartId = 0,
					category = 0
				}

				local v24 = if fFlagAXMISEnableMultiShoppingUnifiedEvents then cartIdService.getCartId() else nil
				v23.cartId = v24

				if not fFlagAppIaHomeCampaignSubTab then
					v21 = nil
				end

				v23.category = v21
				local v25 = buildDiscoveryPurchaseAttempt(v23)

				if v25 then
					v5(v25)
				end
			elseif
				(surface == unifiedLoggingSurface.DISCOVERY_HOMEPAGE or surface == unifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS)
				and not v20
				and state.lookId
			then
				local v23 = {
					action = unifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
					itemId = state.lookId,
					itemType = unifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK,
					surface = surface,
					organicItemPrice = state.totalPrice,
					cartId = 0,
					category = 0
				}

				local v24 = if fFlagAXMISEnableMultiShoppingUnifiedEvents then cartIdService.getCartId() else nil
				v23.cartId = v24

				if not fFlagAppIaHomeCampaignSubTab then
					v21 = nil
				end

				v23.category = v21
				sendUnifiedEventLog(v23)
			end
		end

		if fFlagAXEnableUnifiedLoggingAvatarMoment and state.lookId then
			local lookAnalyticsInfo = state.lookAnalyticsInfo
			local v20

			if lookAnalyticsInfo == nil then
				v20 = false
			else
				v20 = lookAnalyticsInfo.surface == unifiedLoggingSurface.SHOP_AVATAR_MOMENT
			end

			if v20 then
				local shopMetadata = state.lookAnalyticsInfo.shopMetadata
				local v21 = state.lookDetailsObj and state.lookDetailsObj[state.lookId]
				local v23 = {
					action = unifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
					itemId = state.lookId,
					itemType = unifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK,
					surface = unifiedLoggingSurface.SHOP_AVATAR_MOMENT,
					organicItemPrice = state.totalPrice,
					organicLookType = 0,
					cartId = 0,
					elementMetadata = 0
				}
				local v24

				if v21 and v21.lookType then
					if fFlagAXUnifiedEventStrictPayloads then
						v24 = getMarketplaceUnifiedLookType(v21.lookType)
					else
						v24 = unifiedEventLoggingUtils.formatLookTypeAttribute(v21.lookType)
					end
				end

				v23.organicLookType = v24

				local v25 = if fFlagAXMISEnableMultiShoppingUnifiedEvents then cartIdService.getCartId() else nil
				v23.cartId = v25
				local v26 = if shopMetadata then HttpService:JSONEncode(shopMetadata) else nil
				v23.elementMetadata = v26
				sendUnifiedEventLog(v23)
			end
		end
	end

	local v19 = React.useCallback(fn, {
		state.tryOnItems,
		state.lookDetailsObj,
		state.lookId,
		state.lookAnalyticsInfo,
		state.totalPrice,
		v10,
		if fFlagAXFixHomeAvatarsUnifiedPurchase then v7 else nil
	})

	local ref = if fFlagMomentsAvatarLookTryOn then React.useRef(false) else nil

	local ref2 = if fFlagMomentsAvatarRecommendationActions then React.useRef(nil) else nil
	local v20

	if fFlagMomentsAvatarRecommendationActions then
		local v21 = React.useCallback(function()
			local current = ref2.current
			ref2.current = nil

			if current ~= nil then
				local v22 = current.finish()

				if state.onAvatarOutfitBuyScreenOpen ~= nil then
					state.onAvatarOutfitBuyScreenOpen(v22)
				end
			end
		end, { state.onAvatarOutfitBuyScreenOpen })

		React.useEffect(function()
			if v13 ~= module11.UnifiedProductPurchaseModal then
				v21()
			end
		end, { v13, v21 })

		React.useEffect(function()
			return v21
		end, { v21 })

		React.useEffect(function()
			if ref2.current ~= nil then
				ref2.current.setIsVisible(state.isRouteFocused ~= false)
			end
		end, { state.isRouteFocused })
		v20 = v21
	else
		v20 = nil
	end

	local useCallback2 = React.useCallback
	local function fn2()
		v6(module10())

		if fFlagMomentsAvatarRecommendationActions and v20 ~= nil then
			v20()
		end

		if fFlagMomentsAvatarLookTryOn and ref then
			local current = ref.current
			ref.current = false

			if current and state.onPurchaseFlowCompleted then
				state.onPurchaseFlowCompleted()
			end
		end
	end

	local onPurchaseFlowCompleted = if fFlagMomentsAvatarLookTryOn then state.onPurchaseFlowCompleted else nil
	local v23 = useCallback2(fn2, {
		v6,
		onPurchaseFlowCompleted,
		if fFlagMomentsAvatarRecommendationActions then v20 else nil
	})

	local function fn3(p2)
		if fFlagAXMISEnableMultiShoppingUnifiedEvents and not state.lookAnalyticsInfo then
			state.lookAnalyticsInfo = {}
		end

		if p2 and state.lookAnalyticsInfo then
			local v24 = { current = p2 }
			local lookType

			if state.lookId and state.lookDetailsObj and state.lookDetailsObj[state.lookId] then
				lookType = state.lookDetailsObj[state.lookId].lookType
			end

			local v25

			if
				fFlagAppIaHomeCampaignSubTab
				and state.lookAnalyticsInfo.surface == unifiedLoggingSurface.DISCOVERY_HOMEPAGE
			then
				v25 = v7.getParam(module4.NavigationParams.fromCategory)
			end

			if defineFastFlag then
				local v26

				if fFlagAXFixHomeAvatarsUnifiedPurchase then
					local surface = state.lookAnalyticsInfo.surface
						or v7.getParam(module4.NavigationParams.fromSurface)

					if fFlagAXDiscoveryItemPurchaseAttribution then
						surface = mapMarketplaceSurfaceToUnifiedLoggingSurface(surface)
					end

					if state.lookId == nil or state.lookAnalyticsInfo.widgetType ~= nil then
						v26 = false
					else
						v26 = surface == unifiedLoggingSurface.DISCOVERY_HOMEPAGE
							or surface == unifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS
					end
				end

				if fFlagAXEnableUnifiedLoggingAvatarMoment and state.lookId ~= nil then
					local lookAnalyticsInfo2 = state.lookAnalyticsInfo
					v26 = lookAnalyticsInfo2 ~= nil
						and lookAnalyticsInfo2.surface == unifiedLoggingSurface.SHOP_AVATAR_MOMENT
						or v26
				end

				local join = Cryo.Dictionary.join
				local lookAnalyticsInfo2 = state.lookAnalyticsInfo
				local v27 = {
					action = unifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
					cartId = 0,
					itemId = 0,
					itemType = 0,
					organicLookType = 0,
					widgetLookType = 0,
					widgetItemPrice = 0,
					organicItemPrice = 0,
					category = 0
				}
				local v28 = if fFlagAXMISEnableMultiShoppingUnifiedEvents then cartIdService.getCartId() else nil
				v27.cartId = v28

				local v29 = if fFlagAXUnifiedEventStrictPayloads then state.lookAnalyticsInfo.itemId or state.lookId else nil
				v27.itemId = v29

				v27.itemType = unifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
				local v30

				if not (state.lookAnalyticsInfo.widgetType or not lookType) then
					if fFlagAXUnifiedEventStrictPayloads then
						v30 = getMarketplaceUnifiedLookType(lookType)
					else
						v30 = unifiedEventLoggingUtils.formatLookTypeAttribute(lookType)
					end
				end

				v27.organicLookType = v30
				local v31

				if state.lookAnalyticsInfo.widgetType and lookType then
					if fFlagAXUnifiedEventStrictPayloads then
						v31 = getMarketplaceUnifiedLookType(lookType)
					else
						v31 = unifiedEventLoggingUtils.formatLookTypeAttribute(lookType)
					end
				end

				v27.widgetLookType = v31

				local v32 = if state.lookAnalyticsInfo.widgetType then state.totalPrice else nil
				v27.widgetItemPrice = v32
				local v33 = if not state.lookAnalyticsInfo.widgetType then state.totalPrice else nil
				v27.organicItemPrice = v33

				if not fFlagAppIaHomeCampaignSubTab then
					v25 = nil
				end

				v27.category = v25
				addUnifiedEventLogging(v24, join(lookAnalyticsInfo2, v27), {
					sessionTagName = unifiedEventLogConstants.L2_SESSION_TAG_NAME,
					skipTapDetection = v26
				})
			else
				local join = Cryo.Dictionary.join
				local lookAnalyticsInfo2 = state.lookAnalyticsInfo
				local v26 = {
					action = unifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
					cartId = 0,
					itemId = 0,
					itemType = 0,
					organicLookType = 0,
					widgetLookType = 0,
					widgetItemPrice = 0,
					organicItemPrice = 0,
					category = 0,
					sessionTagName = 0
				}
				local v27 = if fFlagAXMISEnableMultiShoppingUnifiedEvents then cartIdService.getCartId() else nil
				v26.cartId = v27

				local v28 = if fFlagAXUnifiedEventStrictPayloads then state.lookAnalyticsInfo.itemId or state.lookId else nil
				v26.itemId = v28

				v26.itemType = unifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
				local v29

				if not (state.lookAnalyticsInfo.widgetType or not lookType) then
					if fFlagAXUnifiedEventStrictPayloads then
						v29 = getMarketplaceUnifiedLookType(lookType)
					else
						v29 = unifiedEventLoggingUtils.formatLookTypeAttribute(lookType)
					end
				end

				v26.organicLookType = v29
				local v30

				if state.lookAnalyticsInfo.widgetType and lookType then
					if fFlagAXUnifiedEventStrictPayloads then
						v30 = getMarketplaceUnifiedLookType(lookType)
					else
						v30 = unifiedEventLoggingUtils.formatLookTypeAttribute(lookType)
					end
				end

				v26.widgetLookType = v30

				local v31 = if state.lookAnalyticsInfo.widgetType then state.totalPrice else nil
				v26.widgetItemPrice = v31
				local v32 = if not state.lookAnalyticsInfo.widgetType then state.totalPrice else nil
				v26.organicItemPrice = v32

				if not fFlagAppIaHomeCampaignSubTab then
					v25 = nil
				end

				v26.category = v25
				v26.sessionTagName = unifiedEventLogConstants.L2_SESSION_TAG_NAME
				addUnifiedEventLogging(
					v24,
					(join(lookAnalyticsInfo2, v26, {
						sessionTagName = unifiedEventLogConstants.L2_SESSION_TAG_NAME
					}))
				)
			end
		end
	end

	local v25 = if fFlagAXFixHomeAvatarsUnifiedPurchase or fFlagAppIaHomeCampaignSubTab then v7 else nil
	local v26 = React.useCallback(fn3, {
		state.totalPrice,
		state.lookAnalyticsInfo,
		state.lookDetailsObj,
		state.lookId,
		v25
	})

	local useCallback4 = React.useCallback
	local function fn4(p2, p3)
		if fFlagMomentsAvatarRecommendationActions and state.onPurchase ~= nil then
			local purchaseLookStatus = p2.purchaseLookStatus
			local robuxSpent = p2.robuxSpent

			if
				purchaseLookStatus == "Success"
				or purchaseLookStatus == "PartialSuccess"
				or robuxSpent ~= nil
			then
				state.onPurchase(robuxSpent)
			end
		end

		if fFlagMomentsAvatarLookTryOn and ref then
			ref.current = true
		end

		local ownedTryOnItems = module16.getOwnedTryOnItems(
			state.tryOnItems,
			state.lookDetailsObj,
			state.lookId
		)
		local isTryOnFromOutsideAX = state.isTryOnFromOutsideAX

		local purchaseInfoForLookId, v27, v28, v29 = module14.getPurchaseInfoForLookId(
			state.tryOnItems,
			state.lookDetailsObj,
			state.lookId
		)

		local v30 = if state.lookAnalyticsInfo then Cryo.Dictionary.join(state.lookAnalyticsInfo, {
			totalRobux = state.totalPrice,
			assetIds = v29
		}) else nil

		v6(module15(
			p2,
			p3,
			v9,
			state.lookId,
			state.totalPrice,
			state.tryOnItems,
			ownedTryOnItems,
			v12,
			isTryOnFromOutsideAX,
			v30,
			v7,
			v10,
			v11,
			v8,
			state.autoSaveDelayMs
		))
	end

	local lookId3 = state.lookId
	local lookAnalyticsInfo3 = state.lookAnalyticsInfo
	local totalPrice3 = state.totalPrice
	local tryOnItems2 = state.tryOnItems

	local lookDetailsObj3 = state.lookDetailsObj

	local isTryOnFromOutsideAX = state.isTryOnFromOutsideAX
	local autoSaveDelayMs = state.autoSaveDelayMs
	local v28 = if fFlagMomentsAvatarRecommendationActions then state.onPurchase else nil
	local v29 = useCallback4(fn4, {
		v6,
		v9,
		lookId3,
		lookAnalyticsInfo3,
		totalPrice3,
		tryOnItems2,
		v12,
		v7,
		v10,
		v11,
		lookDetailsObj3,
		v8,
		isTryOnFromOutsideAX,
		autoSaveDelayMs,
		v28
	})

	local useCallback5 = React.useCallback
	local function fn5()
		local v30 = {}
		local lookDiscounts

		if
			state.lookId
			and state.lookDetailsObj[state.lookId]
			and state.lookDetailsObj[state.lookId].lookDiscounts
		then
			lookDiscounts = state.lookDetailsObj[state.lookId].lookDiscounts
		end

		if lookDiscounts then
			local lookDiscount = lookDiscounts[1]
			v30.Type = lookDiscount.discountCampaign
			local v31 = if state.originalPrice then state.originalPrice - state.totalPrice else nil
			v30.AmountInRobux = v31

			v30.Percent = defineFastFlag2 and state.hasNonDiscountedItems and 0
				or lookDiscount.robuxDiscountPercentage
		end

		return Promise.resolve({
			PriceInRobux = state.totalPrice,
			IsForSale = true,
			Name = "Looks",
			BasePriceInRobux = state.originalPrice,
			PriceDiscountDetails = { v30 }
		})
	end

	local lookId4 = state.lookId
	local lookDetailsObj4 = state.lookDetailsObj
	local originalPrice = state.originalPrice
	local totalPrice4 = state.totalPrice
	local v31 = if defineFastFlag2 then state.hasNonDiscountedItems else nil
	local v32 = useCallback5(fn5, {
		lookId4,
		lookDetailsObj4,
		originalPrice,
		totalPrice4,
		v31
	})

	local useCallback6 = React.useCallback
	local function fn6()
		if not state.lookId then
			return
		end

		if fFlagMomentsAvatarRecommendationActions and v20 ~= nil then
			v20()
			local v33 = ref2
			local v34 = if state.startDurationTimer ~= nil and state.onAvatarOutfitBuyScreenOpen ~= nil then state.startDurationTimer() else nil
			v33.current = v34

			if ref2.current ~= nil then
				ref2.current.setIsVisible(state.isRouteFocused ~= false)
			end
		end

		local v33

		if
			fFlagPurchasePromptFetchCartPricingForLooks
			and module14.getCartPricingRequestedItemsForLookId
		then
			v33 = module14.getCartPricingRequestedItemsForLookId(
				state.tryOnItems,
				state.lookDetailsObj,
				state.lookId
			)
		end

		local purchaseInfoForLookId, v34, v35, v36, v37 = module14.getPurchaseInfoForLookId(
			state.tryOnItems,
			state.lookDetailsObj,
			state.lookId
		)
		local v38

		if
			fFlagAXCatalogMakeupSupport
			and state.lookDetailsObj
			and state.lookDetailsObj[state.lookId]
			and state.lookDetailsObj[state.lookId].lookType
		then
			v38 = state.lookDetailsObj[state.lookId].lookType == module4.LookType.Makeup
		end

		if defineFastFlag4 then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(defineFastString)
		end

		local v42 = {
			kind = "Look",
			id = state.lookId,
			expectedPrice = state.totalPrice,
			salesLocationId = 0,
			excludedAssetIds = v34,
			excludedBundleIds = v35,
			timedOptions = 0,
			cartPricingRequestedItems = 0,
			bulkPurchaseLineItems = 0
		}

		if not (v37 and #v37 > 0) then
			v37 = nil
		end

		v42.timedOptions = v37

		if not (fFlagPurchasePromptFetchCartPricingForLooks and v33 and #v33 > 0) then
			v33 = nil
		end

		v42.cartPricingRequestedItems = v33

		local v43 = if fFlagPurchasePromptFetchCartPricingForLooks then module14.getPurchaseLineItemsForLookId(
			state.tryOnItems,
			state.lookDetailsObj,
			state.lookId,
			v14
		) else nil
		v42.bulkPurchaseLineItems = v43
		local v41 = {
			productPayload = v42,
			purchaseCallbacks = {
				onFlowComplete = v23,
				onPurchaseAttempt = v19,
				onPurchaseSuccess = v29,
				onBuyItemButtonMounted = v26,
				fetchProductInfo = v32
			},
			postPurchaseActions = 0,
			purchaseAnalyticsMetadata = 0,
			purchaseOptions = 0
		}
		local v46

		if fFlagAXCatalogMakeupSupport and v38 then
			v46 = state.localized.wearAfterPurchaseMakeupLabel
		elseif fFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
			v46 = state.localized.wearAvatarAfterPurchaseLabel
		else
			v46 = state.localized.wearAfterPurchaseLabel
		end

		local v45 = {
			label = v46,
			actionKey = module4.WearAfterPurchasePostPurchaseActionKey,
			isActionSelected = true
		}
		local v48

		if fFlagAXCatalogMakeupSupport and v38 then
			v48 = state.localized.saveAsMakeupLookLabel
		elseif fFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
			if fFlagAXRenameBackToAddToAvatar then
				v48 = state.localized.addToMyAvatarsLabel
			else
				v48 = state.localized.saveAsCharacterLabel
			end
		else
			v48 = state.localized.addToMyAvatarsLabel
		end

		v41.postPurchaseActions = {
			v45,
			{
				label = v48,
				actionKey = module4.SaveAsCharacterPostPurchaseActionKey,
				isActionSelected = true
			}
		}

		v41.purchaseAnalyticsMetadata = { surface = productPurchaseSurface.Catalog }

		v41.purchaseOptions = {
			shouldSkipOwnershipCheck = true,
			skipPurchaseSuccessModal = fFlagSkipCompletionModalForMarketplace and true or nil,
			shouldFetchCartPricing = v16
		}
		v6(module9(v41, fFlagAddPerformanceMetricsToUnifiedPurchaseModal and true or nil))
	end
	local v33 = {
		v6,
		state.lookId,
		state.totalPrice,
		state.tryOnItems,
		state.lookDetailsObj,
		v9,
		v12,
		v7,
		v10,
		v11,
		state.localized,
		v8,
		state.isTryOnFromOutsideAX,
		v23,
		v19,
		v29,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil
	}
	local v35 = if fFlagPurchasePromptFetchCartPricingForLooks then v14 else nil
	local v36 = if fFlagMomentsAvatarRecommendationActions then v20 else nil
	local startDurationTimer = if fFlagMomentsAvatarRecommendationActions then state.startDurationTimer else nil
	local onAvatarOutfitBuyScreenOpen = if fFlagMomentsAvatarRecommendationActions then state.onAvatarOutfitBuyScreenOpen else nil
	local v37 = if fFlagMomentsAvatarRecommendationActions then state.isRouteFocused else nil
	v33[17], v33[18], v33[19], v33[20], v33[21], v33[22], v33[23], v33[24] = v26, v32, v16, v35, v36, startDurationTimer, onAvatarOutfitBuyScreenOpen, v37
	local v38 = useCallback6(fn6, v33)

	return {
		onPurchaseAttempt = v19,
		onFlowComplete = v23,
		onBuyItemButtonMounted = v26,
		onPurchaseSuccess = v29,
		openUnifiedPurchasePrompt = v38,
		onButtonPressWithUnifiedPurchaseFlow = React.useCallback(function()
			if state.userRobux < state.totalPrice then
				v10.sendAXCounter(module5.Counter.AvatarWidget.AvatarsWidgetBuyClickedInsufficientRobux)
			end

			if not Cryo.isEmpty(state.itemsToPurchase) or state.lookId == nil then
				v38()

				return
			end

			local characterKey = module13.CharacterKey
			local v39 = module12()
			local v41 = nil

			for k, v43 in v39 do
				if v43.Name == characterKey then
					v41 = k
					break
				end
			end

			local leaveCatalogToAvatarPrompt = avatarScreen.LeaveCatalogToAvatarPrompt
			local v43 = {
				onOverlayClosed = state.onOverlayClosed,
				categoryOverride = v41,
				subcategoryOverride = nil
			}

			v10.sendAXCounter(module5.Counter.AvatarWidget.AvatarsWidgetBuyClickedNoItemsToPurchase)

			v6(navigateWithLock(function()
				v7.navigate(leaveCatalogToAvatarPrompt, v43)
			end))
		end, {
			state.tryOnItems,
			state.lookDetailsObj,
			state.lookId,
			state.userRobux,
			v6,
			v7,
			state.onOverlayClosed,
			v10,
			v8,
			state.itemsToPurchase,
			state.totalPrice,
			v38
		})
	}
end

return useLookUnifiedPurchaseFlow
