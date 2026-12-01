local SessionService = game:GetService("SessionService")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/Foundation")
local useTokens = Foundation.Hooks.useTokens
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/Localization")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceCommon")
local itemTypeEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceModel").Enums.ItemTypeEnum
local itemCardThumbnail = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceUIKit").ItemCardComponents.ItemCardThumbnail
local wearTimeSelectedOptionInList = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceTimedOptions").WearTimeSelectedOptionInList
local useLocalization = Localization.Hooks.useLocalization
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/React")
local useConvertedItemData = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Hooks/useConvertedItemData")
local useRobloxPlusUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Hooks/useRobloxPlusUpsell")
local getAppFeaturePolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/UniversalAppPolicy").getAppFeaturePolicies
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Types")
local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Constants")
local assetLocalizationKeys = Constants.AssetLocalizationKeys
local bundleLocalizationKeys = Constants.BundleLocalizationKeys
local priceStatusLocalizationKeys = Constants.PriceStatusLocalizationKeys
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceAnalytics")
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local unifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local unifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceNavigation").Enums.UnifiedLoggingSurface
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Enums/ViewType")
local PriceStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Enums/PriceStatus")
local retrievalStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/Http").Enum.RetrievalStatus
local getItemThumbnailUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Utils/getItemThumbnailUrl")
local getCatalogCardItemType = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Utils/getCatalogCardItemType")
local getPriceLineContent = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Utils/getPriceLineContent")
local getPriceInRobux = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Utils/itemDetailsUtils").getPriceInRobux
local getPriceStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Utils/getPriceStatus")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/Cryo")
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/SignalsReact").useSignalState
local useItemSelectionStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Contexts/ItemSelectionStoreContext").useItemSelectionStore

local fFlagAXMarketplaceLicensingItemCards = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceFlags").FFlagAXMarketplaceLicensingItemCards
local fFlagAXIaBPlusExclusiveUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceFlags").FFlagAXIaBPlusExclusiveUpsell

local catalogItemCardStatusIconTypeEnum = AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCardStatusIconTypeEnum

return function(p2, layoutOrder, p3, callback, p4)
	local v5 = useTokens()
	local v6, v7 = useConvertedItemData(p2)
	local v8

	if p2.itemType == itemTypeEnum.Bundle then
		v8 = bundleLocalizationKeys
	else
		v8 = assetLocalizationKeys
	end

	local v9 = useLocalization((Cryo.Dictionary.join(
		v8,
		priceStatusLocalizationKeys,
		fFlagAXIaBPlusExclusiveUpsell and {
			exclusiveWithPlus = "Feature.Avatar.BackgroundGeneration.Label.ExclusiveWithPlus"
		} or {}
	)))

	local v10 = if fFlagAXIaBPlusExclusiveUpsell then useRobloxPlusUpsell(v6) else nil

	local v11 = useItemSelectionStore()
	local v12 = useSignalState(v11.getItemData(p2.id))

	local v13 = React.useMemo(function(): boolean
		return getPriceStatus(v6) == PriceStatus.Owned
	end, { v6 })

	React.useEffect(function()
		if not (v6 and v6.timedOptions) then
			return
		end

		local v14 = getPriceInRobux(v6, getPriceStatus(v6)) or 0
		local clone = table.clone(v6.timedOptions)
		table.insert(clone, { days = 0, price = v14, selected = true })

		v11.setItemData(p2.id, { timedOptions = clone })
	end, { v6, p2.id, v11 })

	local v14 = React.useCallback(function(p5, p6)
		if not (v12 and v12.timedOptions) then
			return
		end

		local v15 = {}

		for k, timedOption in v12.timedOptions do
			local v16 = {
				days = timedOption.days,
				price = timedOption.price,
				selected = timedOption.price == p5 and (p6 == nil or timedOption.days == p6)
			}
			table.insert(v15, v16)
		end

		v11.setItemData(p2.id, { timedOptions = v15 })
	end, { p2.id, v12, v11 })

	local timedOptions = v12 and v12.timedOptions or nil

	local v15 = React.useMemo(function()
		if not timedOptions then
			return nil
		end

		for k, timedOption in timedOptions do
			if timedOption.selected then
				return timedOption.price
			end
		end

		return nil
	end, { timedOptions })

	if not v6 then
		return {}
	end

	local v16 = getItemThumbnailUrl(p2)
	local v17 = v9[v6.itemSubType]
	local v18 = getCatalogCardItemType(v6.itemRestrictions)
	local v19 = v6.timedOptions
		and not v13
		and { type = "icon", iconType = catalogItemCardStatusIconTypeEnum.Durable }
		or nil
	local v20

	if
		fFlagAXIaBPlusExclusiveUpsell
		and v7 == retrievalStatus.Done
		and v6.isPlusExclusive
		and not (v13 or getAppFeaturePolicies().getDisableBlackbirdEntrypoints())
	then
		v20 = {
			{
				type = "text",
				text = v9.exclusiveWithPlus,
				icon = Foundation.Enums.IconName.RobloxPlus
			}
		}
	elseif v7 == retrievalStatus.Done then
		v20 = getPriceLineContent(v6, v5, v9)
	end

	local v21

	if v10 then
		v21 = React.createElement(Foundation.Button, {
			testId = `--economy-avatar-experience-button-item-row-get-roblox-plus-{p3}-{p2.itemType}-{p2.id}`,
			text = v10.text,
			size = Foundation.Enums.InputSize.Small,
			variant = Foundation.Enums.ButtonVariant.Standard,
			onActivated = v10.onActivated
		})
	end

	local v22 = v6.creator and {
		name = v6.creator.creatorName or "",
		verified = v6.creator.creatorHasVerifiedBadge
	} or nil

	local ref = React.useRef(nil)
	React.useEffect(function()
		addUnifiedEventLogging(ref, {
			action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			surface = unifiedLoggingSurface.IN_EXPERIENCE_INSPECT_BUY,
			elementName = "CLICK_INSPECTBUY_ITEM_" .. p2.id
		}, {
			sessionTagName = SessionService:GetSessionTag("level2a")
		})
	end, { p2.id })

	local v23 = React.useCallback(function()
		callback(p2)
	end, { callback, p2 })

	local v24 = {
		title = v6.name,
		presentationSlot = React.createElement(itemCardThumbnail, { url = v16 }),
		itemSubType = v17,
		itemType = v18,
		creator = v22,
		itemLicensingInfo = 0,
		priceLineContent = 0,
		LayoutOrder = 0,
		Size = 0,
		headerSize = 0,
		footerAutomaticSize = 0,
		AutomaticSize = 0,
		onActivated = 0,
		ref = 0,
		itemStatus = 0,
		isOwned = 0,
		timedOptions = 0,
		onTimedOptionPriceChanged = 0,
		selectedTimedOptionPrice = 0,
		wearTimeSelectedOptionInList = 0,
		actionButton = 0
	}

	local v25 = if fFlagAXMarketplaceLicensingItemCards then v6.itemLicensingInfo else nil
	v24.itemLicensingInfo = v25
	v24.priceLineContent = v20
	v24.LayoutOrder = layoutOrder
	v24.Size = UDim2.fromOffset(p4, 0)
	v24.headerSize = UDim2.fromOffset(p4, p4)
	v24.footerAutomaticSize = Enum.AutomaticSize.XY
	v24.AutomaticSize = Enum.AutomaticSize.XY
	v24.onActivated = v23
	v24.ref = ref
	v24.itemStatus = v19
	v24.isOwned = v13
	v24.timedOptions = timedOptions
	v24.onTimedOptionPriceChanged = v14
	v24.selectedTimedOptionPrice = v15
	v24.wearTimeSelectedOptionInList = wearTimeSelectedOptionInList
	v24.actionButton = v21
	return v24
end
