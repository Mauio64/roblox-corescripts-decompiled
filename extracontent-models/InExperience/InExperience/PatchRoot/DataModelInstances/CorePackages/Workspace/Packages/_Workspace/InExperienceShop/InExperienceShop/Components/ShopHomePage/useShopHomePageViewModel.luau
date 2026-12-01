local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local parent = InExperienceShop.Parent

local React = require(parent.React)
local AppCommonLib = require(parent.AppCommonLib)
local Signal = AppCommonLib.Signal

local CategorySection = require(InExperienceShop.Components.CategorySection)
local FFlagEnableCategoryLoggingInShop = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local FFlagEnableShopRobuxBuyTelemetry = require(InExperienceShop.Flags.FFlagEnableShopRobuxBuyTelemetry)
require(InExperienceShop.Types)

require(script.Parent.ShopHomePageView)

local function useShopHomePageViewModel(data)
	local itemsPerRow = data.itemsPerRow
	local scrollImpressionsSignal = React.useMemo(function()
		return Signal.new()
	end, {})

	local onScroll = React.useCallback(function(_)
		if scrollImpressionsSignal then
			scrollImpressionsSignal:fire()
		end
	end, { scrollImpressionsSignal })

	local renderItem = React.useCallback(function(p)
		local item = p.item
		local createElement = React.createElement
		local v = {
			sectionId = item.id,
			categoryType = 0,
			stableCategoryId = 0,
			categoryGroup = 0,
			categoryName = 0,
			title = 0,
			items = 0,
			robuxPackages = 0,
			featuredRobuxPackage = 0,
			paymentSessionId = 0,
			bonusJwt = 0,
			itemsPerRow = 0,
			onCategoryActivated = 0,
			onItemActivated = 0,
			isPageVisible = 0,
			scrollImpressionsSignal = 0,
			LayoutOrder = 0
		}
		local categoryType

		if FFlagEnableCategoryLoggingInShop or FFlagEnableShopRobuxBuyTelemetry then
			categoryType = item.categoryType
		end

		v.categoryType = categoryType
		local stableCategoryId

		if FFlagEnableCategoryLoggingInShop then
			stableCategoryId = item.stableCategoryId
		end

		v.stableCategoryId = stableCategoryId
		local categoryGroup

		if FFlagEnableCategoryLoggingInShop then
			categoryGroup = item.categoryGroup
		end

		v.categoryGroup = categoryGroup
		local categoryName

		if FFlagEnableCategoryLoggingInShop then
			categoryName = item.name
		end

		v.categoryName = categoryName
		v.title = item.name
		v.items = item.items
		v.robuxPackages = item.robuxPackages
		v.featuredRobuxPackage = item.featuredRobuxPackage
		v.paymentSessionId = item.paymentSessionId
		v.bonusJwt = item.bonusJwt
		v.itemsPerRow = itemsPerRow
		v.onCategoryActivated = data.onCategoryActivated
		v.onItemActivated = data.onItemActivated
		v.isPageVisible = data.Visible ~= false
		v.scrollImpressionsSignal = scrollImpressionsSignal
		v.LayoutOrder = p.index
		return createElement(CategorySection, v)
	end, {
		itemsPerRow,
		data.onCategoryActivated,
		data.onItemActivated,
		data.Visible,
		scrollImpressionsSignal
	})

	local keyExtractor = React.useCallback(function(p)
		return p.id
	end, {})

	return {
		data = data.sections,
		renderItem = renderItem,
		keyExtractor = keyExtractor,
		LayoutOrder = data.LayoutOrder,
		Visible = data.Visible,
		onScroll = onScroll
	}
end

return useShopHomePageViewModel
