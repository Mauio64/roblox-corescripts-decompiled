local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local Chrome = require(parent.Chrome)
local CoreScriptsCommon = require(parent.CoreScriptsCommon)
local Display = require(parent.Display)
local Drawer = require(parent.Drawer)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local PioneerUtils = require(parent.PioneerUtils)
local isPioneerLaunch = PioneerUtils.isPioneerLaunch
local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)
local Responsive = require(parent.Responsive)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local SwitchServer = require(parent.SwitchServer)

local Divider = Foundation.Divider
local DrawerContainer = Drawer.DrawerContainer
local ExperienceDetailsRow = require(InExperienceSideSheet.Components.ExperienceDetailsRow)
local Footer = require(InExperienceSideSheet.Components.Footer)
local UserProfileRow = require(InExperienceSideSheet.Components.UserProfileRow)
local ScrollView = Foundation.ScrollView
local SideSheetWidgetList = require(InExperienceSideSheet.Components.SideSheetWidgetList)
local VerticalList = require(InExperienceSideSheet.Components.VerticalList)
local View = Foundation.View
local FocusRoot = FocusNavigationUtils.FocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)

local useDrawerShouldMount = Drawer.Hooks.useDrawerShouldMount
local useScaledValue = Foundation.Hooks.useScaledValue
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens
local useBackgroundStyle = require(InExperienceSideSheet.Hooks.useBackgroundStyle)
local useSideSheetFocusNavScrollViewAnimation = require(InExperienceSideSheet.Hooks.useSideSheetFocusNavScrollViewAnimation)

local Constants = require(InExperienceSideSheet.Common.Constants)

local GetIntegrationsStore = require(InExperienceSideSheet.Stores.GetIntegrationsStore)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore

local wrapWithProviders = require(InExperienceSideSheet.Utils.wrapWithProviders)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local getDidSideSheetOpenWithPeoplePage = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getIsPeoplePageOpen = require(InExperienceSideSheet.Utils.getIsPeoplePageOpen)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local AppCommonLib = require(parent.AppCommonLib)
local nextWrappedInteger = AppCommonLib.nextWrappedInteger
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)

local Flags = require(InExperienceSideSheet.Flags)
local SharedFlags = require(parent.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagMountUnmountSideSheet = Flags.FFlagMountUnmountSideSheet
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage
local FFlagSideSheetOpenPeoplePageRestoreChat = Flags.FFlagSideSheetOpenPeoplePageRestoreChat
local FFlagSideSheetFullWidthScrollView = Flags.FFlagSideSheetFullWidthScrollView
local FFlagSideSheetUnifiedMenuOrder = SharedFlags.FFlagSideSheetUnifiedMenuOrder
local FFlagEnableSideSheetWidgets = SharedFlags.FFlagEnableSideSheetWidgets
local FFlagSideSheetFocusNav = SharedFlags.FFlagSideSheetFocusNav
local FFlagEnableWhatsNew = SharedFlags.FFlagEnableWhatsNew
local FFlagUseAnimateScrollViewToSelectionHelper = SharedFlags.FFlagUseAnimateScrollViewToSelectionHelper
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local v = FFlagEnableSideSheetWidgets or isPioneerLaunch()
local whatsNewAnchor

if FFlagEnableWhatsNew then
	local WhatsNew = require(parent.WhatsNew)
	whatsNewAnchor = WhatsNew.WhatsNewAnchor
else
	whatsNewAnchor = nil
end

local SwitchServerTelemetry = SwitchServer.SwitchServerTelemetry

local v2 = {
	Enum.KeyCode.Left,
	Enum.KeyCode.Right,
	Enum.KeyCode.Up,
	Enum.KeyCode.Down,
	Enum.KeyCode.W,
	Enum.KeyCode.A,
	Enum.KeyCode.S,
	Enum.KeyCode.D
}

local v3 = {
	ExperienceDetails = 0,
	HeaderDivider = 1,
	TopWidgets = 2,
	PrimaryList = v and 3 or 2,
	ListDivider = v and 4 or 3,
	SecondaryList = v and 5 or 4,
	BottomWidgets = v and 6 or 5
}

local SideSheet = {}

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

local MouseIconOverrideService = CoreScriptsCommon.MouseIconOverrideService

local usePreferredInput = Responsive.usePreferredInput

local function getDeviceSafePadding(p)
	return Display.GetDisplayStore(p).getDeviceSafePadding(p)
end

local function getIsMenuShownBesideSideSheet(p)
	return GetSideSheetConfigStore(false).getIsMenuShownBesideSideSheet(p)
end

local function getIsWindowShownBesideSideSheet(p): boolean
	return GetSideSheetConfigStore(false).getWindowShownBesideSideSheet(p) ~= nil
end

local function getAboveFoldIntegrations(p)
	return GetIntegrationsStore(p).getAboveFoldIntegrations(p)
end

local function getBelowFoldIntegrations(p)
	return GetIntegrationsStore(p).getBelowFoldIntegrations(p)
end

local function getScrollableContentTopWidgetIntegrations(p)
	return GetIntegrationsStore(p).getScrollableContentTopWidgetIntegrations(p)
end

local function getScrollableContentBottomWidgetIntegrations(p)
	return GetIntegrationsStore(p).getScrollableContentBottomWidgetIntegrations(p)
end

local useFocusGuiObject

if FFlagSideSheetFocusNav then
	local ReactFocusNavigation = require(parent.ReactFocusNavigation)
	useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
else
	useFocusGuiObject = nil
end

local sideSheet = nil
local function SideSheetContent(p)
	local menuWidth = useScaledValue(320)
	local styleSheet = useStyleSheet()
	local v4

	if FFlagSideSheetFullWidthScrollView then
		v4 = useTokens()
	end

	local backgroundStyle = useBackgroundStyle()
	local v5 = SignalsReact.useSignalState(getDeviceSafePadding)
	local v6 = not FFlagMountUnmountSideSheet or useDrawerShouldMount()
	local v7

	if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
		v7 = SignalsReact.useSignalState(getSideSheetVisibility)
	else
		v7 = false
	end

	local v8

	if FFlagSideSheetOpenPeoplePage then
		v8 = SignalsReact.useSignalState(getIsPeoplePageOpen)
	else
		v8 = false
	end

	local v9

	if FFlagSideSheetOpenPeoplePage then
		v9 = SignalsReact.useSignalState(getDidSideSheetOpenWithPeoplePage)
	else
		v9 = false
	end

	local v10 = v9 and v7 and v8
	local v11

	if FFlagKeepSideSheetOpenBesideMenu then
		v11 = SignalsReact.useSignalState(getHasRoomForPeoplePage)
	else
		v11 = false
	end

	local v12

	if FFlagKeepSideSheetOpenBesideMenu then
		v12 = SignalsReact.useSignalState(getIsMenuShownBesideSideSheet)
	else
		v12 = false
	end

	local v13

	if FFlagKeepSideSheetOpenBesideMenu then
		v13 = SignalsReact.useSignalState(getIsWindowShownBesideSideSheet)
	else
		v13 = false
	end

	local allowRightFocusEscape

	if FFlagKeepSideSheetOpenBesideMenu then
		allowRightFocusEscape = v10 or v7 and (v12 or v13)
		v10 = allowRightFocusEscape or v7 and v11
	else
		allowRightFocusEscape = v10
	end

	local v14 = SignalsReact.useSignalState(getScrollableContentTopWidgetIntegrations)
	local v15 = v and #v14 > 0

	local onDrawerClosedAnalytics = React.useCallback(function(p2)
		SidesheetAnalytics.logSidesheetClosed(p2.source)
	end, {})

	local ref = nil
	local v16 = nil
	local v17 = nil
	local firstIntegrationToFocusCallback

	if FFlagSideSheetFocusNav then
		ref = React.useRef(nil)
		v16 = useFocusGuiObject()
		v17 = useLastInputMode()
		firstIntegrationToFocusCallback = React.useCallback(function(p2)
			if v17 == "Focus" and ref and ref.current == false then
				ref.current = true
				v16(p2)
			end
		end, { v16, v17 })
	end

	local ref2 = React.useRef(false)
	local ref3

	if FFlagSideSheetOpenPeoplePageRestoreChat then
		ref3 = React.useRef(nil)
	else
		ref3 = nil
	end

	local ref4

	if FFlagSideSheetOpenPeoplePageRestoreChat then
		ref4 = React.useRef(false)
	else
		ref4 = nil
	end

	local ref5

	if FFlagSideSheetOpenPeoplePageRestoreChat then
		ref5 = React.useRef(0)
	else
		ref5 = nil
	end

	local ref6 = React.useRef(false)
	local v18 = usePreferredInput()

	local ref7 = React.useRef(false)

	local useEffect = React.useEffect
	local function fn()
		local effect = Signals.createEffect(function(p2)
			local sideSheetVisibility = getSideSheetVisibility(p2)

			if
				FFlagSideSheetOpenPeoplePageRestoreChat
				and p.ChatSelector
				and sideSheetVisibility
				and not (ref3.current or ref4.current)
			then
				local visibility = p.ChatSelector:GetVisibility()

				if GuiService.MenuIsOpen and not visibility then
					ref2.current = UserSettings().GameSettings.ChatVisible
				else
					ref2.current = visibility
				end
			end

			GuiService:SetMenuIsOpen(sideSheetVisibility, "InExperienceSideSheet")

			if FFlagSideSheetOpenPeoplePageRestoreChat and p.ChatSelector then
				if sideSheetVisibility then
					ref5.current = nextWrappedInteger(ref5.current)
					ref4.current = false

					if ref3.current then
						ref3.current:Disconnect()
						ref3.current = nil
					end

					p.ChatSelector:SetVisible(false)
				elseif ref2.current and not (ref3.current or ref4.current) then
					local function restoreChat() -- 2 equivalent calls inferred from this helper
						if ref3.current then
							ref3.current:Disconnect()
						end

						ref3.current = nil
						ref4.current = false
						p.ChatSelector:SetVisible(true)
						ref2.current = false
					end

					if GuiService.MenuIsOpen then
						ref3.current = GuiService.MenuClosed:Once(function()
							local current = ref5.current
							ref4.current = true

							if ref3.current then
								ref3.current:Disconnect()
								ref3.current = nil
							end

							task.defer(function()
								if ref5.current ~= current or getSideSheetVisibility() then
									ref4.current = false
									return
								end

								restoreChat() -- inferred equivalent call
							end)
						end)
						return
					end

					restoreChat() -- inferred equivalent call
				end
			end
		end)

		return function()
			effect()

			if FFlagSideSheetOpenPeoplePageRestoreChat then
				ref5.current = nextWrappedInteger(ref5.current)
				ref4.current = false
			end

			if FFlagSideSheetOpenPeoplePageRestoreChat and ref3.current then
				ref3.current:Disconnect()
				ref3.current = nil
			end

			if GuiService.MenuIsOpen then
				GuiService:SetMenuIsOpen(false, "InExperienceSideSheet")
			end
		end
	end

	local v19

	if FFlagSideSheetOpenPeoplePageRestoreChat then
		v19 = p.ChatSelector
	end

	useEffect(fn, { v19 })

	React.useEffect(function()
		local effect = Signals.createEffect(function(p2)
			local sideSheetVisibility = getSideSheetVisibility(p2)

			if not FFlagSideSheetOpenPeoplePageRestoreChat and p.ChatSelector then
				if sideSheetVisibility then
					ref2.current = p.ChatSelector:GetVisibility()
					p.ChatSelector:SetVisible(false)
				elseif ref2.current then
					p.ChatSelector:SetVisible(true)
					ref2.current = false
				end
			end

			if v18 == Responsive.Input.Pointer then
				if sideSheetVisibility and not ref6.current then
					MouseIconOverrideService.push("InExperienceSideSheet", Enum.OverrideMouseIconBehavior.ForceShow)
					ref6.current = true
				elseif not sideSheetVisibility and ref6.current then
					MouseIconOverrideService.pop("InExperienceSideSheet")
					ref6.current = false
				end
			end

			if FFlagSideSheetFocusNav then
				if sideSheetVisibility then
					ref.current = false
				else
					ref.current = nil
				end
			end

			if
				sideSheetVisibility
				and (FFlagShowSwitchServerButton or isPioneerLaunch())
				and GetSwitchServerStore(p2).shouldEnableSwitchServer(p2)
				and not ref7.current
			then
				ref7.current = true
				SwitchServerTelemetry.sendSwitchServerButtonActions({ event_type = "impression" })
			end
		end)
		local visibilityStateChangedConnection

		if p.ChatSelector then
			visibilityStateChangedConnection = p.ChatSelector.VisibilityStateChanged:connect(function(p2)
				if getSideSheetVisibility() and p2 then
					ref2.current = false
				end
			end)
		else
			visibilityStateChangedConnection = nil
		end

		return function()
			effect()

			if visibilityStateChangedConnection ~= nil then
				visibilityStateChangedConnection:disconnect()
			end
		end
	end, { p.ChatSelector, v18 })

	if FFlagSideSheetFocusNav then
		React.useEffect(function()
			ContextActionService:BindCoreAction("SideSheetBlockInputAction", function(_, p2, _)
				if not (p2 == Enum.UserInputState.Begin and ref.current ~= nil) then
					return Enum.ContextActionResult.Pass
				end

				return Enum.ContextActionResult.Sink
			end, false, unpack(v2))

			ContextActionService:BindCoreAction("SideSheetSinkR2Action", function(_, _, _)
				if getSideSheetVisibility() then
					return Enum.ContextActionResult.Sink
				end

				return Enum.ContextActionResult.Pass
			end, false, Enum.KeyCode.ButtonR2)

			ContextActionService:BindCoreAction("SideSheetCloseAction", function(_, p2, _)
				if
					(FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu)
					and p2 ~= Enum.UserInputState.Begin
					or not getSideSheetVisibility()
				then
					return Enum.ContextActionResult.Pass
				end

				toggleSideSheet(false)
				return Enum.ContextActionResult.Sink
			end, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart)

			return function()
				ContextActionService:UnbindCoreAction("SideSheetBlockInputAction")
				ContextActionService:UnbindCoreAction("SideSheetSinkR2Action")
				ContextActionService:UnbindCoreAction("SideSheetCloseAction")
			end
		end, {})
	end

	local scrollingFrameRef

	if FFlagSideSheetFocusNav and FFlagUseAnimateScrollViewToSelectionHelper then
		scrollingFrameRef = useSideSheetFocusNavScrollViewAnimation()
	end

	local leftOffset

	if FFlagKeepSideSheetOpenBesideMenu then
		leftOffset = math.max(0, v5.left - Constants.MenuScreenMargin)
	else
		leftOffset = v5.left
	end

	local top = v5.top
	local bottom = v5.bottom

	if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
		React.useEffect(function()
			GetSideSheetConfigStore(false).setSideSheetDrawerWidth(menuWidth)
		end, { menuWidth })
	end

	if FFlagSideSheetOpenPeoplePage then
		React.useEffect(function()
			if v7 then
				return function()
					closePeoplePageOpenedWithSideSheet()
				end
			end

			return nil
		end, { v7 })
	end

	if FFlagKeepSideSheetOpenBesideMenu then
		React.useEffect(function()
			local publishClaimedWindowArea = require(InExperienceSideSheet.Utils.publishClaimedWindowArea)
			return publishClaimedWindowArea()
		end, {})

		React.useEffect(function()
			if v7 then
				return function()
					registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
					registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
				end
			end

			return nil
		end, { v7 })

		React.useEffect(function()
			if v7 and v13 and not v11 then
				GetSideSheetConfigStore(false).setWindowShownBesideSideSheet(nil)
				toggleSideSheet(false)
				SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.NoRoom)
			end
		end, { v11, v7, v13 })
	end

	if not v6 then
		return nil
	end

	local headerRow

	if isPioneerLaunch() then
		headerRow = React.createElement(UserProfileRow, { layoutOrder = v3.ExperienceDetails })
	else
		headerRow = React.createElement(ExperienceDetailsRow, { layoutOrder = v3.ExperienceDetails })
	end

	local fFlagSideSheetUnifiedMenuOrder = FFlagSideSheetUnifiedMenuOrder
	local padding

	if FFlagSideSheetFullWidthScrollView then
		padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, v4.Padding.XLarge),
			PaddingRight = UDim.new(0, v4.Padding.XLarge)
		})
	end

	local headerDivider

	if not v15 then
		headerDivider = React.createElement(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = v3.HeaderDivider
		}, {
			Divider = React.createElement(Divider)
		})
	end

	local topWidgets

	if v then
		local createElement = React.createElement
		local v20 = {
			integrationsGetter = getScrollableContentTopWidgetIntegrations,
			layoutOrder = v3.TopWidgets,
			placement = Chrome.Enums.SideSheetPlacement.ScrollableContentTop,
			firstIntegrationToFocusCallback = 0
		}
		local firstIntegrationToFocusCallback2

		if FFlagSideSheetFocusNav and v15 then
			firstIntegrationToFocusCallback2 = firstIntegrationToFocusCallback
		end

		v20.firstIntegrationToFocusCallback = firstIntegrationToFocusCallback2
		topWidgets = createElement(SideSheetWidgetList, v20)
	end

	local createElement = React.createElement
	local v20 = {
		layoutOrder = v3.PrimaryList,
		integrationsGetter = getAboveFoldIntegrations,
		firstIntegrationToFocusCallback = 0,
		allowRightFocusEscape = 0
	}
	local firstIntegrationToFocusCallback2

	if FFlagSideSheetFocusNav and not (v15 or fFlagSideSheetUnifiedMenuOrder) then
		firstIntegrationToFocusCallback2 = firstIntegrationToFocusCallback
	end

	v20.firstIntegrationToFocusCallback = firstIntegrationToFocusCallback2

	v20.allowRightFocusEscape = allowRightFocusEscape
	local children = {
		Padding = padding,
		HeaderRow = headerRow,
		HeaderDivider = headerDivider,
		TopWidgets = topWidgets,
		AboveFoldList = createElement(VerticalList, v20),
		FoldDivider = 0,
		BelowFoldList = 0,
		BottomWidgets = 0
	}
	local foldDivider

	if not fFlagSideSheetUnifiedMenuOrder then
		foldDivider = React.createElement(
			View,
			{ tag = "size-full-0 auto-y padding-y-xxlarge", LayoutOrder = v3.ListDivider },
			{ Divider = React.createElement(Divider) }
		)
	end

	children.FoldDivider = foldDivider

	local createElement2 = React.createElement
	local v21 = {
		layoutOrder = v3.SecondaryList,
		integrationsGetter = getBelowFoldIntegrations,
		firstIntegrationToFocusCallback = 0,
		allowRightFocusEscape = 0
	}

	if not fFlagSideSheetUnifiedMenuOrder or not FFlagSideSheetFocusNav or v15 then
		firstIntegrationToFocusCallback = nil
	end

	v21.firstIntegrationToFocusCallback = firstIntegrationToFocusCallback

	v21.allowRightFocusEscape = allowRightFocusEscape
	children.BelowFoldList = createElement2(VerticalList, v21)
	local bottomWidgets

	if v then
		bottomWidgets = React.createElement(SideSheetWidgetList, {
			integrationsGetter = getScrollableContentBottomWidgetIntegrations,
			layoutOrder = v3.BottomWidgets,
			placement = Chrome.Enums.SideSheetPlacement.ScrollableContentBottom
		})
	end

	children.BottomWidgets = bottomWidgets

	local createElement3 = React.createElement

	local createElement4 = React.createElement
	local v22 = {
		tag = {
			["fill size-full-0"] = true,
			["padding-x-xlarge"] = not FFlagSideSheetFullWidthScrollView
		},
		scroll = {
			ScrollingDirection = Enum.ScrollingDirection.Y,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromScale(0, 0)
		},
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		},
		LayoutOrder = 1,
		selection = FFlagSideSheetFocusNav and { Selectable = false } or nil,
		scrollingFrameRef = 0
	}

	if not (FFlagSideSheetFocusNav and FFlagUseAnimateScrollViewToSelectionHelper) then
		scrollingFrameRef = nil
	end

	v22.scrollingFrameRef = scrollingFrameRef
	local v23 = createElement3(View, { tag = "col size-full" }, {
		ScrollableContent = createElement4(ScrollView, v22, children),
		Footer = React.createElement(Footer, { layoutOrder = 2 })
	})

	if FFlagEnableWhatsNew then
		v23 = React.createElement(whatsNewAnchor, { anchorId = "sideSheet", tag = "size-full" }, {
			SideSheetPanel = v23
		})
	end

	local createElement5 = React.createElement
	local v24 = {
		displayOrder = Constants.SideSheetDisplayOrder,
		menuWidth = menuWidth,
		leftOffset = leftOffset,
		topOffset = top,
		bottomOffset = bottom,
		backgroundStyle = backgroundStyle,
		onDrawerClosedAnalytics = onDrawerClosedAnalytics,
		allowOutsideInteraction = 0,
		scrimIsModal = 0
	}
	local allowOutsideInteraction

	if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
		allowOutsideInteraction = v10
	end

	v24.allowOutsideInteraction = allowOutsideInteraction

	v24.scrimIsModal = not (FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu) or not v10

	local v25 = {
		nil,
		FoundationStyleLink = React.createElement("StyleLink", { StyleSheet = styleSheet })
	}

	if FFlagSideSheetFocusNav then
		v23 = React.createElement(FocusRoot, {
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
			isIsolated = true,
			frameProps = allowRightFocusEscape and {
				SelectionBehaviorRight = Enum.SelectionBehavior.Escape
			} or nil
		}, { Content = v23 })
	end

	v25[1] = v23
	return createElement5(DrawerContainer, v24, v25)
end

function SideSheet.createSideSheet(p, p2, p3)
	if sideSheet then
		return sideSheet
	end

	local inExperienceSideSheet = Instance.new("Folder")
	inExperienceSideSheet.Name = "InExperienceSideSheet"
	inExperienceSideSheet.Parent = CoreGui

	local v4 = wrapWithProviders({
		SideSheetContent = React.createElement(SideSheetContent, p2)
	}, p, p3)

	sideSheet = ReactRoblox.createRoot(inExperienceSideSheet)
	sideSheet:render(v4)

	return sideSheet
end

return SideSheet
