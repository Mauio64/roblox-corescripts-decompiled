local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local Service = require(Chrome.Service)
local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local initializeShopMenuController = require(Chrome.Integrations.InExperienceShop.initializeShopMenuController)
local ShopChromeWrapper = require(Chrome.Integrations.InExperienceShop.ShopChromeWrapper)
local ShopWindowLayout = require(Chrome.Integrations.InExperienceShop.ShopWindowLayout)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local MappedSignal = ChromeUtils.MappedSignal
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local FFlagEnableFreeTrialBlueDot = InExperienceShop.FFlagEnableFreeTrialBlueDot
local FFlagEnableShopPrefetch = InExperienceShop.FFlagEnableShopPrefetch
local FFlagHideShopMenuOnFailure = InExperienceShop.FFlagHideShopMenuOnFailure
local FFlagCenterInExperienceShopWindow = InExperienceShop.FFlagCenterInExperienceShopWindow
local FFlagFixInExperienceShopCursorLock = InExperienceShop.FFlagFixInExperienceShopCursorLock
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableMenuTrailingBadge = SharedFlags.FFlagEnableMenuTrailingBadge
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagShowOfferBadge = SharedFlags.FFlagShowOfferBadge
local FFlagExperienceShopNewIconography = InExperienceShop.FFlagExperienceShopNewIconography

local FFlagEnableAnyFreeTrialToolTip = require(CorePackages.Workspace.Packages.InExperienceShop.FFlagEnableAnyFreeTrialToolTip)
local FFlagEnableFreeTrialShopMenuBadge = InExperienceShop.FFlagEnableFreeTrialShopMenuBadge
local FFlagMenuBadgePreferFreeTrialOverOffer = InExperienceShop.FFlagMenuBadgePreferFreeTrialOverOffer

local engineFeature = game:GetEngineFeature("ShopCoreGuiToggleSupported")
local engineFeature2 = game:GetEngineFeature("EnableOpenShopSignal")

local isActivated = MappedSignal.new(Service:onIntegrationStatusChanged(), function()
	return Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
end)

local MAX_WINDOW_WIDTH = ShopWindowLayout.MAX_WINDOW_WIDTH
local MAX_WINDOW_HEIGHT = ShopWindowLayout.MAX_WINDOW_HEIGHT

local windowSize = WindowSizeSignal.new(MAX_WINDOW_WIDTH, MAX_WINDOW_HEIGHT, false, true)

local defineFastString = game:DefineFastString(
	"InExperienceShopNewBadgeStorageKey",
	"InExperienceShopNewBadgeStorageKey"
)

local defineFastInt = game:DefineFastInt("NewBadgeDismissalMaxCountInExperienceShop", 5)
local v = game:DefineFastFlag("EnableNewBadgeInExperienceShop", false) and FFlagEnableMenuTrailingBadge

local dismiss = nil
local v2 = nil
local v3 = nil
local reportActivated = nil
local v4, customText

if FFlagShowOfferBadge then
	local InExperienceOffers = require(CorePackages.Workspace.Packages.InExperienceOffers)

	v4 = InExperienceOffers.Utils.createOfferBadgeTextSignal(InExperienceOffers.FeatureKeys.RobloxShop)
	customText = v4
else
	v4 = nil
end

if FFlagEnableFreeTrialShopMenuBadge then
	local submitFreeTrialMenuBadge = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialMenuBadge)
	local v5 = submitFreeTrialMenuBadge()

	v2 = v5
	v3 = v4
	reportActivated = submitFreeTrialMenuBadge.reportActivated

	customText = FFlagMenuBadgePreferFreeTrialOverOffer and v4 ~= nil and function(p)
		local v6 = v5(p)

		if v6 == nil then
			return v4(p)
		end

		return v6
	end or v4 ~= nil and function(p)
		local v6 = v4(p)

		if v6 == nil then
			return v5(p)
		end

		return v6
	end or v5

	dismiss = submitFreeTrialMenuBadge.dismiss

	local v6 = false
	local function reportTrialBadgeSeen()
		if
			v6
			or v5(false) == nil
			or not FFlagMenuBadgePreferFreeTrialOverOffer and v4 ~= nil and v4(false) ~= nil
			or not Service:withinCurrentSubmenu(Constants.IN_EXPERIENCE_SHOP_ID)
		then
			return
		end

		v6 = true
		submitFreeTrialMenuBadge.reportMounted()
		submitFreeTrialMenuBadge.reportViewed()
	end

	Service:currentSubMenu():connect(function()
		if Service:withinCurrentSubmenu(Constants.IN_EXPERIENCE_SHOP_ID) then
			reportTrialBadgeSeen()
		else
			v6 = false
		end
	end)

	Signals.createEffect(function(p)
		v5(p)

		if not FFlagMenuBadgePreferFreeTrialOverOffer then
			local v7 = v4

			if v7 ~= nil then
				v7(p)
			end
		end

		reportTrialBadgeSeen()
	end)
end

local menuTrailingBadgeConfig = (v or customText ~= nil) and {
	localStorageKey = defineFastString,
	maxViewCount = not v and 0 or defineFastInt,
	customText = customText
} or nil
local v5

if engineFeature then
	v5 = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All)
		or StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.ExperienceShop)
else
	v5 = false
end

local v6 = true

local function getInitialAvailability() -- 1 equivalent call inferred from this helper
	if v5 and not FFlagHideShopMenuOnFailure then
		return Service.AvailabilitySignal.Available
	end

	v6 = false
	return Service.AvailabilitySignal.Unavailable
end

local function toggleShopWindow() -- 2 equivalent calls inferred from this helper
	if FFlagCenterInExperienceShopWindow then
		ShopWindowLayout.toggleInExperienceShopWindow()
	else
		Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
	end
end

local function isTrialMenuBadgeVisible(): boolean -- 1 equivalent call inferred from this helper
	if
		v2 == nil
		or v2(false) == nil
		or not FFlagMenuBadgePreferFreeTrialOverOffer and v3 ~= nil and v3(false) ~= nil
	then
		return false
	end

	return true
end

local function reportShopOpenedFromMenuRow()
	if isTrialMenuBadgeVisible() then -- inferred equivalent call
		local v7 = reportActivated

		if v7 ~= nil then
			v7()
		end
	else
		if not FFlagEnableFreeTrialBlueDot then
			return
		end

		local submitFreeTrialBlueDot = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialBlueDot)

		if submitFreeTrialBlueDot.isHamburgerBlueDotShowing(false) then
			submitFreeTrialBlueDot.reportActivated()
		end
	end
end

local function dismissTrialBadgeIfShopIsClosed() -- 2 equivalent calls inferred from this helper
	if dismiss ~= nil and not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
		dismiss()
	end
end

local v7 = {
	initialAvailability = getInitialAvailability(), -- inferred equivalent call
	id = Constants.IN_EXPERIENCE_SHOP_ID,
	sideSheetPlacement = SideSheetPlacement.AboveFold,
	sideSheetOpenBehavior = 0,
	label = "Feature.Avatar.Action.Shop",
	cachePosition = true,
	draggable = true,
	windowSize = 0,
	startingWindowPosition = 0,
	activated = 0,
	menuTrailingBadgeConfig = 0,
	isActivated = 0,
	components = 0
}
local sideSheetOpenBehavior

if FFlagKeepSideSheetOpenBesideMenu then
	sideSheetOpenBehavior = SideSheetOpenBehavior.WindowBesideSheet
end

v7.sideSheetOpenBehavior = sideSheetOpenBehavior

v7.windowSize = windowSize
v7.startingWindowPosition = ShopWindowLayout.getStartingWindowPosition()
function v7.activated(_)
	if FFlagLogFreeTrialDotAndMenuItemClick then
		local trialIndicatorShopOpen = require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen)

		if
			not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
			and not trialIndicatorShopOpen.isOutsideTrialIndicator()
			and Service:withinCurrentSubmenu(Constants.IN_EXPERIENCE_SHOP_ID)
		then
			reportShopOpenedFromMenuRow()
		end
	end

	dismissTrialBadgeIfShopIsClosed() -- inferred equivalent call
	toggleShopWindow() -- inferred equivalent call
end
v7.menuTrailingBadgeConfig = menuTrailingBadgeConfig
v7.isActivated = isActivated
v7.components = {
	Icon = function()
		return CommonIcon(FFlagExperienceShopNewIconography and "ShoppingBasket" or "BuildingStore", nil, isActivated)
	end,
	Window = function()
		return React.createElement(ShopChromeWrapper, {
			windowSize = windowSize,
			maxWindowWidth = MAX_WINDOW_WIDTH,
			maxWindowHeight = MAX_WINDOW_HEIGHT
		})
	end
}
local v8 = Service:register(v7)

if FFlagFixInExperienceShopCursorLock then
	initializeShopMenuController(GuiService, isActivated)
end

if FFlagEnableShopPrefetch then
	local prefetchShopDataOnGameJoin = require(CorePackages.Workspace.Packages.InExperienceShop.prefetchShopDataOnGameJoin)

	if FFlagHideShopMenuOnFailure then
		task.spawn(prefetchShopDataOnGameJoin, function(flag: boolean)
			if not flag then
				return
			end

			v6 = true

			if v5 then
				v8.availability:available()
			end
		end)
	else
		task.spawn(prefetchShopDataOnGameJoin)
	end
end

if FFlagEnableAnyFreeTrialToolTip then
	local submitFreeTrialTooltips = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialTooltips)
	submitFreeTrialTooltips()
end

if FFlagEnableFreeTrialBlueDot then
	local submitFreeTrialBlueDot = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialBlueDot)
	submitFreeTrialBlueDot()
end

if engineFeature2 then
	MarketplaceService.OpenShopRequested:Connect(function(p)
		if p == Players.LocalPlayer then
			if FFlagHideShopMenuOnFailure and not v6 then
				return
			end

			if not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
				dismissTrialBadgeIfShopIsClosed() -- inferred equivalent call
				toggleShopWindow() -- inferred equivalent call
			end
		end
	end)
end

if engineFeature then
	local function updateShopAvailability() -- 1 equivalent call inferred from this helper
		if v5 and (not FFlagHideShopMenuOnFailure or v6) then
			v8.availability:available()
			return
		end

		if Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
			Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
		end

		v8.availability:unavailable()
	end

	ChromeUtils.setCoreGuiAvailability(v8, Enum.CoreGuiType.ExperienceShop, function(p)
		v5 = p
		updateShopAvailability() -- inferred equivalent call
	end)
end

return v8
