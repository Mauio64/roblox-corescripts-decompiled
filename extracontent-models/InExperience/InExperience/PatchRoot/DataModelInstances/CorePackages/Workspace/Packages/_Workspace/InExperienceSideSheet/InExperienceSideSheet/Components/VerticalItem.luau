local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")

local parent = InExperienceSideSheet.Parent
require(parent.Chrome)
local React = require(parent.React)
local Foundation = require(parent.Foundation)

local View = Foundation.View
local Text = Foundation.Text

local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)

local Constants = require(InExperienceSideSheet.Common.Constants)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)

local Flags = require(InExperienceSideSheet.Flags)
local SharedFlags = require(parent.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage
local FFlagSideSheetFocusNav = SharedFlags.FFlagSideSheetFocusNav

local function isIntegrationShownBesideSideSheet(p: string?)
	if p == nil then
		return false
	end

	local sideSheetConfigStore = GetSideSheetConfigStore(false)

	if sideSheetConfigStore.getWindowShownBesideSideSheet(false) == p then
		return true
	end

	local v = FFlagSideSheetOpenPeoplePage

	if v then
		if p == Constants.IntegrationIds.People then
			return (sideSheetConfigStore.getIsPeoplePageOpen(false))
		end

		return false
	end

	return v
end

local function activateBesideSideSheet(integrationId: string?, sideSheetOpenBehavior, onActivated)
	local v

	if integrationId == nil then
		v = false
	else
		local sideSheetConfigStore = GetSideSheetConfigStore(false)

		if sideSheetConfigStore.getWindowShownBesideSideSheet(false) == integrationId then
			v = true
		else
			v = FFlagSideSheetOpenPeoplePage

			if v then
				if integrationId == Constants.IntegrationIds.People then
					v = sideSheetConfigStore.getIsPeoplePageOpen(false)
				else
					v = false
				end
			end
		end
	end

	if v then
		if sideSheetBesideMenuPolicy.isWindowBesideSideSheet(sideSheetOpenBehavior) then
			registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
		else
			registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
		end
	else
		local sideSheetConfigStore = GetSideSheetConfigStore(false)

		if FFlagSideSheetOpenPeoplePage then
			sideSheetConfigStore.setDidSideSheetOpenWithPeoplePage(false)
		end

		registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()

		local windowBesideSideSheet = sideSheetBesideMenuPolicy.isWindowBesideSideSheet(sideSheetOpenBehavior)

		if windowBesideSideSheet then
			sideSheetConfigStore.setWindowShownBesideSideSheet(integrationId)
		end

		onActivated()

		if windowBesideSideSheet then
			registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
		end
	end
end

local function activateAndCloseSideSheet(onActivated) -- 1 equivalent call inferred from this helper
	onActivated()

	if FFlagSideSheetOpenPeoplePage then
		closePeoplePageOpenedWithSideSheet()
	end

	toggleSideSheet(false)
	SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.ItemSelected)
end

local function VerticalItem(props)
	local useCallback = React.useCallback
	local function fn()
		if
			FFlagKeepSideSheetOpenBesideMenu
			and not sideSheetBesideMenuPolicy.shouldCloseSideSheetOnItemActivated(props.sideSheetOpenBehavior)
		then
			activateBesideSideSheet(props.integrationId, props.sideSheetOpenBehavior, props.onActivated)
			return
		end

		activateAndCloseSideSheet(props.onActivated) -- inferred equivalent call
	end

	local v

	if FFlagKeepSideSheetOpenBesideMenu then
		v = { props.onActivated, props.sideSheetOpenBehavior }
	else
		v = { props.onActivated }
	end

	local onActivated = useCallback(fn, v)
	local ref

	if FFlagSideSheetFocusNav then
		ref = React.useRef(nil)
	else
		ref = nil
	end

	local ref2

	if FFlagSideSheetFocusNav then
		ref2 = React.useCallback(function(current)
			if ref then
				ref.current = current
			end

			if current and props.firstIntegrationToFocusCallback then
				props.firstIntegrationToFocusCallback(current)
			end
		end, { props.firstIntegrationToFocusCallback })
	end

	local createElement = React.createElement
	local v2 = {
		tag = "row align-y-center gap-none size-full-1000 padding-left-xsmall radius-medium",
		LayoutOrder = props.layoutOrder,
		onActivated = onActivated,
		selection = 0,
		ref = 0
	}
	local selection

	if FFlagSideSheetFocusNav and props.disableGamepadDirections then
		selection = { NextSelectionRight = 0, NextSelectionLeft = 0 }
		local nextSelectionRight

		if props.disableGamepadDirections.right then
			nextSelectionRight = ref
		end

		selection.NextSelectionRight = nextSelectionRight
		local nextSelectionLeft

		if props.disableGamepadDirections.left then
			nextSelectionLeft = ref
		end

		selection.NextSelectionLeft = nextSelectionLeft
	end

	v2.selection = selection

	if not FFlagSideSheetFocusNav then
		ref2 = nil
	end

	v2.ref = ref2
	return createElement(View, v2, {
		IconContainer = React.createElement(
			View,
			{ tag = "align-x-center align-y-center size-1000", LayoutOrder = 1 },
			{
				Icon = props.icon({ visible = true })
			}
		),
		Label = React.createElement(Text, {
			LayoutOrder = 2,
			Text = props.label,
			tag = "auto-xy padding-x-small text-label-medium text-align-x-left text-truncate-split content-emphasis"
		})
	})
end

return React.memo(VerticalItem)
