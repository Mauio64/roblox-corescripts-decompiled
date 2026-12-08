local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local compositionTags = require("@luauforge/bundled/hiI").CompositionTags
local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/RoactServiceTags")
local appSessionService = RoactServiceTags.AppSessionService
local appNotificationService = RoactServiceTags.AppNotificationService
local sessionType = require("@luauforge/bundled/fMT").SessionType
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local getTestId = require("@game/CorePackages/Workspace/Packages/RoactUtils").getTestId
local module2 = require("@luauforge/bundled/dZW")

local module3 = require("@luauforge/bundled/ijB")
local module4 = require("@luauforge/bundled/fMK")
local module5 = require("@luauforge/bundled/fOP")
local module6 = require("@luauforge/deferred/ijG")
local module7 = require("@luauforge/deferred/ijH")
local module8 = require("@luauforge/bundled/ikW")

local flyoutSidePanelIXP = require("@luauforge/bundled/eaj").FlyoutSidePanelIXP
local sources = require("@luauforge/bundled/euh").Analytics.Enums.Sources

local module9 = require("@luauforge/bundled/guW")
local chartsContentEntryPoint = module9.ChartsContentEntryPoint
local chartsConstants = module9.ChartsConstants
local chartsPageSession = module9.ChartsPageSession

local module10 = require("@luauforge/bundled/epq")
local useUiStatus = module10.useUiStatus
local uiStatus = module10.UiStatus

local useTTINavigationTracking = require("@luauforge/bundled/fTk").useTTINavigationTracking

local module11 = require("@luauforge/bundled/fQe")
local promptsHandler = module11.PromptsHandler
local promptsEntryPoint = module11.PromptsEntryPoint

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab
local fFlagSubTabAddDesktopTopMargin = SharedFlags.FFlagSubTabAddDesktopTopMargin
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagLuaAppEnableChartsPageProfileLink = SharedFlags.FFlagLuaAppEnableChartsPageProfileLink
local fFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local fFlagLuaAppLogChartsAppPageExposure = SharedFlags.FFlagLuaAppLogChartsAppPageExposure
local fFlagSubTabNavigationTTITracking = SharedFlags.FFlagSubTabNavigationTTITracking
local fFlagEnableIsChartsInSubTab = SharedFlags.FFlagEnableIsChartsInSubTab
local useThemeBackground = require("@luauforge/bundled/eAs").useThemeBackground

local defineFastFlag = game:DefineFastFlag("SduiChartsPagePromptsHandlerEnabled", false)

local function SduiChartsPage(p2)
	if fFlagSubTabNavigationTTITracking then
		useTTINavigationTracking("NavigateTo_Games")
	end

	if fFlagLuaAppLogChartsAppPageExposure then
		module7()
	end

	local v5 = useRoactService(appSessionService)
	local v6 = useRoactService(appNotificationService)

	React.useEffect(function()
		if v5 == nil then
			return nil
		end

		local signal = chartsPageSession:GetSignal()
		return Signals.createEffect(function(p3)
			local v7 = signal(p3)

			if v7 == "" then
				return
			end

			v5:SetSession(
				sessionType.StructuralIdentifier.Level1,
				sessionType.StructuralIdentifier.DiscoverPageSessionInfo,
				sessionType.StructuralIdentifier.DiscoverPageSessionInfo
			)

			v5:SetMetadata(
				sessionType.StructuralIdentifier.DiscoverPageSessionInfo,
				sessionType.Metadata.DiscoverPage.DiscoverSessionId,
				v7
			)
		end)
	end, { v5 })

	local v7 = useUiStatus(chartsConstants.ConfigKey)
	React.useEffect(function()
		if v6 and v7 == uiStatus.Resolved then
			v6:ActionEnabled(Enum.AppShellActionType.GamePageLoaded)
		end
	end, { v6, v7 })
	local v8

	if fFlagLuaAppEnableChartsPageProfileLink or fFlagSubTabAddDesktopTopMargin then
		v8 = module5(function(p3)
			return p3.useGridPageLayout()
		end)
	end

	local v9 = useTokens()
	local color3 = v9.Color.Surface.Surface_0.Color3
	local transparency = v9.Color.Surface.Surface_0.Transparency

	local v10 = fFlagAppIaHomeSubTab and flyoutSidePanelIXP.isHomeSubTabEnabled()

	if fFlagEnableIsChartsInSubTab then
		v10 = v10 and flyoutSidePanelIXP.isChartsInSubTab()
	end

	local v11 = useThemeBackground() ~= nil
	local v12 = v11 and 1 or transparency
	local v13 = React.useMemo(function()
		if v11 then
			return { Color3 = color3, Transparency = 1 }
		end

		return nil
	end, { v11, color3 })

	local v14 = module6()

	local v15 = useSelector(function(p3)
		return p3.TopBar.topBarHeight
	end)

	local v16 = fFlagAppIaScrollAway and module2.getScrollAwayEnabled()

	if v10 and p2.screenProps then
		v15 = p2.screenProps.headerHeight
	elseif not v16 then
		v15 = nil
	end

	local v18 = if fFlagEnableIsChartsInSubTab then v10 else nil
	local topMargin = module8(v18).topMargin

	local subTabsBottomBinding = if v10 and p2.screenProps then p2.screenProps.subTabsBottomBinding else nil

	local v19 = React.useMemo(function()
		if subTabsBottomBinding then
			return subTabsBottomBinding:map(function(p3)
				return p3.Y.Offset
			end)
		end

		return nil
	end, { subTabsBottomBinding })

	local v20 = React.useMemo(function()
		if v16 and v15 and v15 > 0 then
			if v10 and v19 == nil then
				return nil
			end

			return { scrollAwayHeight = v15, headerHeightBinding = v19 }
		end

		return nil
	end, { v16, v15, v19, v10 })

	local createElement = React.createElement
	local v22 = {
		["Size"] = nil,
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = color3,
		BackgroundTransparency = v12,
		BorderSizePixel = 0
	}

	local tag = React.Tag
	local v23 = if fFlagLuaAppAddTestIdsForArrow then getTestId("page-discover") else nil
	v22[tag] = v23
	local v25

	if not v10 then
		local createElement2 = React.createElement
		local v27 = {
			tag = compositionTags.ContentRegion.Header,
			titleText = v14,
			useGridPageLayout = 0,
			profileSource = 0,
			sideMarginOverride = 0,
			zIndexOverride = 3
		}

		if not fFlagLuaAppEnableChartsPageProfileLink then
			v8 = nil
		end

		v27.useGridPageLayout = v8

		local v28 = if fFlagLuaAppEnableChartsPageProfileLink then sources.ChartsPageSelfWidget else nil
		v27.profileSource = v28
		v25 = createElement2(module3, v27)
	end

	local createElement2 = React.createElement
	local v26 = if v10 then module4.PageWrapper else module4.PageContent
	local v24 = {
		TopBar = v25,
		Content = createElement2(
			v26,
			{ BackgroundColor3 = color3, BackgroundTransparency = v12, ZIndex = 1 },
			{
				ChartsContent = React.createElement(chartsContentEntryPoint, {
					navigation = p2.navigation,
					pageTopPadding = v15,
					feedTopMargin = topMargin,
					scrollAway = v20,
					backgroundStyle = v13
				})
			}
		),
		Prompts = 0
	}

	local v27 = if defineFastFlag then React.createElement(promptsHandler, {
		entryPoint = promptsEntryPoint.ChartsLaunch
	}) else nil
	v24.Prompts = v27
	return createElement("Frame", v22, v24)
end

return SduiChartsPage
