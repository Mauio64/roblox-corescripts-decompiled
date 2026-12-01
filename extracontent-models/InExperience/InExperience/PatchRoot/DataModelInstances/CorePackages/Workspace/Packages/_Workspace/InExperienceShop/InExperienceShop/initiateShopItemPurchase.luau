local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local parent = InExperienceShop.Parent

local PurchasePrompt = require(parent.PurchasePrompt)
local PurchasePromptLite = require(parent.PurchasePromptLite)
local SharedFlags = require(parent.SharedFlags)

local getShopPurchasePayload = require(InExperienceShop.Utils.getShopPurchasePayload)
local FFlagCategoryLoggingInShopPurchase = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local FFlagEnableNotificationsBuyModalSurface = require(InExperienceShop.Flags.FFlagEnableNotificationsBuyModalSurface)

local FFlagEnablePurchasePayloadInExperienceShop = SharedFlags.FFlagEnablePurchasePayloadInExperienceShop
local FFlagSkipBuyDelayForExperienceShop = SharedFlags.FFlagSkipBuyDelayForExperienceShop

require(InExperienceShop.Types)

local function initiateShopItemPurchase(id: string, p, p2: string?, p3, p4)
	if tonumber(id) == nil then
		return
	end

	local v = FFlagEnableNotificationsBuyModalSurface
		and p4 == PurchasePromptLite.Enums.ProductPurchaseSurface.TopBarChip
		and "topBarChip"
		or FFlagEnableNotificationsBuyModalSurface
		and p4 == PurchasePromptLite.Enums.ProductPurchaseSurface.Tooltip
		and "tooltip"
		or nil
	local purchasePayload

	if FFlagEnablePurchasePayloadInExperienceShop then
		if not FFlagCategoryLoggingInShopPurchase then
			p3 = nil
		end

		purchasePayload = getShopPurchasePayload(p3, v)
	end

	local v2 = PurchasePrompt.initiatePurchaseForProductPayload
	local surface = nil

	if FFlagEnableNotificationsBuyModalSurface and p4 ~= nil then
		surface = p4
	elseif p2 ~= nil then
		local getShopPurchaseAnalyticsSurface = require(InExperienceShop.Analytics.getShopPurchaseAnalyticsSurface)
		surface = getShopPurchaseAnalyticsSurface(p2)
	end

	if surface ~= nil then
		local v3 = { surface = surface }

		v2 = function(p5)
			PurchasePrompt.initiatePurchaseForProductPayload(p5, v3)
		end
	end

	if p == "GamePass" then
		v2({
			id = id,
			kind = "Gamepass",
			purchasePayload = purchasePayload,
			isFromInExperienceShop = FFlagSkipBuyDelayForExperienceShop and true or nil
		})
	elseif p == "Product" then
		v2({
			id = id,
			kind = "Product",
			equipIfPurchased = false,
			purchasePayload = purchasePayload,
			isFromInExperienceShop = FFlagSkipBuyDelayForExperienceShop and true or nil
		})
	end
end

return initiateShopItemPurchase
