local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local Service = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableSideSheetRobuxWidget = require(Chrome.Flags.FFlagEnableSideSheetRobuxWidget)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagHideHeaderForBuyRobuxInExperienceShop = SharedFlags.FFlagHideHeaderForBuyRobuxInExperienceShop
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior

local function isShopWindowOpen(): boolean -- 2 equivalent calls inferred from this helper
	return Service:integrations()[Constants.IN_EXPERIENCE_SHOP_ID] ~= nil
		and Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) == true
end

local function openShop()
	if Service:isIntegrationValid(Constants.IN_EXPERIENCE_SHOP_ID) or FFlagHideHeaderForBuyRobuxInExperienceShop then
		if FFlagHideHeaderForBuyRobuxInExperienceShop then
			InExperienceShop.setOpenedFromBuyRobux(true)
		end

		local v

		if FFlagKeepSideSheetOpenBesideMenu then
			v = isShopWindowOpen() -- inferred equivalent call
		else
			v = Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
		end

		if not v then
			InExperienceShop.requestOpenToRobuxTab()
		end

		if FFlagLogFreeTrialDotAndMenuItemClick then
			local trialIndicatorShopOpen = require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen)
			trialIndicatorShopOpen.beginOutsideTrialIndicator()
		end

		Service:activate(Constants.IN_EXPERIENCE_SHOP_ID)

		if FFlagLogFreeTrialDotAndMenuItemClick then
			local trialIndicatorShopOpen = require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen)
			trialIndicatorShopOpen.finishOutsideTrialIndicator()
		end

		if not FFlagKeepSideSheetOpenBesideMenu then
			return nil
		end

		return isShopWindowOpen() -- inferred equivalent call
	else
		return if FFlagKeepSideSheetOpenBesideMenu then false else nil
	end
end

local function RobuxWidgetIntegration(props)
	local createElement = React.createElement
	local robuxWidget = InExperienceSideSheet.RobuxWidget
	local v = {
		layoutOrder = props.layoutOrder,
		placement = props.placement,
		sideSheetOpenBehavior = 0,
		onBuyActivated = 0,
		firstIntegrationToFocusCallback = 0
	}
	local sideSheetOpenBehavior

	if FFlagKeepSideSheetOpenBesideMenu then
		sideSheetOpenBehavior = props.sideSheetOpenBehavior
	end

	v.sideSheetOpenBehavior = sideSheetOpenBehavior
	v.onBuyActivated = openShop
	v.firstIntegrationToFocusCallback = props.firstIntegrationToFocusCallback
	return createElement(robuxWidget, v)
end

local v

if FFlagEnableSideSheetRobuxWidget and isSideSheetEnabled then
	local v2 = {
		id = "RobuxWidget",
		label = "Feature.Catalog.Label.BuyRobux",
		activated = function() end,
		initialAvailability = Service.AvailabilitySignal.Available,
		sideSheetPlacement = Chrome2.Enums.SideSheetPlacement.ScrollableContentTop,
		sideSheetOpenBehavior = 0,
		components = 0
	}
	local sideSheetOpenBehavior

	if FFlagKeepSideSheetOpenBesideMenu then
		sideSheetOpenBehavior = SideSheetOpenBehavior.WindowBesideSheet
	end

	v2.sideSheetOpenBehavior = sideSheetOpenBehavior

	v2.components = { Widget = RobuxWidgetIntegration }
	v = Service:register(v2)
end

return v or {}
