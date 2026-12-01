local IAPExperience = script:FindFirstAncestor("IAPExperience")
local parent = IAPExperience.Parent

local React = require(parent.React)

local Foundation = require(parent.Foundation)
local View = Foundation.View

local UnifiedProductDetails = require(IAPExperience.Generic.UnifiedProductDetails)
local PriceSummaryV2 = require(IAPExperience.Generic.PriceSummaryV2)
local DiscountSummary = require(IAPExperience.Generic.DiscountSummary)
local multiItemPriceShowsDiscountAccordion = require(IAPExperience.Generic.multiItemPriceShowsDiscountAccordion)

local ManageRecommendationsMenuView = require(IAPExperience.Generic.ManageRecommendationsMenu.ManageRecommendationsMenuView)

local UnifiedPurchaseModalTypeEnum = require(IAPExperience.Enums.UnifiedPurchaseModalTypeEnum)
require(IAPExperience.ProductPurchase.PricingTypes)
require(IAPExperience.Enums.VirtualItemBadgeType)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlags.FFlagLuaAppsEnablePromptVIPServerPurchase

local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)

local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)

local function itemPriceHasDiscountBreakdown(itemPrice): boolean -- 1 equivalent call inferred from this helper
	if not itemPrice then
		return false
	end

	local basePriceInRobux = itemPrice.basePriceInRobux
	local priceInRobux = itemPrice.priceInRobux

	return typeof(basePriceInRobux) == "number" and typeof(priceInRobux) == "number" and priceInRobux < basePriceInRobux
end

local function withManageRecommendationsMenu(element, manageRecommendationsMenu, layoutOrder: number?)
	if manageRecommendationsMenu then
		return React.createElement(View, { tag = "size-full-0 auto-y", LayoutOrder = layoutOrder }, {
			Details = React.createElement(View, { tag = "size-full-0 auto-y padding-right-xxlarge" }, {
				Details = element
			}),
			ManageRecommendationsMenu = React.createElement(
				View,
				{ tag = "position-top-right anchor-top-right auto-xy", ZIndex = 2 },
				{
					Menu = React.createElement(ManageRecommendationsMenuView, manageRecommendationsMenu)
				}
			)
		})
	end

	return element
end

local function ProductDetailsContainer(props)
	local itemPrice = props.product and props.product.itemPrice
	local v = itemPriceHasDiscountBreakdown(itemPrice) -- inferred equivalent call
	local v2 = multiItemPriceShowsDiscountAccordion(itemPrice)
	local udim = UDim2.new(1, 0, 0, 100)

	if props.purchaseModalType == UnifiedPurchaseModalTypeEnum.MultiItem then
		if multiItemPriceShowsDiscountAccordion(itemPrice) then
			local createElement = React.createElement
			local details

			if not props.hideProductDetails then
				local createElement2 = React.createElement
				local v3 = {
					layoutOrder = 1,
					isPortrait = false,
					isCompact = props.isCompact,
					itemIcon = props.product.itemIcon,
					itemName = props.product.itemName,
					itemRobuxCost = itemPrice.priceInRobux,
					itemPrice = itemPrice,
					model = props.product.model,
					subtitleView = props.subtitleView,
					itemDisplayPrice = props.product.itemDisplayPrice,
					isLoading = props.isLoading,
					priceSuffix = props.priceSuffix,
					includePriceSuffixOnOriginal = 0,
					priceText = 0
				}
				local includePriceSuffixOnOriginal

				if FFlagLuaAppsEnablePromptVIPServerPurchase then
					includePriceSuffixOnOriginal = props.includePriceSuffixOnOriginal
				end

				v3.includePriceSuffixOnOriginal = includePriceSuffixOnOriginal
				local priceText

				if FFlagLuaAppsEnablePromptVIPServerPurchase then
					priceText = props.priceText
				end

				v3.priceText = priceText
				details = createElement2(UnifiedProductDetails, v3)
			end

			local element = createElement(
				View,
				{ tag = "col align-x-center align-y-top gap-medium size-full-0 auto-y" },
				{
					Details = details,
					DiscountSummary = React.createElement(View, {
						tag = "size-full-0 auto-y padding-xxsmall",
						LayoutOrder = 2,
						Visible = not props.hideDiscountSummary
					}, {
						Discount = React.createElement(DiscountSummary, {
							itemPrice = itemPrice,
							savingsSummary = props.savingsSummary
						})
					})
				}
			)

			if
				FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
				or FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint
			then
				return (withManageRecommendationsMenu(element, props.manageRecommendationsMenu))
			end

			return element
		elseif v then
			local element = React.createElement(
				View,
				{ tag = "col align-x-center align-y-top size-full-0", Size = udim },
				{
					Summary = React.createElement(PriceSummaryV2, {
						amount = props.product.itemRobuxCost,
						itemPrice = itemPrice,
						subtotalItemCount = props.subtotalItemCount
					})
				}
			)

			if
				FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
				or FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint
			then
				return (withManageRecommendationsMenu(element, props.manageRecommendationsMenu))
			end

			return element
		else
			local element = React.createElement(PriceSummaryV2, {
				amount = props.product.itemRobuxCost,
				itemPrice = itemPrice,
				subtotalItemCount = props.subtotalItemCount
			})

			if
				FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
				or FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint
			then
				return (withManageRecommendationsMenu(element, props.manageRecommendationsMenu))
			end

			return element
		end
	else
		local discountSummary

		if itemPrice and v2 then
			discountSummary = React.createElement(View, {
				tag = "size-full-0 auto-y padding-xxsmall",
				LayoutOrder = 2,
				Visible = not props.hideDiscountSummary
			}, {
				Discount = React.createElement(DiscountSummary, {
					itemPrice = itemPrice,
					savingsSummary = props.savingsSummary
				})
			})
		end

		if not v then
			discountSummary = nil
		end

		local createElement = React.createElement
		local v3 = {
			layoutOrder = 1,
			isPortrait = false,
			isCompact = props.isCompact,
			itemIcon = props.product.itemIcon,
			itemName = props.product.itemName,
			itemRobuxCost = props.product.itemRobuxCost,
			itemPrice = itemPrice,
			model = props.product.model,
			subtitleView = props.subtitleView,
			itemDisplayPrice = props.product.itemDisplayPrice,
			isLoading = props.isLoading,
			priceSuffix = props.priceSuffix,
			includePriceSuffixOnOriginal = 0,
			priceText = 0
		}
		local includePriceSuffixOnOriginal

		if FFlagLuaAppsEnablePromptVIPServerPurchase then
			includePriceSuffixOnOriginal = props.includePriceSuffixOnOriginal
		end

		v3.includePriceSuffixOnOriginal = includePriceSuffixOnOriginal
		local priceText

		if FFlagLuaAppsEnablePromptVIPServerPurchase then
			priceText = props.priceText
		end

		v3.priceText = priceText
		local element = createElement(UnifiedProductDetails, v3)

		local createElement2 = React.createElement

		if not v2 then
			udim = nil
		end

		if FFlagPurchasePromptVLOPUpsellSettingsEntryPoint or FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
			element = withManageRecommendationsMenu(element, props.manageRecommendationsMenu, 1)
		end

		return createElement2(
			View,
			{ tag = "col align-x-center align-y-top gap-medium size-full-0 auto-y", Size = udim },
			{ Details = element, DiscountSummary = discountSummary }
		)
	end
end

return ProductDetailsContainer
