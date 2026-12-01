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
local SideSheet = require(script.SideSheet)
local AccountUpsell = require(script.Components.AccountUpsell)

return {
	Enums = Enums,
	Constants = Constants,
	Analytics = require(script.Analytics.AnalyticsConstants),
	Flags = Flags,
	SideSheet = SideSheet,
	AccountUpsell = AccountUpsell,
	RobuxWidget = createLazyComponent(function()
		return require(script.RobuxWidget)
	end),
	toggleSideSheet = toggleSideSheet,
	getDidSideSheetOpenWithPeoplePage = function(p)
		local getDidSideSheetOpenWithPeoplePage = require(script.Utils.getDidSideSheetOpenWithPeoplePage)
		return getDidSideSheetOpenWithPeoplePage(p)
	end,
	setDidSideSheetOpenWithPeoplePage = function(flag: boolean)
		local GetSideSheetConfigStore = require(script.Stores.GetSideSheetConfigStore)
		GetSideSheetConfigStore(false).setDidSideSheetOpenWithPeoplePage(flag)
	end,
	getHasRoomForPeoplePage = function(p, p2: number?)
		if Flags.FFlagKeepSideSheetOpenBesideMenu then
			local getHasRoomForPeoplePage = require(script.Utils.getHasRoomForPeoplePage)
			return getHasRoomForPeoplePage(p, p2)
		end

		local getHasRoomForPeoplePage = require(script.Utils.getHasRoomForPeoplePage)
		return getHasRoomForPeoplePage()
	end,
	getIsPeoplePageOpen = function(p)
		local getIsPeoplePageOpen = require(script.Utils.getIsPeoplePageOpen)
		return getIsPeoplePageOpen(p)
	end,
	getSideSheetAnimationDuration = function()
		local getSideSheetAnimationDuration = require(script.Utils.getSideSheetAnimationDuration)
		return getSideSheetAnimationDuration()
	end,
	getSideSheetDrawerWidth = function(p)
		local getSideSheetDrawerWidth = require(script.Utils.getSideSheetDrawerWidth)
		return getSideSheetDrawerWidth(p)
	end,
	getSideSheetMenuPageHeight = function(p: number, p2: number)
		local getSideSheetMenuPageHeight = require(script.Utils.getSideSheetMenuPageHeight)
		return getSideSheetMenuPageHeight(p, p2)
	end,
	getSideSheetMenuPageWidth = function(p: number, p2: number, p3: number)
		local getSideSheetMenuPageWidth = require(script.Utils.getSideSheetMenuPageWidth)
		return getSideSheetMenuPageWidth(p, p2, p3)
	end,
	getSideSheetVisibility = getSideSheetVisibility,
	registerInGameMenuPeoplePageActions = registerInGameMenuPeoplePageActions,
	registerSideSheetIntegrations = registerSideSheetIntegrations,
	setupInGameMenuPeoplePageActions = function(p)
		local setupInGameMenuPeoplePageActions = require(script.Utils.setupInGameMenuPeoplePageActions)
		setupInGameMenuPeoplePageActions(p)
	end,
	setupPeoplePageOpenTracking = function(p)
		local setupPeoplePageOpenTracking = require(script.Utils.setupPeoplePageOpenTracking)
		setupPeoplePageOpenTracking(p)
	end,
	closePeoplePageWhenNoRoomBesideSideSheet = function(p: number)
		local closePeoplePageWhenNoRoomBesideSideSheet = require(script.Utils.closePeoplePageWhenNoRoomBesideSideSheet)
		return closePeoplePageWhenNoRoomBesideSideSheet(p)
	end,
	doesMenuPageCloseSideSheet = function(p: string?)
		local doesMenuPageCloseSideSheet = require(script.Utils.doesMenuPageCloseSideSheet)
		return doesMenuPageCloseSideSheet(p)
	end,
	doesMenuStayOpenAloneOnSideSheetRelease = function(flag: boolean, p: string?, p2: number?)
		local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
		return sideSheetBesideMenuPolicy.doesMenuStayOpenAloneOnSideSheetRelease(flag, p, p2)
	end,
	getAreaBesideSideSheet = function(p: number, p2: number, p3)
		if Flags.FFlagKeepSideSheetOpenBesideMenu then
			local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
			return sideSheetBesideMenuPolicy.getAreaBesideSideSheet(p, p2, p3)
		end

		local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
		return sideSheetBesideMenuPolicy.getAreaBesideSideSheet(p, p2)
	end,
	getBesideSideSheetWindowArea = function(p)
		if Flags.FFlagKeepSideSheetOpenBesideMenu then
			local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
			return sideSheetBesideMenuPolicy.getBesideSideSheetWindowArea(p)
		end

		local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
		return sideSheetBesideMenuPolicy.getBesideSideSheetWindowArea()
	end,
	getClaimedWindowAreaBesideSideSheet = function(p: string, p2)
		local getClaimedWindowAreaBesideSideSheet = require(parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)
		return getClaimedWindowAreaBesideSideSheet(p, p2)
	end,
	getWindowPositionBesideSideSheet = function(p, udim: UDim2, vector2: Vector2, vector2_2: Vector2)
		local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
		return sideSheetBesideMenuPolicy.getWindowPositionBesideSideSheet(p, udim, vector2, vector2_2)
	end,
	getWindowShownBesideSideSheet = function(p)
		local windowShownBesideSideSheet = require(parent.InExperienceSideSheetStore.windowShownBesideSideSheet)
		return windowShownBesideSideSheet.getWindowShownBesideSideSheet(p)
	end,
	isWindowBesideSideSheet = function(p)
		local sideSheetBesideMenuPolicy = require(script.Utils.sideSheetBesideMenuPolicy)
		return sideSheetBesideMenuPolicy.isWindowBesideSideSheet(p)
	end,
	getIsMenuShownBesideSideSheet = function(p)
		local GetSideSheetConfigStore = require(script.Stores.GetSideSheetConfigStore)
		return GetSideSheetConfigStore(p).getIsMenuShownBesideSideSheet(p)
	end,
	setIsMenuShownBesideSideSheet = function(flag: boolean)
		local GetSideSheetConfigStore = require(script.Stores.GetSideSheetConfigStore)
		GetSideSheetConfigStore(false).setIsMenuShownBesideSideSheet(flag)
	end,
	setWindowShownBesideSideSheet = function(p: string?)
		local windowShownBesideSideSheet = require(parent.InExperienceSideSheetStore.windowShownBesideSideSheet)
		windowShownBesideSideSheet.setWindowShownBesideSideSheet(p)
	end,
	setupMenuBesideSideSheet = function(p)
		local setupMenuBesideSideSheet = require(script.Utils.setupMenuBesideSideSheet)
		setupMenuBesideSideSheet(p)
	end,
	setIsRespawnEnabled = setIsRespawnEnabled,
	logSidesheetClosed = function(p: string)
		local SidesheetAnalytics = require(script.Analytics.SidesheetAnalytics)
		SidesheetAnalytics.logSidesheetClosed(p)
	end,
	shouldDismissPairedSideSheetAfterInvite = function(flag: boolean, flag2: boolean, flag3: boolean)
		local shouldDismissPairedSideSheetAfterInvite = require(script.Utils.shouldDismissPairedSideSheetAfterInvite)
		return shouldDismissPairedSideSheetAfterInvite(flag, flag2, flag3)
	end,
	["jest.config"] = script["jest.config"]
}
