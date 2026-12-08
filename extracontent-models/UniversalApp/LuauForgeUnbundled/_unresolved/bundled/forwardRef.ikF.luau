local CorePackages = game:GetService("CorePackages")

require(CorePackages.Packages.Dash)
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local view = Foundation.View
local tabs = Foundation.Tabs
local fillBehavior = Foundation.Enums.FillBehavior
local inputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/Style").useDesignTokens
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
require(CorePackages.Packages.Signals)
local module = require("@luauforge/bundled/epp")
local useDeviceInsets = require("@game/CorePackages/Workspace/Packages/Responsive").useDeviceInsets
local formFactor = require("@luauforge/bundled/dQF").Enums.FormFactor
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local Navigation = require("@game/CorePackages/Workspace/Packages/Navigation")
local module3 = require("@luauforge/bundled/eAm")
local focusNavigableSurfaceWrapper = module3.FocusNavigableSurfaceWrapper
local focusNavigableSurfaceIdentifierEnum = module3.FocusNavigableSurfaceIdentifierEnum
local appNotificationService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppNotificationService
local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").useAppPolicy

local module4 = require("@luauforge/bundled/ijB")

local module5 = require("@luauforge/bundled/ikG")

local compositionTags = require("@luauforge/bundled/hiI").CompositionTags
local module6 = require("@luauforge/bundled/dZW")
local visibilityControl = module6.VisibilityControl
local sources = require("@luauforge/bundled/euh").Analytics.Enums.Sources

local flyoutSidePanelIXP = require("@luauforge/bundled/eaj").FlyoutSidePanelIXP

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagAppIaHomeSubTabAnalytics = SharedFlags.FFlagAppIaHomeSubTabAnalytics
local fFlagAppIaStatusBar = SharedFlags.FFlagAppIaStatusBar
local fFlagFixHomeHeaderForDeviceSafeInsets = SharedFlags.FFlagFixHomeHeaderForDeviceSafeInsets
local fFlagLuaAppEnableChartsPageProfileLink = SharedFlags.FFlagLuaAppEnableChartsPageProfileLink
local fFlagSubTabFixMissingProfileWidget = SharedFlags.FFlagSubTabFixMissingProfileWidget
local fFlagSubTabNavigationTTITracking = SharedFlags.FFlagSubTabNavigationTTITracking
local fFlagAppIaHomeShowCampaignTab = SharedFlags.FFlagAppIaHomeShowCampaignTab
local fFlagCampaignHideTabAtEnd = SharedFlags.FFlagCampaignHideTabAtEnd
local fFlagEnableIsChartsInSubTab = SharedFlags.FFlagEnableIsChartsInSubTab

local campaignEligibility = if fFlagAppIaHomeShowCampaignTab then require("@luauforge/bundled/fYT").CampaignEligibility else nil

local defineFastFlag = game:DefineFastFlag("AppHeaderBarSinkInput", false)
local module8 = require("@luauforge/bundled/ilw")
local defineFastFlag2 = game:DefineFastFlag("AppIaHomeSubTabUnderlineFix", false)
local module9 = require("@luauforge/bundled/ilx")

local module10 = require("@luauforge/bundled/ily")

local module11 = require("@luauforge/bundled/ilz")
local fFlagAppIaHomeSubTabScrollAwayFull = SharedFlags.FFlagAppIaHomeSubTabScrollAwayFull
local fFlagSubTabSizeSmall = SharedFlags.FFlagSubTabSizeSmall
local fFlagEnableClassicThemeHeaderBackground = SharedFlags.FFlagEnableClassicThemeHeaderBackground
local module12 = require("@luauforge/bundled/ilv")
local module13 = require("@luauforge/bundled/eAs")

local v5 = if module12 then require("@luauforge/bundled/ilu") else nil

local fFlagAppIaHomeCampaignTabNewBadge = SharedFlags.FFlagAppIaHomeCampaignTabNewBadge
local badgeVariant = if fFlagAppIaHomeCampaignTabNewBadge then Foundation.Enums.BadgeVariant else nil
local useCampaignTabNewBadge

if fFlagAppIaHomeCampaignTabNewBadge then
	useCampaignTabNewBadge = require("@luauforge/bundled/fYT").Hooks.useCampaignTabNewBadge
else
	useCampaignTabNewBadge = nil
end

local trackStart

if fFlagSubTabNavigationTTITracking then
	trackStart = require("@luauforge/bundled/fRF").TimeToInteractiveTracker.trackStart
else
	trackStart = nil
end

local v6 = module5()
local v7

if fFlagAppIaHomeSubTabAnalytics then
	v7 = {}
	v7[appPage.Home] = Enum.AppShellActionType.TapHomePageTab
	v7[appPage.Games] = Enum.AppShellActionType.TapGamePageTab
else
	v7 = nil
end

if module12 then
	v7[appPage.Campaign] = Enum.AppShellActionType.TapCampaignPageTab
end

local function fn(p2)
	return module.GetDisplayStore(p2).getTopBarHeight(p2)
end

local function CampaignEndRedirect(p2): nil
	local v8 = Navigation.useEarlyIsFocused()
	React.useEffect(function()
		if v8 then
			p2.navigation.navigate(appPage.Home)
		end
	end, { v8, p2.navigation })
	return nil
end

local forwardRef = React.forwardRef(function(p2, ref)
	local v8 = useLocalization({
		Charts = "CommonUI.Features.Label.Charts",
		ForYou = "CommonUI.Features.Label.ForYou",
		NewBadge = fFlagAppIaHomeCampaignTabNewBadge and "Feature.Catalog.Label.New" or nil
	})

	local v9 = if fFlagAppIaHomeSubTabAnalytics then useRoactService(appNotificationService) else nil
	local state = p2.navigation.state
	local routeName = state.routes[state.index].routeName

	local v10 = if fFlagAppIaHomeCampaignTabNewBadge then useCampaignTabNewBadge(routeName) else nil
	local v11

	if fFlagAppIaHomeCampaignTabNewBadge then
		v11 = React.useMemo(function()
			if v10 then
				return {
					type = "Badge",
					text = v8.NewBadge,
					variant = badgeVariant.Standard
				}
			end

			return nil
		end, { v10, v8.NewBadge })
	else
		v11 = nil
	end

	local function fn2(p3)
		if fFlagAppIaHomeSubTabAnalytics then
			if p3 == routeName then
				return
			end

			if fFlagSubTabNavigationTTITracking then
				trackStart("NavigateTo_" .. p3, true)
			end

			p2.navigation.navigate(p3)
			local v12 = v7[p3]

			if v12 then
				v9:ActionTaken(v12)
			end

			if module12 then
				v5.setHasPendingTap(p3 == appPage.Campaign)
			end
		else
			if fFlagSubTabNavigationTTITracking then
				trackStart("NavigateTo_" .. p3, true)
			end

			p2.navigation.navigate(p3)
		end
	end

	local v14 = React.useCallback(fn2, { p2.navigation, if fFlagAppIaHomeSubTabAnalytics then v9 else nil })
	local v15

	if fFlagAppIaHomeShowCampaignTab then
		v15 = useSignalState(campaignEligibility.getIsEligible)
	else
		v15 = false
	end

	local v16

	if fFlagAppIaHomeShowCampaignTab then
		v16 = useSignalState(campaignEligibility.getTabTitle)
	else
		v16 = nil
	end

	local v17 = fFlagAppIaHomeShowCampaignTab and v15 and v16 ~= nil
	local v18

	if fFlagCampaignHideTabAtEnd then
		v18 = useSignalState(campaignEligibility.getEndedTabTitle)
	else
		v18 = nil
	end

	local v19

	if fFlagCampaignHideTabAtEnd then
		v19 = not v17

		if v19 then
			v19 = not (v18 == nil) and routeName == appPage.Campaign
		end
	else
		v19 = nil
	end

	local v20

	if defineFastFlag2 then
		local useMemo = React.useMemo
		local function fn3()
			local v21 = {
				{ id = appPage.Home, text = v8.ForYou }
			}

			if not fFlagEnableIsChartsInSubTab or flyoutSidePanelIXP.isChartsInSubTab() then
				table.insert(v21, { id = appPage.Games, text = v8.Charts })
			end

			if fFlagAppIaHomeShowCampaignTab and v17 then
				local v22 = {
					id = appPage.Campaign,
					text = v16,
					trailing = if fFlagAppIaHomeCampaignTabNewBadge then v11 else nil
				}
				table.insert(v21, v22)
			end

			if fFlagCampaignHideTabAtEnd and v19 then
				table.insert(v21, { id = appPage.Campaign, text = v18 })
			end

			return v21
		end

		local forYou = v8.ForYou
		local charts = v8.Charts
		local v22 = if fFlagAppIaHomeShowCampaignTab then v17 else nil
		local v23 = if fFlagAppIaHomeShowCampaignTab then v16 else nil
		local v24 = if fFlagAppIaHomeCampaignTabNewBadge then v11 else nil
		local v25 = if fFlagCampaignHideTabAtEnd then v19 else nil
		v20 = useMemo(fn3, {
			forYou,
			charts,
			v22,
			v23,
			v24,
			v25,
			if fFlagCampaignHideTabAtEnd then v18 else nil
		})
	else
		v20 = {
			{ id = appPage.Home, text = v8.ForYou }
		}
	end

	if
		(not fFlagEnableIsChartsInSubTab or flyoutSidePanelIXP.isChartsInSubTab())
		and not defineFastFlag2
	then
		table.insert(v20, { id = appPage.Games, text = v8.Charts })
	end

	if fFlagAppIaHomeShowCampaignTab and v17 and v16 and not defineFastFlag2 then
		local v21 = {
			id = appPage.Campaign,
			text = v16,
			trailing = if fFlagAppIaHomeCampaignTabNewBadge then v11 else nil
		}
		table.insert(v20, v21)
	end

	local v21 = useDesignTokens()
	local v22 = module13.useThemeBackground() ~= nil
	local v23 = useSelector(function(p3)
		return p3.FormFactor
	end)
	local v24

	if fFlagSubTabFixMissingProfileWidget then
		v24 = useAppPolicy(function(p3)
			return p3.useGridPageLayout()
		end)
	end

	local v25 = if v23 == formFactor.COMPACT then fillBehavior.Fill else fillBehavior.Fit
	local v26

	if fFlagAppIaStatusBar then
		v26 = useSelector(function(p3)
			return p3.TopBar.statusBarHeight
		end)
	end

	local v27

	if fFlagFixHomeHeaderForDeviceSafeInsets then
		local v28 = useDeviceInsets()
		v27 = not module.shouldUseDeviceSafeInsets and 0 or v28.top
	else
		v27 = 0
	end

	local v28 = if module9 then useSignalState(fn) else nil

	local state2 = nil
	local v29 = nil
	local v30 = nil

	local v31 = nil
	local v32 = nil
	local v33 = nil
	local v34 = nil
	local v35 = nil
	local v36 = nil
	local v37

	if module9 then
		local v38 = useTokens()
		local v39

		if module10 then
			v39 = (if fFlagSubTabSizeSmall then v38.Padding.Small else v38.Padding.Medium) * 2 + v38.Size.Size_600
		else
			v39 = 0
		end

		local state3, setState = React.useState(v39)
		v32 = React.useCallback(function(p3)
			if p3 then
				if module11 and p3.AbsoluteSize.Y == 0 then
					return
				end

				setState(p3.AbsoluteSize.Y)
			end
		end, {})
		state2 = v28 + state3
		local v40 = not fFlagAppIaStatusBar and 0 or v26
		v34 = if fFlagAppIaHomeSubTabScrollAwayFull then state2 - v40 else v28 - v40
		local v41
		v31, v41 = React.useBinding(0)
		v37 = v41
		React.useEffect(function()
			v37(state2)
		end, { state2 })

		if fFlagAppIaHomeSubTabScrollAwayFull then
			if fFlagAppIaScrollAway and module6.getScrollAwayEnabled() then
				v36 = visibilityControl.getHeaderBinding():map(function(p3)
					return UDim2.new(0, 0, 0, (p3 - 1) * state3)
				end)
			else
				v36 = UDim2.fromScale(0, 0)
			end
		end

		if fFlagAppIaScrollAway and module6.getScrollAwayEnabled() then
			v33 = visibilityControl.getHeaderBinding():map(function(p3)
				local v42 = if fFlagAppIaHomeSubTabScrollAwayFull then v28 + (p3 - 1) * (state2 - v40) else v40 + p3 * (v28 - v40)
				return UDim2.new(0, 0, 0, v42)
			end)
		else
			v33 = UDim2.new(0, 0, 0, v28)
		end

		v35 = visibilityControl.getHeaderBinding():map(function(p3)
			local v42 = if fFlagAppIaHomeSubTabScrollAwayFull then v40 + p3 * (state2 - v40) else v40 + p3 * (v28 - v40) + state3
			return UDim2.new(0, 0, 0, v42)
		end)
	elseif fFlagAppIaScrollAway then
		local setState
		state2, setState = React.useState(0)
		v29 = setState
		local v38
		v31, v38 = React.useBinding(0)
		v37 = v38
		v30 = React.useCallback(function(p3)
			v29(p3.AbsoluteSize.Y)
			v37(p3.AbsoluteSize.Y)
		end, {})
	end

	local v38

	if fFlagEnableClassicThemeHeaderBackground then
		v38 = visibilityControl.getHeaderBinding()
	end

	local createElement = React.createElement
	local v41 = if module8 then v21.LuaApps.App.Page.BackgroundColor else nil

	local v42 = if module8 then v22 and 1 or v21.LuaApps.App.Page.BackgroundTransparency else nil
	local v40 = {
		BackgroundColor3 = v41,
		BackgroundTransparency = v42,
		BorderSizePixel = module8 and 0 or nil,
		Size = 0,
		backgroundStyle = 0,
		tag = 0,
		ref = 0
	}

	local v43 = if module8 then UDim2.fromScale(1, 1) else nil
	v40.Size = v43
	v40.backgroundStyle = not module8 and {
		Color3 = v21.LuaApps.App.Page.BackgroundColor,
		Transparency = v22 and 1 or v21.LuaApps.App.Page.BackgroundTransparency
	} or nil

	v40.tag = not module8 and {
		["size-full"] = true,
		col = not fFlagAppIaScrollAway
	} or nil

	v40.ref = ref

	local v44 = if module8 and not fFlagAppIaScrollAway then React.createElement("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder
	}) else nil

	local createElement2 = React.createElement
	local v46 = {
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.HeaderView,
		frameProps = {
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = module8 and -1 or nil,
			Size = UDim2.fromScale(1, 0),
			ZIndex = 2
		}
	}
	local v48

	if fFlagAppIaStatusBar then
		local createElement3 = React.createElement

		local v51 = if module8 then v21.LuaApps.App.Page.BackgroundColor else nil

		if v22 then
			v38 = 0
		elseif not (fFlagEnableClassicThemeHeaderBackground and module8) then
			v38 = nil
		end

		local v50 = {
			BackgroundColor3 = v51,
			BackgroundTransparency = v38,
			BorderSizePixel = module8 and 0 or nil,
			backgroundStyle = not module8 and {
				Color3 = v21.LuaApps.App.Page.BackgroundColor,
				Transparency = 0
			} or nil,
			ClipsDescendants = v22 and true or nil,
			Position = 0,
			Size = 0,
			ZIndex = 2
		}

		local v52 = if fFlagFixHomeHeaderForDeviceSafeInsets then UDim2.fromOffset(0, -v27) else nil
		v50.Position = v52

		v50.Size = UDim2.new(1, 0, 0, v26 + (not fFlagFixHomeHeaderForDeviceSafeInsets and 0 or v27))

		local v54 = if v22 then React.createElement(module13.ThemeBackgroundHeaderSlot) else nil
		v48 = createElement3(module8 and "Frame" or view, v50, {
			ThemeBackgroundSlot = v54
		})
	end

	local v49

	if module9 then
		local createElement3 = React.createElement
		local v51 = {
			AnchorPoint = Vector2.new(0, 1),
			BackgroundColor3 = v21.LuaApps.App.Page.BackgroundColor,
			BorderSizePixel = 0,
			ClipsDescendants = v22 and true or nil,
			Position = v35,
			Size = UDim2.new(1, 0, 0, state2),
			ZIndex = 0
		}

		local v53 = if v22 then React.createElement(module13.ThemeBackgroundHeaderSlot) else nil
		v49 = createElement3("Frame", v51, { ThemeBackgroundSlot = v53 })
	end

	local createElement3 = React.createElement

	local v52 = if not (module9 or not module8) then Enum.AutomaticSize.Y else nil

	local v53 = if module8 then v21.LuaApps.App.Page.BackgroundColor else nil
	local v51 = {
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		AutomaticSize = v52,
		BackgroundColor3 = v53,
		BackgroundTransparency = module9 and 1 or nil,
		BorderSizePixel = module8 and 0 or nil
	}
	local udim

	if module9 then
		udim = UDim2.new(1, 0, 0, state2)
	elseif module8 then
		udim = UDim2.fromScale(1, 0)
	end

	v51.Size = udim

	local absoluteSize = React.Change.AbsoluteSize
	local v54 = if not (module9 or not (module8 and fFlagAppIaScrollAway)) then v30 else nil
	v51[absoluteSize] = v54

	local tag = React.Tag
	local v55 = if module8 then compositionTags.ContentRegion.Header else nil
	v51[tag] = v55

	local v56 = if not module8 then `col size-full-0 auto-y {compositionTags.ContentRegion.Header}` else nil
	v51.tag = v56

	v51.backgroundStyle = not module8
		and { Color3 = v21.LuaApps.App.Page.BackgroundColor, Transparency = 0 }
		or nil

	if module8 or not fFlagAppIaScrollAway then
		v30 = nil
	end

	v51.onAbsoluteSizeChanged = v30

	local v57 = if not (module9 or not module8) then React.createElement("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder
	}) else nil

	local createElement4 = React.createElement

	local v60 = if not (module9 or not (module8 or defineFastFlag)) then Enum.AutomaticSize.Y else nil
	local v59 = {
		AutomaticSize = v60,
		BackgroundTransparency = (module8 or defineFastFlag) and 1 or nil,
		Position = 0,
		Size = 0,
		tag = 0,
		LayoutOrder = 1,
		Text = 0,
		AutoButtonColor = 0,
		Selectable = 0
	}

	if not fFlagAppIaHomeSubTabScrollAwayFull then
		v36 = if module9 then UDim2.fromScale(0, 0) else nil
	end

	v59.Position = v36
	local udim2

	if module9 then
		udim2 = UDim2.new(1, 0, 0, v28)
	elseif module8 or defineFastFlag then
		udim2 = UDim2.fromScale(1, 0)
	end

	v59.Size = udim2

	v59.tag = not (module8 or defineFastFlag) and "size-full-0 auto-y" or nil

	v59.Text = defineFastFlag and "" or nil
	v59.AutoButtonColor = if defineFastFlag then false else nil
	v59.Selectable = if defineFastFlag then false else nil

	local createElement5 = React.createElement

	if not fFlagSubTabFixMissingProfileWidget then
		v24 = nil
	end

	local v65 = {
		sideMarginOverride = 0,
		useGridPageLayout = v24,
		enableHeaderImageBackground = fFlagEnableClassicThemeHeaderBackground and true or nil,
		profileSource = 0
	}
	local v66

	if fFlagSubTabFixMissingProfileWidget and fFlagLuaAppEnableChartsPageProfileLink then
		if routeName == appPage.Games then
			v66 = sources.ChartsPageSelfWidget
		elseif fFlagAppIaHomeShowCampaignTab and routeName == appPage.Campaign then
			v66 = sources.CampaignPageSelfWidget
		else
			v66 = sources.HomePageSelfWidget
		end
	end

	v65.profileSource = v66
	local children2 = {
		UIListLayout = v57,
		AppHeaderBar = createElement4(defineFastFlag and "TextButton" or module8 and "Frame" or view, v59, {
			PersonalizationTopBar = createElement5(module4, v65)
		}),
		SubTabs = 0
	}

	local createElement6 = React.createElement
	local v69 = if module8 then Enum.AutomaticSize.Y else nil
	local v68 = {}
	v68.AutomaticSize = v69
	v68.BackgroundTransparency = module8 and 1 or nil

	if not module9 then
		v33 = nil
	end

	v68.Position = v33
	local v70 = if module8 then UDim2.fromScale(1, 0) else nil
	v68.Size = v70
	v68.tag = not module8 and "size-full-0 auto-y" or nil
	v68.LayoutOrder = 2
	v68.ref = if module9 then v32 else nil
	local absoluteSize2 = React.Change.AbsoluteSize

	if not module9 then
		v32 = nil
	end

	v68[absoluteSize2] = v32

	local createElement7 = React.createElement
	local v74 = {
		activeTabId = routeName,
		onActivated = v14,
		tabs = v20,
		size = 0,
		fillBehavior = 0,
		testId = "--discovery-home-subtabs"
	}

	local v75 = if fFlagSubTabSizeSmall then inputSize.Small else inputSize.Medium
	v74.size = v75
	v74.fillBehavior = v25
	children2.SubTabs = createElement6(module8 and "Frame" or view, v68, {
		Tabs = createElement7(tabs, v74)
	})
	local children = {
		UIListLayout = v44,
		HeaderFocusRoot = createElement2(focusNavigableSurfaceWrapper, v46, {
			StatusBarBackground = v48,
			HeaderBackground = v49,
			Header = createElement3(module8 and "Frame" or view, v51, children2)
		}),
		HomeSubTabNavigator = 0,
		CampaignEndRedirect = 0
	}

	local createElement8 = React.createElement
	local v77 = { navigation = p2.navigation, screenProps = 0 }
	local v78

	if fFlagAppIaScrollAway then
		v78 = {
			headerHeight = state2,
			headerHeightBinding = v31,
			scrollAwayHeight = 0,
			subTabsBottomBinding = 0
		}

		if not module9 then
			v34 = nil
		end

		v78.scrollAwayHeight = v34

		if not module9 then
			v35 = nil
		end

		v78.subTabsBottomBinding = v35
	end

	v77.screenProps = v78
	children.HomeSubTabNavigator = createElement8(v6, v77)

	local v79 = if fFlagCampaignHideTabAtEnd and v19 then React.createElement(CampaignEndRedirect, {
		navigation = p2.navigation
	}) else nil
	children.CampaignEndRedirect = v79
	return (createElement(module8 and "Frame" or view, v40, children))
end)

forwardRef.router = v6.router

return forwardRef
