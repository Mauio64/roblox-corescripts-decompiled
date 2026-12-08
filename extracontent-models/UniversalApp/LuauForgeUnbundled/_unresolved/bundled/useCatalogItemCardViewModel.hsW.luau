local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local itemTileEnums = UIBlox.Tile.ItemTileEnums
local tutils = require(CorePackages.Packages.tutils)
local Cryo = require(CorePackages.Packages.Cryo)

local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local roactNetworking = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").RoactNetworking
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module2 = require("@luauforge/bundled/egQ")
local getZoomedSizeAndOffset = AvatarExperienceCommon.Utils.getZoomedSizeAndOffset
local getThumbSizeVectorFromParamString = AvatarExperienceCommon.Utils.getThumbSizeVectorFromParamString
local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")
local useMultiItemShoppingFtux = AvatarExperienceCatalog.Hooks.useMultiItemShoppingFtux
local useMakeupFtux = AvatarExperienceCatalog.Hooks.useMakeupFtux
local getFaeFeatureAccessStore = AvatarExperienceCatalog.Stores.GetFaeFeatureAccessStore
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local peekViewState = require("@luauforge/bundled/dMC").PeekViewState
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local useLastInput = Responsive.useLastInput
local useIsSpatial = Responsive.useIsSpatial
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")
local unifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local unifiedEventLogConstants = AvatarExperienceAnalytics.UnifiedEventLogConstants
local unifiedEventLoggingUtils = AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils
local getTimedOptionForItemData = AvatarExperienceAnalytics.Utils.getTimedOptionForItemData
local getUnifiedLoggingSurface = AvatarExperienceAnalytics.Utils.getUnifiedLoggingSurface
local mapAnalyticsMetadataFields = AvatarExperienceAnalytics.Utils.mapAnalyticsMetadataFields
local avatarExperienceAnalyticsService = AvatarExperienceAnalytics.AvatarExperienceAnalyticsService
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local Foundation = require(CorePackages.Packages.Foundation)
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local module10 = require("@luauforge/bundled/eaN")
local addAnalyticsMetadata = module10.Actions.AddAnalyticsMetadata
local removeLookFromTryOn = module10.Actions.RemoveLookFromTryOn
local setAnimationPreview = module10.Actions.SetAnimationPreview
local setTryOnManagerPeekViewState = module10.Actions.SetTryOnManagerPeekViewState
local setLastToggledLookType = module10.Actions.SetLastToggledLookType
local module11 = require("@luauforge/bundled/dJJ")
local setCurrentToastMessage = module11.Actions.SetCurrentToastMessage
local toastType = module11.Enums.ToastType
require("@luauforge/bundled/eaM")
local module12 = require("@luauforge/bundled/ehk")
local module13 = require("@luauforge/bundled/enb")
local widgetConstants = AvatarExperienceCatalog.WidgetConstants
local trackSponsoredItemClick = AvatarExperienceCatalog.Api.trackSponsoredItemClick
local impressionsUtil = AvatarExperienceAnalytics.ImpressionsReporter.ImpressionsUtil
local organicEventImpressionsSchema = AvatarExperienceAnalytics.ImpressionsReporter.OrganicEventImpressionsSchema
local fullView = AvatarExperienceCommon.Enums.FullView
local itemData = AvatarExperienceCommon.State.Selectors.ItemData
local selectEquippedLayeredMakeupAssets = AvatarExperienceCommon.State.Selectors.selectEquippedLayeredMakeupAssets
local selectEquippedAssets = AvatarExperienceCommon.State.Selectors.selectEquippedAssets
local getEquippedLayeredMakeupAssets = AvatarExperienceCommon.Utils.getEquippedLayeredMakeupAssets
local module14 = require("@luauforge/bundled/fRU")
require("@luauforge/bundled/egP")
local module15 = require("@luauforge/bundled/hgj")
local module16 = require("@luauforge/bundled/hgk")
local module17 = require("@luauforge/bundled/hcf")
local module18 = require("@luauforge/bundled/fSo")
local module19 = require("@luauforge/bundled/fRu")
local module20 = require("@luauforge/bundled/hjp")
local logOnOverlayClosed = AvatarExperienceNavigation.Debug.logOnOverlayClosed
local useAdaptiveScrolling = AvatarExperienceCommon.Hooks.useAdaptiveScrolling
local module21 = require("@luauforge/bundled/hsX")
local getTryOnItemReducerKey = AvatarExperienceCommon.Utils.getTryOnItemReducerKey
local itemTypeEnum = module2.Enums.ItemTypeEnum

local catalogItemCardStatusIconTypeEnum = AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCardStatusIconTypeEnum
local ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE = AvatarExperienceCommon.Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE
local MAX_MAKEUP_LAYERS = AvatarExperienceCommon.Constants.MAX_MAKEUP_LAYERS
local module22 = require("@luauforge/bundled/hjZ")
local module23 = require("@luauforge/bundled/hsY")
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen

local sendUnifiedEventForDeferredAction = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").sendUnifiedEventForDeferredAction
local navigateWithLock = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Thunks.NavigateWithLock

require("@luauforge/bundled/hsZ")
local module24 = require("@luauforge/bundled/hty")
local module25 = require("@luauforge/bundled/htz")
local module26 = require("@luauforge/bundled/htA")
local module27 = require("@luauforge/bundled/htB")
local module28 = require("@luauforge/bundled/htC")
local module29 = require("@luauforge/bundled/htD")
local module30 = require("@luauforge/bundled/hte")
local module31 = require("@luauforge/bundled/htu")
local module32 = require("@luauforge/bundled/htk")
local module33 = require("@luauforge/bundled/htE")

local module34 = require("@luauforge/bundled/htF")
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local module35 = require("@luauforge/bundled/htd")

local fFlagAXMISEnableMultiShopping = AvatarExperienceFlags.FFlagAXMISEnableMultiShopping
local fFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local fFlagAXCatalogMakeupSupport = AvatarExperienceFlags.FFlagAXCatalogMakeupSupport
local fFlagAXMemoizeEquippedLayeredMakeupAssets = AvatarExperienceFlags.FFlagAXMemoizeEquippedLayeredMakeupAssets
local module36 = require("@luauforge/bundled/ekt")
local fFlagAXDurablesFooter = AvatarExperienceFlags.FFlagAXDurablesFooter
local defineFastFlag = game:DefineFastFlag("AXDurablesFooterWithPermanent", false)
local fFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local fFlagAXShowFaeUpsell = AvatarExperienceFlags.FFlagAXShowFaeUpsell
local fFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlags.FFlagAXMISEnableMultiShoppingUnifiedEvents
local fFlagAXUnifiedImpressionsOnThumbnail = AvatarExperienceFlags.FFlagAXUnifiedImpressionsOnThumbnail
local fFlagAXSponsoredItemsWidgetUnifiedLogging = AvatarExperienceFlags.FFlagAXSponsoredItemsWidgetUnifiedLogging

local fFlagAXEditorRecommendedItemsUnifiedImpressions = AvatarExperienceFlags.FFlagAXEditorRecommendedItemsUnifiedImpressions
local fFlagAXFixCatalogTileThumbnailFlash = AvatarExperienceFlags.FFlagAXFixCatalogTileThumbnailFlash
local fFlagAXGridKeepPlaceholderTileOnLoad = AvatarExperienceFlags.FFlagAXGridKeepPlaceholderTileOnLoad
local fFlagAXRecommendedItemsUnifiedSelectParity = AvatarExperienceFlags.FFlagAXRecommendedItemsUnifiedSelectParity
local fFlagAXMarketplaceLicensingItemCards = AvatarExperienceFlags.FFlagAXMarketplaceLicensingItemCards

local unifiedLoggingSurface = if fFlagAXUnifiedImpressionsOnThumbnail then AvatarExperienceNavigation.Enums.UnifiedLoggingSurface else nil
local selectSearchKeyword

if fFlagAXUnifiedImpressionsOnThumbnail then
	selectSearchKeyword = AvatarExperienceCommon.State.Selectors.selectSearchKeyword
else
	selectSearchKeyword = nil
end

local fFlagAXFixClickItemDetailsSurfaceLogging = SharedFlags.FFlagAXFixClickItemDetailsSurfaceLogging

local LOOKS_IMAGE_OFFSET_MULTIPLIERS = AvatarExperienceCatalog.Constants.LOOKS_IMAGE_OFFSET_MULTIPLIERS
local LOOKS_IMAGE_ZOOM = AvatarExperienceCatalog.Constants.LOOKS_IMAGE_ZOOM

local v5 = {
	toastMessage = "Feature.Avatar.Label.LayeredClothingR15Warning",
	isLocalized = false,
	toastType = toastType.InformationMessage
}

local function isBodyBundle(p2): boolean
	if p2 then
		return p2.bundleType == module12.BundleTypeIdStrings.BodyParts
	end

	return false
end

local function getItemTypeFromItemData(p2): nil | string
	local tileRestrictionsMap = if p2 then p2.tileRestrictionsMap else nil

	if not tileRestrictionsMap then
		return nil
	end

	if tileRestrictionsMap[itemTileEnums.Restriction.Limited] then
		return "Limited"
	end

	if
		tileRestrictionsMap[itemTileEnums.Restriction.LimitedUnique]
		or tileRestrictionsMap[itemTileEnums.Restriction.Collectible]
	then
		return "Collectible"
	end

	return nil
end

local function getItemInfoFromItemData(p2): nil | string
	if p2 and p2.bundleType == module12.BundleTypeIdStrings.DynamicHead then
		return "DynamicHead"
	end

	return nil
end

local function getTimedOptionDays(timedOptions)
	for k, item in timedOptions do
		if defineFastFlag then
			if item.selected then
				return item.days
			end
		elseif item.selected and item.days > 0 then
			return item.days
		end
	end

	if defineFastFlag then
		return 0
	end

	return nil
end

local function getCreatorFromItemData(p2)
	local name = p2 and p2.creator and (p2.creator.name or p2.creatorName)

	if name then
		return { name = name, verified = p2.creator.hasVerifiedBadge }
	end

	return nil
end

local function getCreatorFromLookData(p2)
	if not (p2 and p2.curator and p2.curator.name) then
		return nil
	end

	local v6 = { name = p2.curator.name, verified = 0 }
	local v7 = if p2 and p2.curator then p2.curator.hasVerifiedBadge else nil
	v6.verified = v7
	return v6
end

local function getLookStatusFromModerationStatus(moderationStatus)
	if moderationStatus == module12.ModerationStatus.PendingModeration then
		return { type = "icon", iconType = "PendingModeration" }
	end

	if moderationStatus == module12.ModerationStatus.Moderated then
		return { type = "icon", iconType = "Moderated" }
	end

	return nil
end

local function isValidItemId(p2): boolean
	return p2 ~= nil and p2 ~= "0"
end

local function isValidThumbnailSize(p2, p3): boolean
	if p3 ~= nil then
		for k, v6 in module12.CatalogThumbnailTypeToSize[p3] do
			if v6 == p2 then
				return true
			end
		end
	end

	return false
end

local fn = fFlagAXMISEnableMultiShopping and function(items)
	local result = {}

	for k, item in items do
		if
			item.selectedInTryOnManager
			and item.itemType
			and ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[item.itemSubType]
		then
			table.insert(result, item)
		end
	end

	return result
end or nil

local function cardIsSelectedInTryOnOutfit(p2, p3, p4)
	if
		p3 and p2.AvatarExperience.AvatarScene.OutfitTryOn.LookId == p3
		or fFlagAXCatalogMakeupSupport
		and fFlagAXMISEnableMultiShopping
		and p3
		and p2.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookId == p3
	then
		return true
	end

	local tryOnItems = p2.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
	local v6 = p2.AvatarExperience.AvatarScene.OutfitTryOn.LookId == nil

	if not (p3 and p4) then
		return false
	end

	local tryOnItemReducerKey = getTryOnItemReducerKey(p3, p4)

	if fFlagAXMISEnableMultiShopping then
		return tryOnItems[tryOnItemReducerKey] ~= nil
	end

	if tryOnItems[tryOnItemReducerKey] == nil then
		v6 = false
	end

	return v6
end

local function selectCatalogItemCardState(p2, itemId, itemType)
	local v6 = cardIsSelectedInTryOnOutfit(p2, itemId, itemType)
	local lastToggledItem = p2.AvatarExperience.AvatarScene.OutfitTryOn.LastToggledItem

	local v7 = itemData(p2.AvatarExperience.Common, itemId, itemType)
	local v8

	if v7 then
		local v9
		v9, v8 = module13.GetStatus(v7)
	end

	local selectedCategoryInfo = module36.getCatalogSelectionStore().selectedCategoryInfo(false)

	local v9 = v6 and v7 and v7.bundleType == module12.BundleTypeIdStrings.Animations
	local pageType = selectedCategoryInfo.PageType

	local v10 = v9
		and (lastToggledItem and lastToggledItem.itemId == itemId and true or pageType == module12.PageType.Animation or pageType == module12.PageType.AllAnimation)

	local viewState = p2.AvatarExperience.Common.ItemDetailsPeekView.viewState

	return {
		itemData = v7,
		isSelected = v6,
		statusText = v8,
		avatarType = p2.AvatarExperience.AvatarEditor.Character.AvatarType,
		isAvatarR6 = p2.AvatarExperience.AvatarEditor.Character.AvatarType == module12.AvatarType.R6,
		fullView = module21(p2),
		showAnimationTabs = v10,
		isItemDetailsViewStateFull = viewState == peekViewState.Full
	}
end

local function fn2(p2)
	return p2.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
end

local function selectAnalyticsMetadata(p2)
	return p2.AvatarExperience.AnalyticsMetadata
end

local function showDurableBadge(itemData2)
	if fFlagAXDurablesFooter or not (itemData2 and itemData2.timedOptions) then
		return nil
	end

	for k, timedOption in itemData2.timedOptions do
		if timedOption.selected then
			return {
				type = "badge",
				iconType = catalogItemCardStatusIconTypeEnum.Durable,
				text = not (timedOption.days > 0) and "" or tostring(timedOption.days)
			}
		end
	end

	return {
		type = "badge",
		iconType = catalogItemCardStatusIconTypeEnum.Durable,
		text = ""
	}
end

local function useCatalogItemCardViewModel(data)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local v6 = useLastInput()
	local v7 = useIsSpatial()
	local v8 = v6 == Responsive.Input.Directional and not v7
	local v9 = useAdaptiveScrolling()
	local v10 = useRoactService(roactNetworking)
	local v11 = useRoactService(avatarExperienceAnalyticsService)
	local v12 = useRoactService(module14)
	local v13 = if fFlagAXMISEnableMultiShopping then useMultiItemShoppingFtux() else nil
	local v14 = if fFlagAXCatalogMakeupSupport then useMakeupFtux() else nil
	local v15 = useNavigation()
	local v16 = useAvatarRoute()
	local v17 = useDispatch()
	local itemId = data.itemId
	local itemType = data.itemType
	local lookData = data.lookData
	local name = v16 and v16.opaque and v16.opaque.name

	local v19 = useSelector(React.useCallback(function(p2)
		return selectCatalogItemCardState(p2, itemId, itemType)
	end, { itemId, itemType }), tutils.shallowEqual)

	local v20 = if fFlagAXUnifiedImpressionsOnThumbnail then useSelector(selectAnalyticsMetadata) else nil

	local v21 = if fFlagAXUnifiedImpressionsOnThumbnail then useSelector(selectSearchKeyword) else nil
	local v22

	if fFlagAXMISEnableMultiShopping or fFlagAXCatalogMakeupSupport then
		v22 = useSelector(fn2)
	else
		v22 = nil
	end

	local v23

	if fFlagAXCatalogMakeupSupport then
		if fFlagAXMemoizeEquippedLayeredMakeupAssets then
			v23 = useSelector(selectEquippedAssets)
		else
			v23 = useSelector(selectEquippedLayeredMakeupAssets)
		end
	else
		v23 = nil
	end

	local v24

	if fFlagAXCatalogMakeupSupport and fFlagAXMemoizeEquippedLayeredMakeupAssets then
		v24 = React.useMemo(function()
			return getEquippedLayeredMakeupAssets(v23)
		end, { v23 })
	else
		v24 = v23
	end

	local v25 = lookData and lookData.assets and #lookData.assets or 0
	local v26 = lookData and lookData.bundles and #lookData.bundles or 0
	local v27

	if fFlagAXDurablesFooter and v19 and v19.itemData and v19.itemData.timedOptions then
		v27 = getTimedOptionDays(v19.itemData.timedOptions)
	else
		v27 = nil
	end

	local v28 = useLocalization({
		statusText = v19.statusText,
		details = "Feature.Avatar.Label.DetailsButton",
		detailsWithItemsCount = {
			"Feature.Avatar.Label.Details",
			quantity = v25 + v26
		},
		timedOptionDays = fFlagAXDurablesFooter and v27 and v27 > 0 and {
			"Feature.Durables.TimeRemaining.Days",
			number = v27
		} or nil
	})

	local isSelected = v19.isSelected
	local itemData2 = v19.itemData

	local v29 = if itemType then module13.GetRbxThumbType(itemType) else nil

	local v30 = module12.CatalogThumbnailTypeToSize.Asset._150x150

	if data.thumbnailSize then
		local thumbnailSize = data.thumbnailSize
		local flag

		if v29 == nil then
			flag = false
		else
			local flag2 = true

			for k, v31 in module12.CatalogThumbnailTypeToSize[v29] do
				if v31 == thumbnailSize then
					flag = true
					flag2 = false
					break
				end
			end

			if flag2 then
				flag = false
			end
		end

		if flag then
			v30 = data.thumbnailSize
		end
	end

	local thumbSizeVectorFromParamString = getThumbSizeVectorFromParamString(v30)
	local v31

	if itemData2 then
		v31 = itemData2.bundleType == module12.BundleTypeIdStrings.BodyParts
	else
		v31 = false
	end

	local v32

	if v31 and thumbSizeVectorFromParamString then
		v32 = getZoomedSizeAndOffset(
			thumbSizeVectorFromParamString,
			LOOKS_IMAGE_ZOOM,
			LOOKS_IMAGE_OFFSET_MULTIPLIERS
		)
	end

	local v33 = not (itemId == nil) and itemId ~= "0"

	local v34 = if v33 then `rbxthumb://type={v29}&id={itemId}&{v30}` else nil
	local v35, v36, v37, v38

	if module35 then
		local routeName = if v15 and v15.state then v15.state.routeName else nil

		v35 = useSignalState((React.useMemo(function()
			return Signals.createComputed(function(p2)
				return module32.getPageGroup(
					routeName,
					module36.getCatalogSelectionStore().selectedCategoryId(p2)
				)
			end)
		end, { routeName })))

		local v40 = module30(itemId, itemType, itemData2, lookData)
		local v41 = if v40 then module31(v40) else nil
		local v42 = React.useMemo(function()
			return v40
		end, { v41 })
		local tabs = module32.read().tabs

		local v43 = not (v16 == nil) and (v16.isVisible and module34(v16, routeName))
		local v44 = not (v42 == nil) and (not (v35 == nil) and v43)
		React.useEffect(function()
			local current = ref2.current

			if not v44 or current == nil or not current:IsA("GuiObject") then
				return nil
			end

			if module32.isExposureLoggingPending() then
				return module33.get().register(current)
			end

			return nil
		end, { v44 })
		v36 = module32.isAllowedOnPage(tabs, v35)

		if v36 and v43 then
			v37 = v42
		end

		if not v36 then
			v42 = nil
		end

		local v45 = not (v42 == nil or v42.kind ~= "AnimationPack") and v34 ~= nil

		local showAnimationTabs = v19.showAnimationTabs == true

		v38 = React.useMemo(function()
			if v45 then
				return { bundleInfo = itemData2, previewOnAvatar = showAnimationTabs }
			end

			return nil
		end, { v45, v41, showAnimationTabs })
	end

	local useCallback = React.useCallback
	local function fn3(showFullWithNoPeekView)
		if itemId and itemType then
			if fFlagAXMISEnableMultiShoppingUnifiedEvents then
				local v39 = nil

				if itemType == "Asset" then
					v39 = unifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
				elseif itemType == "Bundle" then
					v39 = unifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
				elseif itemType == "Look" then
					v39 = unifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
				end

				if fFlagAXUnifiedImpressionsOnThumbnail then
					local v40 = if fFlagAXFixClickItemDetailsSurfaceLogging then getUnifiedLoggingSurface(v16) else nil

					local joined = {
						action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
						elementName = "CLICK_ITEM_DETAILS",
						itemId = itemId,
						itemType = v39,
						surface = v40
					}

					if v20 then
						if fFlagAXUnifiedEventStrictPayloads then
							joined = Cryo.Dictionary.join(mapAnalyticsMetadataFields(v20), joined)
						end

						joined = Cryo.Dictionary.join(v20, joined)
					end

					local v41

					if data.impressionsSearch == nil or data.impressionsSearch == "" then
						if not (v21 == nil or v21 == "") then
							v41 = v21
						end
					else
						v41 = data.impressionsSearch
					end

					if
						unifiedLoggingSurface
						and v40 == unifiedLoggingSurface.SEARCH_RESULTS
						and v41 ~= nil
					then
						joined.keyword = v41
					end

					sendUnifiedEventForDeferredAction(joined)
				else
					local v41 = {
						action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
						elementName = "CLICK_ITEM_DETAILS",
						itemId = itemId,
						itemType = v39,
						surface = 0
					}

					local v42 = if fFlagAXFixClickItemDetailsSurfaceLogging then getUnifiedLoggingSurface(v16) else nil
					v41.surface = v42
					sendUnifiedEventForDeferredAction(v41)
				end
			elseif fFlagAXUnifiedImpressionsOnThumbnail then
				local v39 = if fFlagAXFixClickItemDetailsSurfaceLogging then getUnifiedLoggingSurface(v16) else nil

				local joined = {
					action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
					elementName = "CLICK_ITEM_DETAILS",
					surface = v39
				}

				if v20 then
					if fFlagAXUnifiedEventStrictPayloads then
						joined = Cryo.Dictionary.join(mapAnalyticsMetadataFields(v20), joined)
					end

					joined = Cryo.Dictionary.join(v20, joined)
				end

				local v40

				if data.impressionsSearch == nil or data.impressionsSearch == "" then
					if not (v21 == nil or v21 == "") then
						v40 = v21
					end
				else
					v40 = data.impressionsSearch
				end

				if unifiedLoggingSurface and v39 == unifiedLoggingSurface.SEARCH_RESULTS and v40 ~= nil then
					joined.keyword = v40
				end

				sendUnifiedEventForDeferredAction(joined)
			else
				local v40 = {
					action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
					elementName = "CLICK_ITEM_DETAILS",
					surface = 0
				}

				local v41 = if fFlagAXFixClickItemDetailsSurfaceLogging then getUnifiedLoggingSurface(v16) else nil
				v40.surface = v41
				sendUnifiedEventForDeferredAction(v40)
			end

			if itemType == itemTypeEnum.Look then
				v17(module23({
					lookId = lookData and lookData.id,
					valueInRobux = lookData and lookData.totalValue,
					catalogAnalytics = v12,
					avatarRoute = v16
				}))

				if fFlagAXMISEnableMultiShopping and name ~= avatarScreen.MySharedAvatars then
					if lookData then
						v17(setLastToggledLookType({
							lastToggledLookType = lookData.lookType
						}))
					end

					v17(navigateWithLock(function()
						v15.navigate(avatarScreen.LookDetails)
					end))
				end
			else
				local v41 = {
					itemId = itemId,
					itemType = itemType,
					itemSubType = module13.GetItemSubType(itemType, itemData2),
					priceInRobux = 0,
					catalogAnalytics = 0,
					avatarRoute = 0,
					navigation = 0,
					itemDetailsPeekViewRefs = 0,
					resultsListRef = 0,
					widgetInfo = 0,
					showFullWithNoPeekView = 0
				}
				local v42 = if itemData2 then itemData2.priceInRobux else nil
				v41.priceInRobux = v42
				v41.catalogAnalytics = v12
				v41.avatarRoute = v16
				v41.navigation = v15
				v41.itemDetailsPeekViewRefs = data.itemDetailsPeekViewRefs
				v41.resultsListRef = data.resultsListRef
				v41.widgetInfo = data.widgetAnalyticsInfo
				v41.showFullWithNoPeekView = showFullWithNoPeekView
				v17(module17(v41))
			end
		end
	end

	local itemDetailsPeekViewRefs = data.itemDetailsPeekViewRefs
	local resultsListRef = data.resultsListRef
	local widgetAnalyticsInfo = data.widgetAnalyticsInfo
	local v40 = if fFlagAXUnifiedImpressionsOnThumbnail then v20 else nil
	local v41 = if fFlagAXUnifiedImpressionsOnThumbnail then v21 else nil
	local v42 = if fFlagAXUnifiedImpressionsOnThumbnail then data.impressionsSearch else nil
	local v43 = useCallback(fn3, {
		v17,
		itemId,
		itemType,
		v12,
		v16,
		v15,
		itemDetailsPeekViewRefs,
		resultsListRef,
		widgetAnalyticsInfo,
		lookData,
		name,
		v40,
		v41,
		v42
	})

	local v44 = React.useCallback(function()
		v43(true)
	end, { v43 })

	local v45 = React.useCallback(function()
		local function onR15PromptWillClose()
			logOnOverlayClosed("CatalogItemCard", v8)

			if itemId then
				v43()
			end
		end

		return v17(module16(v15, itemId, itemType, onR15PromptWillClose, nil, true))
	end, { itemId, v43, v17, v15, itemId, itemType })

	local v46 = React.useCallback(function(p2)
		if not (itemId and itemType) then
			return
		end

		if itemType == itemTypeEnum.Look then
			if isSelected then
				if v9 then
					v9.setSelectedItemInstance(nil)
				end

				if fFlagAXMISEnableMultiShopping then
					v17(removeLookFromTryOn(itemId))
				end

				v17(setTryOnManagerPeekViewState(peekViewState.Closed))
			else
				if v9 then
					local current = if ref then ref.current else nil

					if current ~= nil then
						v9.setSelectedItemInstance(current)
					end
				end

				if name ~= nil then
					v17(module20(v12, name, fullView.None))
				end

				local v47 = fFlagAXMISEnableMultiShopping and name ~= avatarScreen.MySharedAvatars and 1
					or 2

				local widgetAnalyticsInfo2 = data.widgetAnalyticsInfo

				local v53 = if fFlagAXMISEnableMultiShopping then peekViewState.SuperBrief else nil
				v17(module22(v10, v15, widgetAnalyticsInfo2, itemId, v53, v47))
			end

			if data.isOrganic then
				if not isSelected then
					local analyticsContext = data.analyticsContext
					local analyticsItemCountPerPage = data.analyticsItemCountPerPage
					local index = data.index
					v17(addAnalyticsMetadata({ selectedItemIndex = index }))

					v17(module15(
						analyticsContext,
						v12.clickCatalogItem,
						itemId,
						itemType,
						index,
						analyticsItemCountPerPage,
						false
					))
				end
			else
				local widgetInteractionV2 = v12.widgetInteractionV2
				local widgetAnalyticsInfo2 = data.widgetAnalyticsInfo

				local v47 = if isSelected then widgetConstants.ActionType.ITEM_DESELECTED else widgetConstants.ActionType.ITEM_CLICK
				widgetInteractionV2(widgetAnalyticsInfo2, v47)
			end
		else
			if v45() then
				return
			end

			local itemSubType = module13.GetItemSubType(itemType, itemData2)

			local v47 = isSelected

			if fFlagAXMISEnableMultiShopping then
				v17(setTryOnManagerPeekViewState(peekViewState.Closed))
			end

			local widgetAnalyticsInfo2 = data.widgetAnalyticsInfo

			if not fFlagAXMISEnableMultiShopping then
				p2 = nil
			end

			v17(module18(
				v10,
				v12,
				itemType,
				itemSubType,
				itemId,
				true,
				v16,
				v15,
				widgetAnalyticsInfo2,
				nil,
				p2
			))

			if not fFlagAXMISEnableMultiShopping and v9 then
				v17(setTryOnManagerPeekViewState(peekViewState.Closed))
			end

			if v9 and v47 then
				v9.setSelectedItemInstance()
			end

			if not v47 then
				if v9 then
					v9.setSelectedItemInstance(ref.current)
				end

				if isSelected then
					return
				end

				if v19.fullView[v16.opaque.name] == fullView.UIFullView then
					v17(module20(v11, v16.opaque.name, fullView.None))
				end
			end

			if isSelected then
				return
			end

			local assetType = itemData2 and itemData2.assetType

			if
				v19.isAvatarR6
				and assetType ~= module12.AssetTypeIdStrings.HairAccessory
				and module12.LayeredAssetTypes[assetType] ~= nil
			then
				v17(setCurrentToastMessage(v5))
			end

			if
				itemType == module12.ItemType.Asset
				and module12.AssetTypeIdToCategory[itemSubType] == module12.AssetCategories.Animation
			then
				v17(setAnimationPreview(itemId, assetType))
			end

			local analyticsContext = data.analyticsContext
			local analyticsItemCountPerPage = data.analyticsItemCountPerPage
			local index = data.index
			local adTrackingData = data.adTrackingData
			v17(addAnalyticsMetadata({ selectedItemIndex = index }))

			v17(module15(
				analyticsContext,
				v12.clickCatalogItem,
				itemId,
				itemType,
				index,
				analyticsItemCountPerPage,
				false
			))

			if data.widgetAnalyticsInfo then
				local widgetAnalyticsInfo3 = data.widgetAnalyticsInfo
				v12.widgetInteractionV2(widgetAnalyticsInfo3, widgetConstants.ActionType.ITEM_CLICK)
			end

			if adTrackingData then
				trackSponsoredItemClick(v10, adTrackingData)
			end

			if v19.isItemDetailsViewStateFull then
				v17(module19(v15))
			end
		end
	end, {
		v17,
		itemId,
		v45,
		itemData2,
		v10,
		v12,
		itemType,
		v16,
		v15,
		data.widgetAnalyticsInfo,
		v9,
		v19.fullView,
		v19.isAvatarR6,
		v19.isItemDetailsViewStateFull,
		v11,
		v16.opaque.name,
		data.analyticsContext,
		data.analyticsItemCountPerPage,
		data.index,
		data.adTrackingData,
		isSelected,
		name
	})

	local v47 = module28({
		analyticsContext = data.analyticsContext,
		itemId = itemId,
		itemType = itemType,
		index = data.index,
		analyticsItemCountPerPage = data.analyticsItemCountPerPage
	})

	local v48 = module27({
		itemId = itemId,
		itemType = itemType,
		itemData = itemData2,
		isSelected = isSelected,
		textButtonRef = ref,
		fullView = v19.fullView,
		isAvatarR6 = v19.isAvatarR6,
		isItemDetailsViewStateFull = v19.isItemDetailsViewStateFull,
		maybePromptForR15Upgrade = v45,
		widgetAnalyticsInfo = data.widgetAnalyticsInfo,
		adTrackingData = data.adTrackingData,
		sendCatalogItemClickAnalytics = v47
	})

	local v49 = module26({
		itemId = itemId,
		itemType = itemType,
		itemData = itemData2,
		isSelected = isSelected,
		textButtonRef = ref,
		widgetAnalyticsInfo = data.widgetAnalyticsInfo,
		isOrganic = data.isOrganic,
		sendCatalogItemClickAnalytics = v47
	})

	if itemType == itemTypeEnum.Look then
		v48 = v49
	end

	local v50

	if fFlagAXMISEnableMultiShopping then
		v50 = React.useCallback(function()
			local v51 = itemType == itemTypeEnum.Look
			local v52 = not isSelected

			if v52 then
				v52 = not (name == avatarScreen.MySharedAvatars) and v51
			end

			if
				v52
				and v22
				and next(v22) ~= nil
				and lookData
				and lookData.lookType ~= module12.LookType.Makeup
				and v13
				and v13.shouldShowWearAvatarReplaceAllItemsPrompt()
			then
				v15.navigate(avatarScreen.WearAvatarReplaceAllItemsPrompt, {
					onConfirm = function(p2)
						if p2 then
							v13.hideWearAvatarReplaceAllItemsPrompt()
						end

						if v48 then
							v48()
						else
							v46()
						end
					end
				})
			elseif v48 then
				v48()
			else
				v46()
			end
		end, {
			itemType,
			v46,
			isSelected,
			v22,
			v13,
			name,
			v15,
			lookData,
			v48
		})
	end

	local v51

	if fFlagAXCatalogMakeupSupport then
		v51 = React.useCallback(function()
			local v52 = if itemId and itemType then getTryOnItemReducerKey(itemId, itemType) else nil

			local v53 = v22 and not v22[v52] and itemType == module12.ItemType.Asset

			local v54 = if fFlagAXMISEnableMultiShopping and v53 and v22 then fn(v22) else nil

			local v55 = fFlagAXMISEnableMultiShopping and v54 and #v54 == MAX_MAKEUP_LAYERS

			local v56 = fFlagAXMISEnableMultiShopping and v24

			if v56 then
				v56 = if v54 then MAX_MAKEUP_LAYERS <= #v24 + #v54 else v54
			end

			if
				v14
				and v14.shouldShowMakeupMax6LayersPrompt()
				and itemData2
				and ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[itemData2.assetType]
				and v53
				and (v24 and #v24 == MAX_MAKEUP_LAYERS or v55 or v56)
			then
				v15.navigate(avatarScreen.MakeupMax6LayersPrompt, {
					onConfirm = function(p2)
						if p2 then
							v14.hideMakeupMax6LayersPrompt()
						end

						if v48 then
							v48()
						else
							v46()
						end
					end
				})

				if fFlagAXMISEnableMultiShopping then
					v14.incrementSeenMakeupMax6LayersPrompt()
				end
			elseif v48 then
				v48()
			else
				v46()
			end
		end, {
			v14,
			v15,
			v46,
			itemData2,
			v24,
			v22,
			itemId,
			itemType,
			v48
		})
	end

	local useCallback2 = React.useCallback
	local function fn4(p2)
		if data.onThumbnailLoaded then
			data.onThumbnailLoaded(itemId)
		end
	end

	local v52

	if fFlagAXFixCatalogTileThumbnailFlash or fFlagAXGridKeepPlaceholderTileOnLoad then
		v52 = { data.onThumbnailLoaded, itemId }
	else
		v52 = { data.onThumbnailLoaded }
	end

	local v53 = useCallback2(fn4, v52)

	local v54 = React.useMemo(function()
		if lookData then
			return {
				assetIds = Cryo.List.map(not lookData.assets and {} or lookData.assets, function(p2)
					return p2.id
				end),
				bundleIds = Cryo.List.map(not lookData.bundles and {} or lookData.bundles, function(p2)
					return p2.id
				end)
			}
		end

		return {}
	end, { lookData })

	local hydratedContent = data.hydratedContent or { price = nil }
	local lowestPrice

	if
		fFlagAXSponsoredItemsWidgetUnifiedLogging
		and data.isSponsoredItem
		and data.widgetAnalyticsInfo
		and itemData2
	then
		lowestPrice = itemData2.lowestPrice or itemData2.priceInRobux
	else
		lowestPrice = nil
	end

	local gridPositionRow = if data.gridInformation then data.gridInformation.gridPositionRow else nil
	local gridPositionColumn = if data.gridInformation then data.gridInformation.gridPositionColumn else nil
	local v55

	if itemType == "Look" then
		v55 = unifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
	elseif itemType == "Asset" then
		v55 = unifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
	else
		v55 = unifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
	end

	local v56

	if fFlagAXUnifiedImpressionsOnThumbnail then
		local v58 = {
			itemType = itemType,
			itemId = itemId,
			itemData = itemData2,
			lookData = lookData,
			hydratedContentPrice = hydratedContent.price,
			fallbackHydratedContentPrice = if fFlagAXSponsoredItemsWidgetUnifiedLogging then lowestPrice else nil,
			isSelected = isSelected,
			assetAndBundleIds = v54,
			gridPositionRow = gridPositionRow,
			gridPositionColumn = gridPositionColumn,
			avatarRoute = v16,
			searchKeyword = v21,
			thumbnailRef = ref2,
			widgetAnalyticsInfo = data.widgetAnalyticsInfo,
			isOrganic = data.isOrganic,
			impressionsCategory = data.impressionsCategory,
			impressionsSubcategory = data.impressionsSubcategory,
			impressionsTaxonomyId = data.impressionsTaxonomyId,
			index = data.index,
			impressionsSearch = data.impressionsSearch,
			section = 0,
			skipThumbnailTagging = 0
		}
		local v60 = if fFlagAXEditorRecommendedItemsUnifiedImpressions then data.section else nil
		v58.section = v60

		local v61 = if fFlagAXRecommendedItemsUnifiedSelectParity then data.skipUnifiedImpressions else nil
		v58.skipThumbnailTagging = v61
		v56 = module25(v58)
	end

	local applyUnifiedEventLoggingToRef = if v56 then v56.applyUnifiedEventLoggingToRef else nil
	local assignThumbnailRef = if v56 then v56.assignThumbnailRef else nil

	local useCallback3 = React.useCallback
	local function fn5(current)
		if current then
			ref.current = current

			if fFlagAXUnifiedImpressionsOnThumbnail and applyUnifiedEventLoggingToRef then
				applyUnifiedEventLoggingToRef(ref, true)
				return
			end

			local v57 = nil
			local v58 = nil
			local v59 = nil

			if data.widgetAnalyticsInfo then
				if itemType == "Look" then
					v57 = if lookData then lookData.totalPrice ~= nil else false
				elseif fFlagAXSponsoredItemsWidgetUnifiedLogging and lowestPrice ~= nil then
					v57 = true
				else
					v57 = if hydratedContent then hydratedContent.price ~= nil else false
				end

				v58 = if data.widgetAnalyticsInfo then data.widgetAnalyticsInfo.itemId ~= nil else false
				v59 = true
			elseif data.isOrganic then
				if itemType == "Look" then
					v57 = if lookData then lookData.totalPrice ~= nil else false
					v58 = itemId ~= nil
					v59 = true
				else
					v57 = if itemData2 then itemData2.lowestPrice ~= nil or itemData2.priceInRobux ~= nil else false
					v58 = itemId ~= nil

					if itemData2 then
						if itemData2.assetType == nil then
							v59 = not (itemData2.bundleType == nil)
								and itemData2.bundleType ~= "AvatarAnimations"
						else
							v59 = true
						end
					else
						v59 = false
					end
				end
			end

			if v57 and v58 and v59 then
				local join = Cryo.Dictionary.join
				local v62 = data.widgetAnalyticsInfo

				if not v62 then
					v62 = {
						itemId = itemId,
						assetType = 0,
						bundleType = 0,
						gridPositionRow = 0,
						gridPositionColumn = 0
					}

					local v63 = if itemData2 then itemData2.assetType else nil
					v62.assetType = v63
					local v64 = if itemData2 then itemData2.bundleType else nil
					v62.bundleType = v64
					v62.gridPositionRow = gridPositionRow
					v62.gridPositionColumn = gridPositionColumn
				end

				local v63 = {
					itemType = v55,
					action = 0,
					category = 0,
					subcategory = 0,
					taxonomyId = 0,
					section = 0,
					assetIds = 0,
					bundleIds = 0,
					organicAssetIds = 0,
					organicBundleIds = 0,
					organicLookType = 0,
					widgetLookType = 0,
					organicItemPrice = 0,
					widgetItemPrice = 0,
					organicTimedOption = 0,
					widgetTimedOption = 0,
					widgetAssetType = 0,
					widgetBundleType = 0
				}

				local v64 = if isSelected then unifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_DESELECTED else unifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED
				v63.action = v64

				v63.category = data.impressionsCategory
				v63.subcategory = data.impressionsSubcategory
				v63.taxonomyId = data.impressionsTaxonomyId

				local v65 = if fFlagAXEditorRecommendedItemsUnifiedImpressions then data.section else nil
				v63.section = v65

				local v66 = if data.widgetAnalyticsInfo and v54 then v54.assetIds else nil
				v63.assetIds = v66

				local v67 = if data.widgetAnalyticsInfo and v54 then v54.bundleIds else nil
				v63.bundleIds = v67

				local v68 = if data.isOrganic and v54 then v54.assetIds else nil
				v63.organicAssetIds = v68

				local v69 = if data.isOrganic and v54 then v54.bundleIds else nil
				v63.organicBundleIds = v69

				local v70 = if data.isOrganic and lookData then unifiedEventLoggingUtils.formatLookTypeAttribute(lookData.lookType) else nil
				v63.organicLookType = v70

				local v71 = if lookData and not data.isOrganic then unifiedEventLoggingUtils.formatLookTypeAttribute(lookData.lookType) else nil
				v63.widgetLookType = v71
				local v72

				if data.isOrganic then
					if lookData then
						v72 = lookData.totalPrice
					elseif itemData2 then
						v72 = itemData2.lowestPrice or itemData2.priceInRobux
					end
				end

				v63.organicItemPrice = v72
				local v73

				if data.widgetAnalyticsInfo then
					if lookData then
						v73 = lookData.totalPrice
					elseif fFlagAXSponsoredItemsWidgetUnifiedLogging and lowestPrice ~= nil then
						v73 = lowestPrice
					else
						v73 = hydratedContent.price
					end
				end

				v63.widgetItemPrice = v73

				local v74 = if data.isOrganic then getTimedOptionForItemData(itemData2) else nil
				v63.organicTimedOption = v74
				local v75 = if not data.isOrganic then getTimedOptionForItemData(itemData2) else nil
				v63.widgetTimedOption = v75

				local v76 = if not (data.isOrganic or not itemData2) then itemData2.assetType else nil
				v63.widgetAssetType = v76
				local v77 = if not (data.isOrganic or not itemData2) then itemData2.bundleType else nil
				v63.widgetBundleType = v77
				addUnifiedEventLogging(ref, join(v62, v63), {
					hasDeferredActions = true,
					isSelected = if fFlagAXMISEnableMultiShoppingUnifiedEvents then isSelected else nil,
					sessionTagName = unifiedEventLogConstants.L2_SESSION_TAG_NAME
				})
			end
		end
	end

	local widgetAnalyticsInfo2 = data.widgetAnalyticsInfo
	local hydratedContent2 = data.hydratedContent

	local impressionsCategory = data.impressionsCategory
	local impressionsSubcategory = data.impressionsSubcategory
	local impressionsTaxonomyId = data.impressionsTaxonomyId
	local v58 = if fFlagAXUnifiedImpressionsOnThumbnail then applyUnifiedEventLoggingToRef else nil
	local v60 = useCallback3(fn5, {
		widgetAnalyticsInfo2,
		hydratedContent2,
		itemId,
		v55,
		itemData2,
		gridPositionRow,
		gridPositionColumn,
		isSelected,
		impressionsCategory,
		impressionsSubcategory,
		impressionsTaxonomyId,
		v54,
		lookData,
		v58,
		if fFlagAXSponsoredItemsWidgetUnifiedLogging then lowestPrice else nil
	})

	local v62 = module24({
		onOpenItemDetailsPage = React.useCallback(function()
			if itemId and itemType then
				if itemType == itemTypeEnum.Look then
					local v62 = fFlagAXMISEnableMultiShopping
						and name ~= avatarScreen.MySharedAvatars
						and 1
						or 2

					v17(module22(v10, v15, data.widgetAnalyticsInfo, itemId, peekViewState.Full, v62))
				else
					local v64 = {
						itemId = itemId,
						itemType = itemType,
						itemSubType = module13.GetItemSubType(itemType, itemData2),
						priceInRobux = 0,
						catalogAnalytics = 0,
						avatarRoute = 0,
						navigation = 0,
						itemDetailsPeekViewRefs = 0,
						resultsListRef = 0,
						widgetInfo = 0,
						showFullWithNoPeekView = true
					}
					local v65 = if itemData2 then itemData2.priceInRobux else nil
					v64.priceInRobux = v65
					v64.catalogAnalytics = v12
					v64.avatarRoute = v16
					v64.navigation = v15
					v64.itemDetailsPeekViewRefs = data.itemDetailsPeekViewRefs
					v64.resultsListRef = data.resultsListRef
					v64.widgetInfo = data.widgetAnalyticsInfo
					v17(module17(v64))
				end
			end
		end, {
			v17,
			itemId,
			itemType,
			itemData2,
			v10,
			v15,
			data.widgetAnalyticsInfo,
			v12,
			v16,
			data.itemDetailsPeekViewRefs,
			data.resultsListRef
		})
	}, v60)

	React.useEffect(function()
		local current = ref2.current

		if current and data.impressionsId then
			current:SetAttribute(data.impressionsTag, data.impressionsId)
			local v63 = organicEventImpressionsSchema[data.impressionsSchema]

			impressionsUtil.writeItemAttributes(v63, current, data)
		end
	end, { data.impressionsId, data.impressionsTag, data.impressionsSchema })

	local cardStyle = data.cardStyle
	local tileWidth = data.tileWidth
	local thumbailAspectRatio = data.thumbailAspectRatio
	local name2 = itemData2 and itemData2.name
	local v63 = if itemData2 then itemData2.lowestPrice or itemData2.priceInRobux or nil else nil
	local priceStatus = itemData2 and itemData2.priceStatus
	local moderationStatus = nil

	if itemData2 and itemData2.timedOptions then
		for k, timedOption in itemData2.timedOptions do
			if timedOption.selected then
				v63 = timedOption.price
			end
		end
	end

	if data.itemType == itemTypeEnum.Look then
		v63 = lookData and lookData.totalPrice
		name2 = lookData and lookData.name

		if name == avatarScreen.MySharedAvatars and lookData and lookData.owned then
			moderationStatus = lookData.moderationStatus
		end
	end

	local v64 = React.useMemo(function()
		if not data.isCreatorNameVisible then
			return nil
		end

		if data.itemType == itemTypeEnum.Look then
			local v65 = lookData

			if not (v65 and v65.curator and v65.curator.name) then
				return nil
			end

			local v66 = { name = v65.curator.name, verified = 0 }
			local v67 = if v65 and v65.curator then v65.curator.hasVerifiedBadge else nil
			v66.verified = v67
			return v66
		else
			local v65 = itemData2
			local name3 = v65 and v65.creator and (v65.creator.name or v65.creatorName)

			if name3 then
				return { name = name3, verified = v65.creator.hasVerifiedBadge }
			end

			return nil
		end
	end, {
		lookData,
		itemData2,
		data.itemType,
		data.isCreatorNameVisible,
		data.creatorNameTileFooterEnabled
	})

	local timedOptionDays = if fFlagAXDurablesFooter and v27 and v27 > 0 then v28.timedOptionDays else nil

	local v65 = React.useMemo(function()
		local v66

		if data.isPriceVisible then
			if priceStatus then
				v66 = { type = "text", text = priceStatus }
			else
				v66 = v63 and {
					type = "price",
					price = v63 or 0
				} or nil
			end
		end

		if defineFastFlag and v27 then
			return {
				type = "multi",
				contents = {
					v66,
					{
						type = "timedOption",
						icon = Foundation.Enums.IconName.Clock,
						text = timedOptionDays or ""
					}
				}
			}
		end

		if fFlagAXDurablesFooter and timedOptionDays and v66 then
			return {
				type = "multi",
				contents = {
					v66,
					{
						type = "timedOption",
						icon = Foundation.Enums.IconName.Clock,
						text = timedOptionDays
					}
				}
			}
		end

		return v66
	end, { data.isPriceVisible, priceStatus, v63, timedOptionDays, v27 })

	if v8 then
		v44 = nil
	end

	local v66 = if fFlagAXShowFaeUpsell then getFaeFeatureAccessStore.useFaeFeatureAccess() else nil
	local v67

	if fFlagAXInventoryDurablesExpiredFilter then
		local itemStatusOverride = data.itemStatusOverride
		local itemType2 = data.itemType

		local statusText = v28.statusText

		if not fFlagAXShowFaeUpsell then
			v66 = nil
		end

		v67 = module29(itemStatusOverride, itemType2, moderationStatus, statusText, itemData2, v66)
	end

	local v69 = if v19.showAnimationTabs and v38 == nil then itemData2 else nil

	if fFlagAXCatalogMakeupSupport and itemType == module12.ItemType.Asset then
		v50 = v51
	elseif fFlagAXMISEnableMultiShopping then
		if itemType ~= itemTypeEnum.Look then
			v50 = v48
		end
	else
		v50 = v48
	end

	local v70

	if not v8 then
		if fFlagAXMISEnableMultiShopping then
			v70 = v28.details
		else
			v70 = if data.itemType == itemTypeEnum.Look then v28.detailsWithItemsCount else v28.details
		end
	end

	local v71 = if fFlagAXUnifiedImpressionsOnThumbnail then assignThumbnailRef or ref2 else ref2
	local v68 = {
		ref = v62,
		animationTabsItemData = v69,
		onActivated = v50,
		onOverlayButtonActivated = v44,
		overlayButtonText = v70,
		thumbnailRef = v71,
		thumbnailTag = data.impressionsTag,
		thumbnailUrl = v34,
		onThumbnailLoaded = v53,
		thumbnailRect = v32,
		autoplayPreview = v37,
		animationAutoplayPack = v38,
		autoplayPageGroup = 0,
		isAutoplayAllowed = 0,
		priceLineContent = 0,
		creator = 0,
		itemLicensingInfo = 0,
		title = 0,
		itemType = 0,
		itemInfo = 0,
		itemStatus = 0,
		headerAspectRatio = 0,
		headerSize = 0,
		isSelected = 0,
		backgroundLayers = 0,
		imageScaleType = 0
	}

	if not v37 then
		v35 = nil
	end

	v68.autoplayPageGroup = v35
	v68.isAutoplayAllowed = v36
	v68.priceLineContent = v65
	v68.creator = v64

	local v72 = if fFlagAXMarketplaceLicensingItemCards and itemData2 and not v19.showAnimationTabs then itemData2.itemLicensingInfo else nil
	v68.itemLicensingInfo = v72

	if not data.isTitleVisible then
		name2 = nil
	end

	v68.title = name2
	local v73

	if data.itemType ~= itemTypeEnum.Look then
		local tileRestrictionsMap = if itemData2 then itemData2.tileRestrictionsMap else nil

		if tileRestrictionsMap then
			v73 = tileRestrictionsMap[itemTileEnums.Restriction.Limited] and "Limited"
				or (tileRestrictionsMap[itemTileEnums.Restriction.LimitedUnique] or tileRestrictionsMap[itemTileEnums.Restriction.Collectible])
				and "Collectible"
				or nil
		end
	end

	v68.itemType = v73
	local v74 = if data.itemType ~= itemTypeEnum.Look then itemData2 and itemData2.bundleType == module12.BundleTypeIdStrings.DynamicHead and "DynamicHead" or nil else nil
	v68.itemInfo = v74

	if not fFlagAXInventoryDurablesExpiredFilter then
		if data.itemType == itemTypeEnum.Look then
			v67 = getLookStatusFromModerationStatus(moderationStatus)
		elseif v28.statusText then
			v67 = { type = "text", text = v28.statusText }
		else
			v67 = showDurableBadge(itemData2)
		end
	end

	v68.itemStatus = v67

	local v75 = if not (tileWidth and not (cardStyle and cardStyle.backgroundLayers)) then thumbailAspectRatio else nil
	v68.headerAspectRatio = v75

	local v76 = if tileWidth and not (cardStyle and cardStyle.backgroundLayers) then UDim2.fromOffset(
		tileWidth,
		tileWidth / (thumbailAspectRatio or 1)
	) else nil
	v68.headerSize = v76

	v68.isSelected = isSelected
	local v77 = if cardStyle then cardStyle.backgroundLayers else nil
	v68.backgroundLayers = v77
	v68.imageScaleType = data.imageScaleType
	return v68
end

return useCatalogItemCardViewModel
