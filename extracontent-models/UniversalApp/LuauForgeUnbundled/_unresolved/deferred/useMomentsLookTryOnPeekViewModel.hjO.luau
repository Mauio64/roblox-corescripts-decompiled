local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")

local React = require(CorePackages.Packages.React)
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local Foundation = require(CorePackages.Packages.Foundation)
local roactRodux = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux
local useSelector = roactRodux.useSelector
local useDispatch = roactRodux.useDispatch
local module = require("@luauforge/bundled/eaN")
local module2 = require("@luauforge/deferred/hjN")
local Navigation = require("@game/CorePackages/Workspace/Packages/Navigation")
local peekViewState = require("@luauforge/bundled/dMC").PeekViewState

local module4 = require("@luauforge/bundled/ehk")
require("@luauforge/bundled/eaM")
local module5 = require("@luauforge/bundled/ehr")
require("@luauforge/bundled/egN")
local module6 = require("@luauforge/bundled/hfH")
local module7 = require("@luauforge/bundled/haO")
local module8 = require("@luauforge/deferred/hjP")
local module9 = require("@luauforge/bundled/hjk")
local module10 = require("@luauforge/bundled/gOB")

local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSplitPane

local fFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUnifiedPurchaseFlowMarketplaceUIImprovements

local fFlagAXCatalogMakeupSupport = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXCatalogMakeupSupport

local fFlagAXMomentsLookTryOnCloseAfterPurchase = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXMomentsLookTryOnCloseAfterPurchase

local fFlagAXMomentsLookTryOnCloseAfterPurchaseDelay = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXMomentsLookTryOnCloseAfterPurchaseDelay

local defineFastInt = game:DefineFastInt("AXMomentsLookTryOnCloseAfterPurchaseDelayMs", 1000)

local fFlagAXMomentsLookTryOnDelayAutoSave = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXMomentsLookTryOnDelayAutoSave
local defineFastInt2 = game:DefineFastInt("AXMomentsLookTryOnAutoSaveDelayMs", 5000)
local fFlagMomentsAvatarLookTryOn = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagMomentsAvatarLookTryOn

local fFlagAXEnableUnifiedLoggingAvatarMoment = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXEnableUnifiedLoggingAvatarMoment

local fFlagMomentsAvatarRecommendationActions = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagMomentsAvatarRecommendationActions
local v5 = if fFlagEnableSplitPane then require("@luauforge/bundled/fRe") else nil

local clearTryOns = module.Actions.ClearTryOns
local setTryOnManagerPeekViewState = module.Actions.SetTryOnManagerPeekViewState
local getTryOnItemsTotalPrice = module2.Utils.getTryOnItemsTotalPrice
local formatNumber = module2.Utils.formatNumber

local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local marketplaceUnifiedAction = AvatarExperienceAnalytics.UnifiedEventLogEnums.MarketplaceUnifiedAction
local marketplaceUnifiedItemType = AvatarExperienceAnalytics.UnifiedEventLogEnums.MarketplaceUnifiedItemType
local unifiedLoggingElementNameEnums = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums

local unifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.UnifiedLoggingSurface

local v6 = module5.ActionBar.ActionBarHeight * 2 + module5.ActionBar.ActionBarPadding

local function selectPeekViewState(p2)
	return p2.AvatarExperience.Common.ItemDetailsPeekView.tryOnManagerViewState
end

local function selectTopBarHeight(p2)
	return p2.TopBar.topBarHeight
end

local function selectScreenHeight(p2)
	return p2.ScreenSize.Y
end

local function selectLookId(p2)
	return p2.AvatarExperience.AvatarScene.OutfitTryOn.LookId
end

local function selectTryOnItems(p2)
	return p2.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
end

local function selectLookDetails(p2)
	return p2.AvatarExperience.AvatarScene.Looks
end

local function selectLocalUserId(p2)
	return p2.LocalUserId
end

local function selectUserRobux(p2)
	return p2.UserRobux
end

local function selectLookAnalyticsInfo(p2)
	return p2.AvatarExperience.AvatarScene.OutfitTryOn.LookAnalyticsInfo
end

local v7 = {
	buyLabel = "Feature.Catalog.Action.Buy",
	addToMyAvatarsLabel = "Feature.Avatar.Label.Title.AddToMyAvatars",
	wearAfterPurchaseLabel = "Feature.Catalog.Label.WearAfterPurchase",
	wearAvatarAfterPurchaseLabel = fFlagUnifiedPurchaseFlowMarketplaceUIImprovements and "Feature.Catalog.Label.WearAvatarAfterPurchase" or nil,
	saveAsCharacterLabel = fFlagUnifiedPurchaseFlowMarketplaceUIImprovements and "Feature.Catalog.Label.SaveAsCharacter" or nil,
	saveAsMakeupLookLabel = fFlagAXCatalogMakeupSupport and "Feature.Avatar.Label.Title.AddToMyMakeupLooks" or nil,
	wearAfterPurchaseMakeupLabel = fFlagAXCatalogMakeupSupport and "Feature.Avatar.Label.Title.WearAfterPurchase" or nil
}

local useAvatarRoute = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").AvatarRoute.Hooks.useAvatarRoute

local function useMomentsLookTryOnPeekViewModel(p2)
	local v8 = useDispatch()
	local v9 = useSelector(selectPeekViewState)
	local v10 = useSelector(module7)
	local v11 = useSelector(selectTopBarHeight)
	local v12 = useSelector(selectScreenHeight)
	local v13 = useSelector(selectLookId)
	local v14 = useSelector(selectTryOnItems)
	local v15 = useSelector(selectLookDetails)
	local v16 = useSelector(selectLocalUserId)
	local v17 = useSelector(selectUserRobux)
	local v18 = useSelector(selectLookAnalyticsInfo)
	local v19 = module10(v7)

	local v20 = not fFlagMomentsAvatarRecommendationActions or Navigation.useNavigationFocus()

	local v21 = if fFlagMomentsAvatarRecommendationActions then useAvatarRoute() else nil

	if v21 ~= nil and v20 then
		v20 = v21.isVisible
	end

	local v22 = module8()
	local tryOnItemsTotalPrice = getTryOnItemsTotalPrice(v22)
	local v23 = #v22

	if fFlagAXEnableUnifiedLoggingAvatarMoment then
		React.useEffect(function()
			local params = if p2 and p2.state then p2.state.params else nil
			local clone = table.clone(not (params and params.shopMetadata) and {} or params.shopMetadata)
			clone.tryOnViewId = HttpService:GenerateGUID(false)

			local function sendTryOnEvent(p3)
				local v25 = {
					action = p3,
					surface = unifiedLoggingSurface.SHOP_AVATAR_MOMENT,
					itemId = 0,
					itemType = 0,
					elementName = 0,
					elementMetadata = 0
				}
				local v26 = if params then params.itemId else nil
				v25.itemId = v26
				v25.itemType = marketplaceUnifiedItemType.LOOK
				v25.elementName = unifiedLoggingElementNameEnums.AVATAR_MOMENTS.MOMENT_LOOK_TRY_ON
				v25.elementMetadata = HttpService:JSONEncode(clone)
				sendUnifiedEventLog(v25)
			end

			sendTryOnEvent(marketplaceUnifiedAction.PAGE_VIEW)
			return function()
				sendTryOnEvent(marketplaceUnifiedAction.PAGE_EXIT)
			end
		end, {})
	end

	if fFlagMomentsAvatarRecommendationActions then
		local ref = React.useRef(nil)

		React.useEffect(function()
			local params = if p2 and p2.state then p2.state.params else nil
			local onAvatarOutfitTryOn = if params then params.onAvatarOutfitTryOn else nil

			if onAvatarOutfitTryOn == nil or params == nil or params.startDurationTimer == nil then
				return
			end

			local v24 = params.startDurationTimer()
			ref.current = v24

			return function()
				ref.current = nil
				onAvatarOutfitTryOn(v24.finish())
			end
		end, {})

		React.useEffect(function()
			if ref.current ~= nil then
				ref.current.setIsVisible(v20)
			end
		end, { v20 })
	end

	local v24 = React.useCallback(function(p3, p4)
		v8(setTryOnManagerPeekViewState(p3))
	end, { v8 })

	local v25 = v9 == peekViewState.Full or v9 == peekViewState.Extended

	local v26 = React.useCallback(function()
		v8(setTryOnManagerPeekViewState(peekViewState.SuperBrief))
	end, { v8 })

	local v27 = React.useCallback(function()
		v8(clearTryOns())
		v8(setTryOnManagerPeekViewState(peekViewState.Closed))
		v8(module6(p2))
	end, { v8, p2 })

	local ref = if fFlagAXMomentsLookTryOnCloseAfterPurchaseDelay then React.useRef(nil) else nil

	if fFlagAXMomentsLookTryOnCloseAfterPurchaseDelay then
		React.useEffect(function()
			return function()
				if ref.current ~= nil then
					clearTimeout(ref.current)
					ref.current = nil
				end
			end
		end, {})
	end

	local v28

	if fFlagMomentsAvatarLookTryOn then
		v28 = React.useCallback(function()
			v8(function(object)
				local tryOnManagerViewState = object:getState().AvatarExperience.Common.ItemDetailsPeekView.tryOnManagerViewState

				if
					tryOnManagerViewState == peekViewState.Brief
					or tryOnManagerViewState == peekViewState.Full
					or tryOnManagerViewState == peekViewState.Extended
				then
					object:dispatch(setTryOnManagerPeekViewState(peekViewState.SuperBrief))
				end
			end)

			if fFlagAXMomentsLookTryOnCloseAfterPurchase then
				if fFlagAXMomentsLookTryOnCloseAfterPurchaseDelay then
					ref.current = setTimeout(function()
						ref.current = nil
						v27()
					end, defineFastInt)
				else
					v27()
				end
			end
		end, { v8, v27 })
	end

	local params

	if fFlagMomentsAvatarRecommendationActions and p2 and p2.state then
		params = p2.state.params
	end

	local v30 = {
		lookId = v13,
		totalPrice = tryOnItemsTotalPrice.totalPrice,
		originalPrice = tryOnItemsTotalPrice.originalPrice,
		tryOnItems = v14,
		lookDetailsObj = v15,
		lookAnalyticsInfo = v18,
		localized = v19,
		isTryOnFromOutsideAX = true,
		itemsToPurchase = nil,
		userRobux = v17 and v16 and v17[v16] or 0,
		onOverlayClosed = nil,
		hasNonDiscountedItems = tryOnItemsTotalPrice.hasNonDiscountedItems,
		onPurchaseFlowCompleted = v28,
		startDurationTimer = 0,
		isRouteFocused = 0,
		onAvatarOutfitBuyScreenOpen = 0,
		onPurchase = 0,
		autoSaveDelayMs = 0
	}

	local v31 = if params then params.startDurationTimer else nil
	v30.startDurationTimer = v31
	v30.isRouteFocused = if fFlagMomentsAvatarRecommendationActions then v20 else nil

	local v33 = if params then params.onAvatarOutfitBuyScreenOpen else nil
	v30.onAvatarOutfitBuyScreenOpen = v33

	local v34 = if params then params.onPurchase else nil
	v30.onPurchase = v34

	v30.autoSaveDelayMs = if fFlagAXMomentsLookTryOnDelayAutoSave then defineFastInt2 else nil
	local openUnifiedPurchasePrompt = module9(v30).openUnifiedPurchasePrompt

	local v36 = {
		leftLabel = module10({
			leftLabel = {
				"Feature.Catalog.Label.TotalItemsFraction",
				itemCount = tryOnItemsTotalPrice.itemCount,
				itemTotal = v23
			}
		}).leftLabel,
		priceInRobux = formatNumber(tryOnItemsTotalPrice.totalPrice)
	}

	local v37 = {
		purchaseButtonText = v19.buyLabel,
		onPurchase = openUnifiedPurchasePrompt,
		isDisabled = tryOnItemsTotalPrice.itemCount == 0 or v13 == nil,
		variant = Foundation.Enums.ButtonVariant.Emphasis
	}
	local v38

	if fFlagEnableSplitPane and v5 ~= nil then
		v38 = v5.getLandscapeSceneWidth()
	else
		v38 = module4.LandscapeSceneWidth
	end

	local v39 = v25 and 0 or v11
	local v40 = if v10 then UDim2.new(1, 0, 1, -v39) else UDim2.new(v38, 0, 1, -v39)

	return {
		priceLabel = v36,
		purchaseButtonProps = v37,
		peekViewState = v9,
		barHeight = v6,
		onViewStateChanged = v24,
		onClose = v27,
		isExpanded = v25,
		onMinimize = v26,
		contentMinHeight = v12,
		panelSize = v40,
		panelPosition = UDim2.new(0.5, 0, 0, v39),
		panelAnchorPoint = Vector2.new(0.5, 0)
	}
end

return useMomentsLookTryOnPeekViewModel
