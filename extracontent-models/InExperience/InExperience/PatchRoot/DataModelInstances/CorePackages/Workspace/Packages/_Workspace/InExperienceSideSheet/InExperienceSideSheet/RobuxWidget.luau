local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local React = require(parent.React)

require(parent.Chrome)
local Foundation = require(parent.Foundation)
local View = Foundation.View

local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local RobuxPill = require(parent.RobuxPill)
local robuxPill = RobuxPill.RobuxPill

local SharedFlags = require(parent.SharedFlags)
local FFlagSideSheetFocusNav = SharedFlags.FFlagSideSheetFocusNav

local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local useRobuxBalance = require(InExperienceSideSheet.Hooks.useRobuxBalance)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)

local Flags = require(InExperienceSideSheet.Flags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local Flags2 = require(InExperienceSideSheet.Flags)
local FFlagSideSheetOpenPeoplePage = Flags2.FFlagSideSheetOpenPeoplePage

local function RobuxWidget(props)
	local robuxBalance = useRobuxBalance()

	local v = useLocalization({ buyRobux = "IAPExperience.RobuxUpsell.Action.BuyRobux" })
	local v2

	if FFlagKeepSideSheetOpenBesideMenu then
		v2 = { props.onBuyActivated, props.sideSheetOpenBehavior }
	else
		v2 = { props.onBuyActivated }
	end

	local onBuyActivated = React.useCallback(function()
		if
			FFlagKeepSideSheetOpenBesideMenu
			and not sideSheetBesideMenuPolicy.shouldCloseSideSheetOnItemActivated(props.sideSheetOpenBehavior)
		then
			local sideSheetConfigStore = GetSideSheetConfigStore(false)

			if sideSheetConfigStore.getWindowShownBesideSideSheet(false) == "in_experience_shop" then
				registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
				return
			end

			if props.onBuyActivated() == false then
				return
			end

			if sideSheetConfigStore.getWindowShownBesideSideSheet(false) ~= "in_experience_shop" then
				registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
				sideSheetConfigStore.setWindowShownBesideSideSheet("in_experience_shop")
			end

			if FFlagSideSheetOpenPeoplePage then
				sideSheetConfigStore.setDidSideSheetOpenWithPeoplePage(false)
			end

			registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
		else
			props.onBuyActivated()
			toggleSideSheet(false)
			SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.RobuxWidget)
		end
	end, v2)
	local ref

	if FFlagSideSheetFocusNav then
		ref = React.useCallback(function(p)
			if p and props.firstIntegrationToFocusCallback then
				props.firstIntegrationToFocusCallback(p)
			end
		end, { props.firstIntegrationToFocusCallback })
	end

	local createElement = React.createElement
	local v3 = {
		tag = "size-full-0 auto-y padding-bottom-medium",
		LayoutOrder = props.layoutOrder or 1
	}

	local createElement2 = React.createElement
	local v4 = {
		layoutOrder = 1,
		robuxBalance = robuxBalance,
		buyButtonText = v.buyRobux,
		onBuyActivated = onBuyActivated,
		isCompact = true,
		ref = 0
	}

	if not FFlagSideSheetFocusNav then
		ref = nil
	end

	v4.ref = ref
	return createElement(View, v3, { RobuxPill = createElement2(robuxPill, v4) })
end

return React.memo(RobuxWidget)
