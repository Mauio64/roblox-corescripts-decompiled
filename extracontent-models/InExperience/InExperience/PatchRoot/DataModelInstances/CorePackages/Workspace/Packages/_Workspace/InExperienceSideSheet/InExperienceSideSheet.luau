local parent = script.Parent
require(parent.Chrome)
require(parent.Signals)
local RoactUtils = require(parent.RoactUtils)
local createLazyComponent = RoactUtils.Components.createLazyComponent

local toggleSideSheet = require(script.Utils.toggleSideSheet)
local getSideSheetVisibility = require(script.Utils.getSideSheetVisibility)
local registerInGameMenuPeoplePageActions = require(script.Utils.registerInGameMenuPeoplePageActions)
local registerSideSheetIntegrations = require(script.Utils.registerSideSheetIntegrations)
local setIsRespawnEnabled = require(script.Utils.setIsRespawnEnabled)
local Enums = require(script.Common.Enums)
local Constants = require(script.Common.Constants)
local Flags = require(script.Flags)
local scheduleSideSheetCreation = require(script.Utils.scheduleSideSheetCreation)

local v = Flags.FIntSideSheetLoadBehavior == Constants.SideSheetLoadBehavior.Startup
local SideSheet

if v then
	SideSheet = require(script.SideSheet)
end

local accountUpsell

if v then
	accountUpsell = require(script.Components.AccountUpsell)
else
	accountUpsell = createLazyComponent(function()
		return require(script.Components.AccountUpsell)
	end)
end

local function fn(p, p2, p3)
	local SideSheet2 = require(script.SideSheet)
	return SideSheet2.createSideSheet(p, p2, p3)
end

local InExperienceSideSheet = {}
InExperienceSideSheet.Enums = Enums
InExperienceSideSheet.Constants = Constants
InExperienceSideSheet.Analytics = require(script.Analytics.AnalyticsConstants)
InExperienceSideSheet.Flags = Flags
InExperienceSideSheet.SideSheet = SideSheet
local sideSheetTraversalButton

if Flags.FFlagMoveTraversalButtonToSideSheet then
	sideSheetTraversalButton = require(script.Components.SideSheetTraversalButton)
end

InExperienceSideSheet.SideSheetTraversalButton = sideSheetTraversalButton

InExperienceSideSheet.AccountUpsell = accountUpsell
InExperienceSideSheet.RobuxWidget = createLazyComponent(function()
	return require(script.RobuxWidget)
end)

InExperienceSideSheet.createSideSheet = fn
InExperienceSideSheet.scheduleSideSheetCreation = scheduleSideSheetCreation
InExperienceSideSheet.toggleSideSheet = toggleSideSheet

function InExperienceSideSheet.getDidSideSheetOpenWithPeoplePage(p)
	local getDidSideSheetOpenWithPeoplePage = require(script.Utils.getDidSideSheetOpenWithPeoplePage)
	return getDidSideSheetOpenWithPeoplePage(p)
end

function InExperienceSideSheet.setDidSideSheetOpenWithPeoplePage(flag: boolean)
	local GetSideSheetConfigStore = require(script.Stores.GetSideSheetConfigStore)
	GetSideSheetConfigStore(false).setDidSideSheetOpenWithPeoplePage(flag)
end

function InExperienceSideSheet.getHasRoomForPeoplePage(p, p2: number?)
	if Flags.FFlagKeepSideSheetOpenBesideMenu then
		local getHasRoomForPeoplePage = require(script.Utils.getHasRoomForPeoplePage)
		return getHasRoomForPeoplePage(p, p2)
	end

	local getHasRoomForPeoplePage = require(script.Utils.getHasRoomForPeoplePage)
	return getHasRoomForPeoplePage()
end

function InExperienceSideSheet.getIsPeoplePageOpen(p)
	local getIsPeoplePageOpen = require(script.Utils.getIsPeoplePageOpen)
	return getIsPeoplePageOpen(p)
end

function InExperienceSideSheet.getSideSheetAnimationDuration()
	local getSideSheetAnimationDuration = require(script.Utils.getSideSheetAnimationDuration)
	return getSideSheetAnimationDuration()
end

function InExperienceSideSheet.useDeferUntilSideSheetSettled(flag: boolean, flag2: boolean)
	local useDeferUntilSideSheetSettled = require(script.Hooks.useDeferUntilSideSheetSettled)
	return useDeferUntilSideSheetSettled(flag, flag2)
end

function InExperienceSideSheet.getSideSheetDrawerWidth(p)
	local getSideSheetDrawerWidth = require(script.Utils.getSideSheetDrawerWidth)
	return getSideSheetDrawerWidth(p)
end

function InExperienceSideSheet.getSideSheetMenuPageHeight(p: number, p2: number)
	local getSideSheetMenuPageHeight = require(script.Utils.getSideSheetMenuPageHeight)
	return getSideSheetMenuPageHeight(p, p2)
end

function InExperienceSideSheet.getSideSheetMenuPageWidth(p: number, p2: number, p3: number)
	local getSideSheetMenuPageWidth = require(script.Utils.getSideSheetMenuPageWidth)
	return getSideSheetMenuPageWidth(p, p2, p3)
end
InExperienceSideSheet.getSideSheetVisibility = getSideSheetVisibility
InExperienceSideSheet.registerInGameMenuPeoplePageActions = registerInGameMenuPeoplePageActions
InExperienceSideSheet.registerSideSheetIntegrations = registerSideSheetIntegrations

function InExperienceSideSheet.setupInGameMenuPeoplePageActions(p)
	local setupInGameMenuPeoplePageActions = require(script.Utils.setupInGameMenuPeoplePageActions)
	setupInGameMenuPeoplePageActions(p)
end

function InExperienceSideSheet.setupPeoplePageOpenTracking(p)
	local setupPeoplePageOpenTracking = require(script.Utils.setupPeoplePageOpenTracking)
	setupPeoplePageOpenTracking(p)
end

function InExperienceSideSheet.closePeoplePageWhenNoRoomBesideSideSheet(p: number)
	local closePeoplePageWhenNoRoomBesideSideSheet = require(script.Utils.closePeoplePageWhenNoRoomBesideSideSheet)
	return closePeoplePageWhenNoRoomBesideSideSheet(p)
end

function InExperienceSideSheet.doesMenuPageCloseSideSheet(p: string?)
	local doesMenuPageCloseSideSheet = require(script.Utils.doesMenuPageCloseSideSheet)
	return doesMenuPageCloseSideSheet(p)
end

function InExperienceSideSheet.doesMenuStayOpenAloneOnSideSheetRelease(flag: boolean, p: string?, p2: number?)
	local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
	return sideSheetBesideMenuPolicy.doesMenuStayOpenAloneOnSideSheetRelease(flag, p, p2)
end

function InExperienceSideSheet.getAreaBesideSideSheet(p: number, p2: number, p3)
	if Flags.FFlagKeepSideSheetOpenBesideMenu then
		local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
		return sideSheetBesideMenuPolicy.getAreaBesideSideSheet(p, p2, p3)
	end

	local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
	return sideSheetBesideMenuPolicy.getAreaBesideSideSheet(p, p2)
end

function InExperienceSideSheet.getBesideSideSheetWindowArea(p)
	if Flags.FFlagKeepSideSheetOpenBesideMenu then
		local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
		return sideSheetBesideMenuPolicy.getBesideSideSheetWindowArea(p)
	end

	local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
	return sideSheetBesideMenuPolicy.getBesideSideSheetWindowArea()
end

function InExperienceSideSheet.getClaimedWindowAreaBesideSideSheet(p: string, p2)
	local getClaimedWindowAreaBesideSideSheet = require(parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)
	return getClaimedWindowAreaBesideSideSheet(p, p2)
end

function InExperienceSideSheet.getWindowPositionBesideSideSheet(p, udim: UDim2, vector2: Vector2, vector2_2: Vector2)
	local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
	return sideSheetBesideMenuPolicy.getWindowPositionBesideSideSheet(p, udim, vector2, vector2_2)
end

function InExperienceSideSheet.getWindowShownBesideSideSheet(p)
	local windowShownBesideSideSheet = require(parent.InExperienceSideSheetStore.windowShownBesideSideSheet)
	return windowShownBesideSideSheet.getWindowShownBesideSideSheet(p)
end

function InExperienceSideSheet.isWindowBesideSideSheet(p)
	local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
	return sideSheetBesideMenuPolicy.isWindowBesideSideSheet(p)
end

function InExperienceSideSheet.getIsMenuShownBesideSideSheet(p)
	local GetSideSheetConfigStore = require(script.Stores.GetSideSheetConfigStore)
	return GetSideSheetConfigStore(p).getIsMenuShownBesideSideSheet(p)
end

function InExperienceSideSheet.setIsMenuShownBesideSideSheet(flag: boolean)
	local GetSideSheetConfigStore = require(script.Stores.GetSideSheetConfigStore)
	GetSideSheetConfigStore(false).setIsMenuShownBesideSideSheet(flag)
end

function InExperienceSideSheet.setWindowShownBesideSideSheet(p: string?)
	local windowShownBesideSideSheet = require(parent.InExperienceSideSheetStore.windowShownBesideSideSheet)
	windowShownBesideSideSheet.setWindowShownBesideSideSheet(p)
end

function InExperienceSideSheet.setupMenuBesideSideSheet(p)
	local setupMenuBesideSideSheet = require(script.Utils.setupMenuBesideSideSheet)
	setupMenuBesideSideSheet(p)
end
InExperienceSideSheet.setIsRespawnEnabled = setIsRespawnEnabled

function InExperienceSideSheet.logSidesheetClosed(p: string)
	local SidesheetAnalytics = require(script.Analytics.SidesheetAnalytics)
	SidesheetAnalytics.logSidesheetClosed(p)
end

function InExperienceSideSheet.shouldDismissPairedSideSheetAfterInvite(flag: boolean, flag2: boolean, flag3: boolean)
	local shouldDismissPairedSideSheetAfterInvite = require(script.Utils.shouldDismissPairedSideSheetAfterInvite)
	return shouldDismissPairedSideSheetAfterInvite(flag, flag2, flag3)
end

InExperienceSideSheet["jest.config"] = script["jest.config"]
return InExperienceSideSheet
