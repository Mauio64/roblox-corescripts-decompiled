local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local parent = AvatarExperienceInspectAndBuy.Parent
local React = require(parent.React)
local useConvertedItemData = require(AvatarExperienceInspectAndBuy.Hooks.useConvertedItemData)
local useItemStatusLocalization = require(AvatarExperienceInspectAndBuy.Hooks.useItemStatusLocalization)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)
local Foundation = require(parent.Foundation)
require(AvatarExperienceInspectAndBuy.Types)
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local itemDetailsUtils = require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)
local isCollectible = itemDetailsUtils.isCollectible
local calculatePurchaseStatusForItem = itemDetailsUtils.calculatePurchaseStatusForItem
local getPriceInRobux = itemDetailsUtils.getPriceInRobux
local formatNumber = require(AvatarExperienceInspectAndBuy.Utils.formatNumber)
local useRobloxPlusUpsell = require(AvatarExperienceInspectAndBuy.Hooks.useRobloxPlusUpsell)
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXIaBPlusExclusiveUpsell = AvatarExperienceFlags.FFlagAXIaBPlusExclusiveUpsell

local function usePurchaseButtonProps(data)
	local v = useConvertedItemData(data.selectedItem)
	local priceStatus = getPriceStatus(v)
	local v2 = useItemStatusLocalization(v)
	local v3

	if FFlagAXIaBPlusExclusiveUpsell then
		v3 = useRobloxPlusUpsell(v)
	else
		v3 = nil
	end

	local purchaseButtonProps = React.useMemo(function()
		return {
			purchaseButtonText = data.purchaseButtonText,
			onPurchase = data.onBulkPurchase,
			isDisabled = data.isDisabled,
			showRobuxIcon = false,
			variant = Foundation.Enums.ButtonVariant.Emphasis
		}
	end, { data })

	local purchaseButtonProps2 = React.useMemo(function()
		if v3 then
			return {
				purchaseButtonText = v3.text,
				isDisabled = false,
				variant = Foundation.Enums.ButtonVariant.Emphasis,
				onPurchase = v3.onActivated,
				fitText = true,
				testId = "--economy-avatar-experience-button-item-details-get-roblox-plus"
			}
		end

		local v4 = priceStatus == PriceStatus.Free
			or priceStatus == PriceStatus.PurchaseFromRoblox
			or priceStatus == PriceStatus.PurchaseFromResale

		local v5 = {
			purchaseButtonText = v2[priceStatus],
			isDisabled = not v4,
			variant = 0,
			onPurchase = 0
		}
		local variant

		if v4 then
			variant = Foundation.Enums.ButtonVariant.Emphasis
		else
			variant = Foundation.Enums.ButtonVariant.Standard
		end

		v5.variant = variant

		function v5.onPurchase()
			if v then
				local collectible = isCollectible(v)
				local v6 = calculatePurchaseStatusForItem(v, priceStatus)
				data.onPromptPurchase(
					v.id,
					v.itemType,
					v6.collectibleItemId,
					v6.collectibleLowestAvailableResaleProductId,
					v6.collectibleLowestAvailableResaleItemInstanceId,
					v6.collectibleLowestResalePrice,
					collectible
				)
			end
		end

		return v5
	end, { data, priceStatus, v, v3 })

	if data.selectedItem then
		return {
			purchaseButtonProps = purchaseButtonProps2,
			priceLabel = {
				leftLabel = data.localizedStrings.total or "",
				priceInRobux = formatNumber(getPriceInRobux(v, priceStatus))
			},
			priceStatus = priceStatus
		}
	end

	return {
		purchaseButtonProps = purchaseButtonProps,
		priceLabel = {
			leftLabel = data.localizedStrings.totalItems or "",
			priceInRobux = data.formattedTotalPrice
		}
	}
end

return usePurchaseButtonProps
