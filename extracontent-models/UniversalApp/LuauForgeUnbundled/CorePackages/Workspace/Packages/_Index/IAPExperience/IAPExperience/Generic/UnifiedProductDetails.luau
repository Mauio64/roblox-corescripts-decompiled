local formatNumber = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Utility/formatNumber")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/React")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/Foundation")
local useTokens = Foundation.Hooks.useTokens
local text = Foundation.Text
local image = Foundation.Image
local view = Foundation.View
local skeleton = Foundation.Skeleton
local radius = Foundation.Enums.Radius

local VirtualItemBadgeType = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Enums/VirtualItemBadgeType")

local ModelViewport = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Generic/ModelViewport")
local YellowBadge = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Generic/YellowBadge")

local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/Localization").Hooks.useLocalization

local useRobuxText = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Generic/Hooks/useRobuxText")

local fFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/SharedFlags").FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local fFlagUnifiedPurchaseAddSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/SharedFlags").FFlagUnifiedPurchaseAddSkeleton

local fFlagEnableUnifiedPurchaseFlowForDevSubs = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/SharedFlags").FFlagEnableUnifiedPurchaseFlowForDevSubs

local getFFlagDiscountInfoForSubscriptionPurchaseModalLua = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/SharedFlags").GetFFlagDiscountInfoForSubscriptionPurchaseModalLua

local fFlagLuaAppsEnablePromptVIPServerPurchase = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/SharedFlags").FFlagLuaAppsEnablePromptVIPServerPurchase
local fFlagLuaAppAddTestIdsForArrow = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/SharedFlags").FFlagLuaAppAddTestIdsForArrow
local v5 = fFlagLuaAppAddTestIdsForArrow and "--iap-product-details-name" or nil
local v6 = fFlagLuaAppAddTestIdsForArrow and "--iap-product-details-price" or nil
local v7 = fFlagLuaAppAddTestIdsForArrow and "--iap-product-details-icon" or nil
local default = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/LoggingProtocol").default
local virtualItemBadgeShownCounter = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Generic/Events/VirtualItemBadgeCounter").VirtualItemBadgeShownCounter

local function withMaxLength(value)
	if #value > 50 then
		return value:sub(1, 50) .. "..."
	end

	return value
end

require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/ProductPurchase/PricingTypes")

return function(props)
	local fFlagDiscountInfoForSubscriptionPurchaseModalLua = getFFlagDiscountInfoForSubscriptionPurchaseModalLua()
	local itemPrice = props.itemPrice
	local v8 = if itemPrice then itemPrice.priceInRobux else props.itemRobuxCost

	local v9 = useLocalization({
		Popular = "IAPExperience.RobuxUpsell.Text.PopularItem"
	})

	local priceSuffix = props.priceSuffix

	local v10 = useTokens()
	local v11 = props.isPortrait and 128 or 72

	local v12 = if fFlagUnifiedPurchaseFlowMarketplaceUIImprovements then useRobuxText(v8) else nil

	local v14 = if itemPrice then itemPrice.basePriceInRobux else props.itemRobuxCost
	local v15 = useRobuxText(v14)
	local v16 = itemPrice and itemPrice.basePriceInRobux > itemPrice.priceInRobux
	local v17

	if fFlagLuaAppsEnablePromptVIPServerPurchase and props.includePriceSuffixOnOriginal ~= nil then
		v17 = props.includePriceSuffixOnOriginal
	else
		v17 = fFlagDiscountInfoForSubscriptionPurchaseModalLua
	end

	if props.isCompact then
		v11 *= 0.7
	end

	local v18

	if props.model == nil then
		if fFlagUnifiedPurchaseAddSkeleton and props.itemIcon == nil and props.isLoading then
			v18 = React.createElement(skeleton, {
				LayoutOrder = 1,
				Size = UDim2.fromOffset(v11, v11),
				radius = radius.Circle
			})
		else
			local createElement = React.createElement
			local v20 = {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 5, 0, 5),
				Size = UDim2.new(0, v11, 0, v11),
				ScaleType = Enum.ScaleType.Stretch,
				Image = not props.itemIcon and "icons/status/imageunavailable" or props.itemIcon,
				testId = v7,
				imageStyle = 0
			}

			local v22 = if not props.itemIcon then v10.Color.Content.Default.Transparency else nil
			v20.imageStyle = { Transparency = v22 }
			v18 = createElement(image, v20)
		end
	else
		v18 = React.createElement(ModelViewport, {
			model = props.model,
			Position = UDim2.fromOffset(5, 5),
			Size = UDim2.fromOffset(v11, v11)
		})
	end

	local v19

	if props.badgeType and props.badgeType == VirtualItemBadgeType.Popular then
		v19 = React.createElement(YellowBadge, {
			LayoutOrder = 3,
			Text = v9.Popular,
			Icon = "icons/menu/fire_fill"
		})
	else
		v19 = nil
	end

	React.useEffect(function()
		if not v19 then
			return
		end

		default:logRobloxTelemetryCounter(virtualItemBadgeShownCounter, 1, {
			badgeType = props.badgeType
		})
	end, {})
	local v20 = props.isCompact
		and "auto-xy text-align-x-left text-wrap text-title-small content-emphasis"
		or "auto-xy text-align-x-left text-wrap text-title-medium content-emphasis"

	local v21 = props.isCompact
		and "auto-xy text-align-x-left text-wrap text-title-small content-emphasis"
		or "auto-xy text-align-x-left text-wrap text-title-medium content-emphasis"

	local createElement = React.createElement
	local v23 = {
		LayoutOrder = props.layoutOrder,
		Size = UDim2.new(1, 0, 0, 0),
		tag = "auto-y row gap-small align-y-center align-x-left"
	}

	local createElement2 = React.createElement
	local v26 = {
		LayoutOrder = 2,
		Size = UDim2.new(1, -v11 - 6, 0, 0),
		tag = "col auto-y gap-small"
	}
	local v28

	if fFlagUnifiedPurchaseAddSkeleton and props.isLoading and props.itemName == nil then
		v28 = React.createElement(skeleton, {
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 0.3),
			radius = radius.Circle,
			tag = "position-bottom-center"
		})
	else
		local createElement3 = React.createElement
		local v30 = {
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 0),
			Text = 0,
			tag = 0,
			testId = 0
		}
		local v31 = props.itemName

		if #v31 > 50 then
			v31 = v31:sub(1, 50) .. "..."
		end

		v30.Text = v31
		v30.tag = v20
		v30.testId = v5
		v28 = createElement3(text, v30)
	end

	local v27 = { ItemName = v28, ItemSubtitle = props.subtitleView, ItemDetails = 0 }
	local v29

	if fFlagUnifiedPurchaseAddSkeleton and props.isLoading and v8 == nil then
		v29 = React.createElement(skeleton, {
			LayoutOrder = props.subtitleView and 3 or 2,
			Size = UDim2.fromScale(0.4, 0.3),
			radius = radius.Circle
		})
	else
		local createElement3 = React.createElement
		local v31 = {
			LayoutOrder = props.subtitleView and 3 or 2,
			tag = props.isPortrait and "auto-xy col gap-small align-y-center" or fFlagDiscountInfoForSubscriptionPurchaseModalLua and v16 and "row align-y-center gap-small auto-xy clip" or "auto-xy row gap-small align-y-center"
		}
		local v33

		if fFlagLuaAppsEnablePromptVIPServerPurchase and props.priceText then
			v33 = React.createElement(text, {
				LayoutOrder = 1,
				Text = props.priceText,
				tag = v21,
				RichText = true,
				testId = v6
			})
		elseif v8 then
			if fFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
				v33 = React.createElement(text, {
					LayoutOrder = 1,
					Text = v12 .. ((not priceSuffix or priceSuffix == "") and "" or "" .. priceSuffix),
					tag = v21,
					RichText = true,
					testId = v6
				})
			else
				v33 = React.createElement(text, {
					LayoutOrder = 1,
					Text = utf8.char(57346) .. " " .. formatNumber(LocalizationService.RobloxLocaleId, v8) .. ((not priceSuffix or priceSuffix == "") and "" or "" .. priceSuffix),
					tag = "auto-xy text-align-x-left text-wrap text-title-medium content-emphasis",
					testId = v6
				})
			end
		elseif fFlagEnableUnifiedPurchaseFlowForDevSubs and props.itemDisplayPrice then
			v33 = React.createElement(text, {
				LayoutOrder = 1,
				Text = props.itemDisplayPrice .. ((not priceSuffix or priceSuffix == "") and "" or "" .. priceSuffix),
				tag = v21,
				testId = v6
			})
		end

		local v34 = if v16 and v15 then React.createElement(text, {
			LayoutOrder = 2,
			Text = "<s>" .. v15 .. ((not v17 or not priceSuffix or priceSuffix == "") and "" or priceSuffix) .. "</s>",
			tag = "auto-xy text-align-x-left text-wrap text-body-small content-default",
			RichText = true
		}) else nil
		v29 = createElement3(view, v31, {
			ItemCost = v33,
			OriginalPrice = v34,
			ItemBadge = v19
		})
	end

	v27.ItemDetails = v29
	return createElement(view, v23, {
		ItemIcon = v18,
		ItemDetailsFrame = createElement2(view, v26, v27)
	})
end
