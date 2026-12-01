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
local module = require("@luauforge/bundled/efh")
local useDeviceInsets = require("@game/CorePackages/Workspace/Packages/Responsive").useDeviceInsets
local formFactor = require("@luauforge/bundled/dNM").Enums.FormFactor
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
require("@game/CorePackages/Workspace/Packages/Navigation")
local module2 = require("@luauforge/bundled/eqd")
local focusNavigableSurfaceWrapper = module2.FocusNavigableSurfaceWrapper
local focusNavigableSurfaceIdentifierEnum = module2.FocusNavigableSurfaceIdentifierEnum
local appNotificationService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppNotificationService
local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").useAppPolicy

local module3 = require("@luauforge/bundled/iad")

local module4 = require("@luauforge/bundled/ibb")

local compositionTags = require("@luauforge/bundled/hay").CompositionTags
local module5 = require("@luauforge/bundled/dRO")
local visibilityControl = module5.VisibilityControl
local sources = require("@luauforge/bundled/ejZ").Analytics.Enums.Sources

local flyoutSidePanelIXP = require("@luauforge/bundled/dSc").FlyoutSidePanelIXP

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagAppIaHomeSubTabAnalytics = SharedFlags.FFlagAppIaHomeSubTabAnalytics
local fFlagAppIaStatusBar = SharedFlags.FFlagAppIaStatusBar
local fFlagFixHomeHeaderForDeviceSafeInsets = SharedFlags.FFlagFixHomeHeaderForDeviceSafeInsets
local fFlagLuaAppEnableChartsPageProfileLink = SharedFlags.FFlagLuaAppEnableChartsPageProfileLink
local fFlagSubTabFixMissingProfileWidget = SharedFlags.FFlagSubTabFixMissingProfileWidget
local fFlagSubTabNavigationTTITracking = SharedFlags.FFlagSubTabNavigationTTITracking
local fFlagAppIaHomeShowCampaignTab = SharedFlags.FFlagAppIaHomeShowCampaignTab
local fFlagEnableIsChartsInSubTab = SharedFlags.FFlagEnableIsChartsInSubTab

local campaignEligibility = if fFlagAppIaHomeShowCampaignTab then require("@luauforge/bundled/fTg").CampaignEligibility else nil

local defineFastFlag = game:DefineFastFlag("AppHeaderBarSinkInput", false)
local module7 = require("@luauforge/bundled/ibR")
local defineFastFlag2 = game:DefineFastFlag("AppIaHomeSubTabUnderlineFix", false)
local module8 = require("@luauforge/bundled/ibS")

local module9 = require("@luauforge/bundled/ibT")

local module10 = require("@luauforge/bundled/ibU")
local fFlagAppIaHomeSubTabScrollAwayFull = SharedFlags.FFlagAppIaHomeSubTabScrollAwayFull
local fFlagSubTabSizeSmall = SharedFlags.FFlagSubTabSizeSmall
local fFlagEnableClassicThemeHeaderBackground = SharedFlags.FFlagEnableClassicThemeHeaderBackground
local fFlagAppThemeHalloween2026HomeBackground = SharedFlags.FFlagAppThemeHalloween2026HomeBackground
local module11 = require("@luauforge/bundled/fRE")
local module12 = require("@luauforge/bundled/fRi")

local module13 = require("@luauforge/bundled/iag")
local module14 = require("@luauforge/bundled/ibQ")
local module15 = require("@luauforge/bundled/eqj")

local v5 = if module14 then require("@luauforge/bundled/ibP") else nil

local fFlagAppIaHomeCampaignTabNewBadge = SharedFlags.FFlagAppIaHomeCampaignTabNewBadge
local badgeVariant = if fFlagAppIaHomeCampaignTabNewBadge then Foundation.Enums.BadgeVariant else nil
local useCampaignTabNewBadge

if fFlagAppIaHomeCampaignTabNewBadge then
	useCampaignTabNewBadge = require("@luauforge/bundled/fTg").Hooks.useCampaignTabNewBadge
else
	useCampaignTabNewBadge = nil
end

local trackStart

if fFlagSubTabNavigationTTITracking then
	trackStart = require("@luauforge/bundled/fLX").TimeToInteractiveTracker.trackStart
else
	trackStart = nil
end

local v6 = module4()
local v7

if fFlagAppIaHomeSubTabAnalytics then
	v7 = {}
	v7[appPage.Home] = Enum.AppShellActionType.TapHomePageTab
	v7[appPage.Games] = Enum.AppShellActionType.TapGamePageTab
else
	v7 = nil
end

if module14 then
	v7[appPage.Campaign] = Enum.AppShellActionType.TapCampaignPageTab
end

local function fn(p2)
	return module.GetDisplayStore(p2).getTopBarHeight(p2)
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

			if module14 then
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

	if defineFastFlag2 then
		local useMemo = React.useMemo
		local function fn3()
			local v19 = {
				{ id = appPage.Home, text = v8.ForYou }
			}

			if not fFlagEnableIsChartsInSubTab or flyoutSidePanelIXP.isChartsInSubTab() then
				table.insert(v19, { id = appPage.Games, text = v8.Charts })
			end

			if fFlagAppIaHomeShowCampaignTab and v17 then
				local v20 = {
					id = appPage.Campaign,
					text = v16,
					trailing = if fFlagAppIaHomeCampaignTabNewBadge then v11 else nil
				}
				table.insert(v19, v20)
			end

			return v19
		end

		local forYou = v8.ForYou
		local charts = v8.Charts
		local v20 = if fFlagAppIaHomeShowCampaignTab then v17 else nil
		local v21 = if fFlagAppIaHomeShowCampaignTab then v16 else nil
		v18 = useMemo(fn3, {
			forYou,
			charts,
			v20,
			v21,
			if fFlagAppIaHomeCampaignTabNewBadge then v11 else nil
		})
	else
		v18 = {
			{ id = appPage.Home, text = v8.ForYou }
		}
	end

	if
		(not fFlagEnableIsChartsInSubTab or flyoutSidePanelIXP.isChartsInSubTab())
		and not defineFastFlag2
	then
		table.insert(v18, { id = appPage.Games, text = v8.Charts })
	end

	if fFlagAppIaHomeShowCampaignTab and v17 and v16 and not defineFastFlag2 then
		local v19 = {
			id = appPage.Campaign,
			text = v16,
			trailing = if fFlagAppIaHomeCampaignTabNewBadge then v11 else nil
		}
		table.insert(v18, v19)
	end

	local v19 = useDesignTokens()
	local v20 = nil
	local v21 = nil
	local ref2 = nil
	local v22 = nil

	if module13 then
		v22 = module15.useThemeBackground() ~= nil
	elseif fFlagAppThemeHalloween2026HomeBackground and not module13 then
		v20 = module11.useHomeThemeBackgroundImage()
		local v23
		v21, v23 = React.useBinding(UDim2.fromScale(1, 0))

		ref2 = React.useRef(nil)

		React.useEffect(function()
			local parent = if ref2.current then ref2.current.Parent else nil

			if not (parent and parent:IsA("GuiObject")) then
				return nil
			end

			local function updateSize()
				v23(UDim2.fromOffset(parent.AbsoluteSize.X, parent.AbsoluteSize.Y))
			end

			v23(UDim2.fromOffset(parent.AbsoluteSize.X, parent.AbsoluteSize.Y))

			local absoluteSizeChangedConnection = parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateSize)
			return function()
				absoluteSizeChangedConnection:Disconnect()
			end
		end, { v20 })
	end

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

	local v28 = if module8 then useSignalState(fn) else nil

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

	if module8 then
		local v38 = useTokens()
		local v39

		if module9 then
			v39 = (if fFlagSubTabSizeSmall then v38.Padding.Small else v38.Padding.Medium) * 2 + v38.Size.Size_600
		else
			v39 = 0
		end

		local state3, setState = React.useState(v39)
		v32 = React.useCallback(function(p3)
			if p3 then
				if module10 and p3.AbsoluteSize.Y == 0 then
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
			if fFlagAppIaScrollAway and module5.getScrollAwayEnabled() then
				v36 = visibilityControl.getHeaderBinding():map(function(p3)
					return UDim2.new(0, 0, 0, (p3 - 1) * state3)
				end)
			else
				v36 = UDim2.fromScale(0, 0)
			end
		end

		if fFlagAppIaScrollAway and module5.getScrollAwayEnabled() then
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
	local v41 = if module7 then v19.LuaApps.App.Page.BackgroundColor else nil

	local v42 = if module7 then v22 and 1 or v19.LuaApps.App.Page.BackgroundTransparency else nil
	local v40 = {
		BackgroundColor3 = v41,
		BackgroundTransparency = v42,
		BorderSizePixel = module7 and 0 or nil,
		Size = 0,
		backgroundStyle = 0,
		tag = 0,
		ref = 0
	}

	local v43 = if module7 then UDim2.fromScale(1, 1) else nil
	v40.Size = v43
	v40.backgroundStyle = not module7 and {
		Color3 = v19.LuaApps.App.Page.BackgroundColor,
		Transparency = v22 and 1 or v19.LuaApps.App.Page.BackgroundTransparency
	} or nil

	v40.tag = not module7 and {
		["size-full"] = true,
		col = not fFlagAppIaScrollAway
	} or nil

	v40.ref = ref

	local v44 = if v20 then React.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = -2,
		Size = UDim2.fromScale(1, 0),
		ZIndex = 0,
		ref = ref2
	}, {
		Image = React.createElement(module11.HomeThemeBackgroundImage, {
			image = v20,
			Size = v21
		})
	}) else nil

	local v45 = if module7 and not fFlagAppIaScrollAway then React.createElement("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder
	}) else nil

	local createElement2 = React.createElement
	local v47 = {
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.HeaderView,
		frameProps = {
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = module7 and -1 or nil,
			Size = UDim2.fromScale(1, 0),
			ZIndex = 2
		}
	}
	local v49

	if fFlagAppIaStatusBar then
		local createElement3 = React.createElement

		local v52 = if module7 then v19.LuaApps.App.Page.BackgroundColor else nil

		if v20 or v22 then
			v38 = 0
		elseif not (fFlagEnableClassicThemeHeaderBackground and module7) then
			v38 = nil
		end

		local v51 = {
			BackgroundColor3 = v52,
			BackgroundTransparency = v38,
			BorderSizePixel = module7 and 0 or nil,
			backgroundStyle = not module7 and {
				Color3 = v19.LuaApps.App.Page.BackgroundColor,
				Transparency = 0
			} or nil,
			ClipsDescendants = (v20 or v22) and true or nil,
			Position = 0,
			Size = 0,
			ZIndex = 2
		}

		local v53 = if fFlagFixHomeHeaderForDeviceSafeInsets then UDim2.fromOffset(0, -v27) else nil
		v51.Position = v53

		v51.Size = UDim2.new(1, 0, 0, v26 + (not fFlagFixHomeHeaderForDeviceSafeInsets and 0 or v27))
		local v55

		if v20 then
			local createElement4 = React.createElement
			local homeThemeBackgroundImage = module11.HomeThemeBackgroundImage

			local v57 = if fFlagFixHomeHeaderForDeviceSafeInsets then UDim2.fromOffset(0, v27) else nil
			v55 = createElement4(homeThemeBackgroundImage, {
				image = v20,
				Position = v57,
				Size = v21
			})
		end

		local v56 = if v22 then React.createElement(module15.ThemeBackgroundHeaderSlot) else nil
		v49 = createElement3(module7 and "Frame" or view, v51, {
			ThemeBackgroundImage = v55,
			ThemeBackgroundSlot = v56
		})
	end

	local v50

	if module8 then
		local createElement3 = React.createElement
		local v52 = {
			AnchorPoint = Vector2.new(0, 1),
			BackgroundColor3 = v19.LuaApps.App.Page.BackgroundColor,
			BorderSizePixel = 0,
			ClipsDescendants = (v20 or v22) and true or nil,
			Position = v35,
			Size = UDim2.new(1, 0, 0, state2),
			ZIndex = 0
		}
		local v54

		if v20 then
			v54 = React.createElement(module11.HomeThemeBackgroundImage, {
				image = v20,
				Size = v21,
				Position = v35:map(function(p3)
					return UDim2.fromOffset(0, state2 - p3.Y.Offset)
				end)
			})
		end

		local v55 = if v22 then React.createElement(module15.ThemeBackgroundHeaderSlot) else nil
		v50 = createElement3("Frame", v52, {
			ThemeBackgroundImage = v54,
			ThemeBackgroundSlot = v55
		})
	end

	local createElement3 = React.createElement

	local v53 = if not (module8 or not module7) then Enum.AutomaticSize.Y else nil

	local v54 = if module7 then v19.LuaApps.App.Page.BackgroundColor else nil
	local v52 = {
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		["AutomaticSize"] = nil,
		AutomaticSize = v53,
		BackgroundColor3 = v54,
		BackgroundTransparency = module8 and 1 or nil,
		BorderSizePixel = module7 and 0 or nil
	}
	local udim

	if module8 then
		udim = UDim2.new(1, 0, 0, state2)
	elseif module7 then
		udim = UDim2.fromScale(1, 0)
	end

	v52.Size = udim

	local absoluteSize = React.Change.AbsoluteSize
	local v55 = if not (module8 or not (module7 and fFlagAppIaScrollAway)) then v30 else nil
	v52[absoluteSize] = v55

	local tag = React.Tag
	local v56 = if module7 then compositionTags.ContentRegion.Header else nil
	v52[tag] = v56

	local v57 = if not module7 then `col size-full-0 auto-y {compositionTags.ContentRegion.Header}` else nil
	v52.tag = v57

	v52.backgroundStyle = not module7
		and { Color3 = v19.LuaApps.App.Page.BackgroundColor, Transparency = 0 }
		or nil

	if module7 or not fFlagAppIaScrollAway then
		v30 = nil
	end

	v52.onAbsoluteSizeChanged = v30

	local v58 = if not (module8 or not module7) then React.createElement("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder
	}) else nil

	local createElement4 = React.createElement

	local v61 = if not (module8 or not (module7 or defineFastFlag)) then Enum.AutomaticSize.Y else nil
	local v60 = {
		AutomaticSize = v61,
		BackgroundTransparency = (module7 or defineFastFlag) and 1 or nil,
		Position = 0,
		Size = 0,
		tag = 0,
		LayoutOrder = 1,
		Text = 0,
		AutoButtonColor = 0,
		Selectable = 0
	}

	if not fFlagAppIaHomeSubTabScrollAwayFull then
		v36 = if module8 then UDim2.fromScale(0, 0) else nil
	end

	v60.Position = v36
	local udim2

	if module8 then
		udim2 = UDim2.new(1, 0, 0, v28)
	elseif module7 or defineFastFlag then
		udim2 = UDim2.fromScale(1, 0)
	end

	v60.Size = udim2

	v60.tag = not (module7 or defineFastFlag) and "size-full-0 auto-y" or nil

	v60.Text = defineFastFlag and "" or nil
	v60.AutoButtonColor = if defineFastFlag then false else nil
	v60.Selectable = if defineFastFlag then false else nil

	local createElement5 = React.createElement

	if not fFlagSubTabFixMissingProfileWidget then
		v24 = nil
	end

	local v66 = {
		sideMarginOverride = 0,
		useGridPageLayout = v24,
		enableHeaderImageBackground = fFlagEnableClassicThemeHeaderBackground and true or nil,
		transparentBackground = v20 and true or nil,
		profileSource = 0
	}
	local v67

	if fFlagSubTabFixMissingProfileWidget and fFlagLuaAppEnableChartsPageProfileLink then
		if routeName == appPage.Games then
			v67 = sources.ChartsPageSelfWidget
		elseif fFlagAppIaHomeShowCampaignTab and routeName == appPage.Campaign then
			v67 = sources.CampaignPageSelfWidget
		else
			v67 = sources.HomePageSelfWidget
		end
	end

	v66.profileSource = v67
	local children2 = {
		UIListLayout = v58,
		AppHeaderBar = createElement4(defineFastFlag and "TextButton" or module7 and "Frame" or view, v60, {
			PersonalizationTopBar = createElement5(module3, v66)
		}),
		SubTabs = 0
	}

	local createElement6 = React.createElement
	local v70 = if module7 then Enum.AutomaticSize.Y else nil
	local v69 = {}
	v69.AutomaticSize = v70
	v69.BackgroundTransparency = module7 and 1 or nil

	if not module8 then
		v33 = nil
	end

	v69.Position = v33
	local v71 = if module7 then UDim2.fromScale(1, 0) else nil
	v69.Size = v71
	v69.tag = not module7 and "size-full-0 auto-y" or nil
	v69.LayoutOrder = 2
	v69.ref = if module8 then v32 else nil
	local absoluteSize2 = React.Change.AbsoluteSize

	if not module8 then
		v32 = nil
	end

	v69[absoluteSize2] = v32

	local createElement7 = React.createElement
	local v75 = {
		activeTabId = routeName,
		onActivated = v14,
		tabs = v18,
		size = 0,
		fillBehavior = 0,
		testId = "--discovery-home-subtabs"
	}

	local v76 = if fFlagSubTabSizeSmall then inputSize.Small else inputSize.Medium
	v75.size = v76
	v75.fillBehavior = v25
	children2.SubTabs = createElement6(module7 and "Frame" or view, v69, {
		Tabs = createElement7(tabs, v75)
	})
	local children = {
		ThemeBackground = v44,
		UIListLayout = v45,
		HeaderFocusRoot = createElement2(focusNavigableSurfaceWrapper, v47, {
			StatusBarBackground = v49,
			HeaderBackground = v50,
			Header = createElement3(module7 and "Frame" or view, v52, children2)
		}),
		HomeSubTabNavigator = 0
	}

	local createElement8 = React.createElement
	local v78 = { navigation = p2.navigation, screenProps = 0 }
	local v79

	if fFlagAppIaScrollAway then
		v79 = {
			headerHeight = state2,
			headerHeightBinding = v31,
			scrollAwayHeight = 0,
			subTabsBottomBinding = 0
		}

		if not module8 then
			v34 = nil
		end

		v79.scrollAwayHeight = v34

		if not module8 then
			v35 = nil
		end

		v79.subTabsBottomBinding = v35
	end

	v78.screenProps = v79
	children.HomeSubTabNavigator = createElement8(v6, v78)
	local element = createElement(module7 and "Frame" or view, v40, children)

	if fFlagAppThemeHalloween2026HomeBackground and not module13 then
		return React.createElement(module12.Provider, { value = v20 }, element)
	end

	return element
end)

forwardRef.router = v6.router

return forwardRef
