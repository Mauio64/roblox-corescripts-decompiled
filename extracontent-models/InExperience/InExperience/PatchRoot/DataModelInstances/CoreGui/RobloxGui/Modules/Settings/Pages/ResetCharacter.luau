local AvatarEditorService = game:GetService("AvatarEditorService")
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")

local Utility = require(RobloxGui.Modules.Settings.Utility)
local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)

local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject

local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local Input = Responsive.Input
local useLastInput = Responsive.useLastInput

local InExperienceLocales = require(CorePackages.Workspace.Packages.InExperienceLocales)
local Localization = InExperienceLocales.Localization
local Localization2 = require(CorePackages.Workspace.Packages.Localization)
local LocalizationProvider = Localization2.LocalizationProvider
local Localization3 = require(CorePackages.Workspace.Packages.Localization)
local useLocalization = Localization3.Hooks.useLocalization

local Foundation = require(CorePackages.Packages.Foundation)

local Chrome = require(CorePackages.Workspace.Packages.Chrome)
local enabled = Chrome.Enabled()
local Service

if enabled then
	Service = require(RobloxGui.Modules.Chrome.Service)
else
	Service = nil
end

local Constants

if enabled then
	Constants = require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants)
else
	Constants = nil
end

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)

RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
local FFlagResponsiveUnitsDeprecateTenFoot = SharedFlags.FFlagResponsiveUnitsDeprecateTenFoot
local TenFootInterface = require(RobloxGui.Modules.TenFootInterface)
local textheadinglarge = TenFootInterface:IsEnabled() and not FFlagResponsiveUnitsDeprecateTenFoot

local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagChromeShortcutRemoveLeaveOnRespawnPage = SharedFlags.FFlagChromeShortcutRemoveLeaveOnRespawnPage
local FFlagRespawnActionChromeShortcutTelemetry = require(RobloxGui.Modules.Chrome.Flags.FFlagRespawnActionChromeShortcutTelemetry)
local FFlagConfirmationButtonsUseGreyButtons = require(RobloxGui.Modules.Settings.Flags.FFlagConfirmationButtonsUseGreyButtons)

local Constants2 = require(RobloxGui.Modules:WaitForChild("InGameMenu"):WaitForChild("Resources"):WaitForChild("Constants"))

local focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)

local FoundationProvider = Foundation.FoundationProvider
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View

local function ResetCharacterButtonsContainer(p)
	local ref = React.useRef(nil)

	local v = useLastInput()
	local v2 = useFocusGuiObject()

	local v3 = useLocalization({
		ConfirmResetCharacter = Constants2.ConfirmResetCharacterLocalizedKey,
		ResetCharacter = Constants2.RespawnLocalizedKey,
		DontResetCharacter = Constants2.DontResetCharacterLocalizedKey
	})

	React.useEffect(function()
		if v == Input.Touch then
			v2(nil)
		else
			v2(ref.current)
		end
	end, { v, v2 })

	local onActivated = React.useCallback(function()
		p.dontResetCharFromButton(Utility:IsUsingGamepad())
	end, { Utility, p.dontResetCharFromButton })

	local createElement = React.createElement
	local v4 = {
		Position = UDim2.new(0, 0, 0, textheadinglarge and 100 or 0),
		tag = "size-full-0 auto-y col"
	}

	local v5 = {
		ResetCharacterText = React.createElement(Text, {
			Text = v3.ConfirmResetCharacter,
			Size = UDim2.new(1, 0, 0, Utility:IsSmallTouchScreen() and 100 or 200),
			LayoutOrder = 1,
			tag = {
				["text-wrap"] = true,
				["text-heading-medium"] = not (Utility:IsSmallTouchScreen() or textheadinglarge),
				["text-heading-small"] = Utility:IsSmallTouchScreen(),
				["text-heading-large"] = textheadinglarge
			}
		}),
		ButtonsContainer = 0
	}

	local createElement2 = React.createElement

	local createElement3 = React.createElement
	local v6 = {
		text = v3.ResetCharacter,
		size = InputSize.Large,
		variant = 0,
		width = 0,
		LayoutOrder = 1,
		ref = 0,
		onActivated = 0
	}
	local variant

	if FFlagConfirmationButtonsUseGreyButtons then
		variant = ButtonVariant.Standard
	else
		variant = ButtonVariant.SoftEmphasis
	end

	v6.variant = variant
	v6.width = UDim.new(0, textheadinglarge and 300 or 200)

	v6.ref = ref
	v6.onActivated = p.onResetFunction
	v5.ButtonsContainer = createElement2(
		View,
		{ LayoutOrder = 2, tag = "size-full-0 auto-y row align-x-center gap-xlarge wrap" },
		{
			ResetCharacterButton = createElement3(Button, v6),
			DontResetCharacterButton = React.createElement(Button, {
				text = v3.DontResetCharacter,
				size = InputSize.Large,
				variant = ButtonVariant.Subtle,
				width = UDim.new(0, textheadinglarge and 300 or 200),
				LayoutOrder = 2,
				onActivated = onActivated
			})
		}
	)
	return createElement(View, v4, v5)
end

local function ResetCharacterContainer(p)
	local localization = Localization.new(LocalizationService.RobloxLocaleId)

	return React.createElement(LocalizationProvider, { localization = localization }, {
		FoundationProvider = React.createElement(FoundationProvider, {
			colorMode = Foundation.Enums.ColorMode.Dark
		}, {
			FocusNavigationProvider = React.createElement(
				ReactFocusNavigation.FocusNavigationContext.Provider,
				{ value = focusNavigationService },
				{
					ResetCharacterButtonsContainer = React.createElement(ResetCharacterButtonsContainer, p)
				}
			)
		})
	})
end

local function Initialize()
	local SettingsPageFactory = require(RobloxGui.Modules.Settings.SettingsPageFactory)
	local newPage = SettingsPageFactory:CreateNewPage()

	function newPage.DontResetCharFunc(p)
		RbxAnalyticsService:SetRBXEventStream(
			Constants2.AnalyticsTargetName,
			Constants2.AnalyticsInGameMenuName,
			Constants2.AnalyticsRespawnCharacterName,
			{ confirmed = Constants2.AnalyticsCancelledName, universeid = tostring(game.GameId) }
		)

		if newPage.HubRef then
			newPage.HubRef:PopMenu(p, true)
		end
	end
	function newPage.DontResetCharFromHotkey(_, p, p2)
		if p == Enum.UserInputState.Begin then
			local v = p2.UserInputType == Enum.UserInputType.Gamepad1
				or p2.UserInputType == Enum.UserInputType.Gamepad2
				or p2.UserInputType == Enum.UserInputType.Gamepad3
				or p2.UserInputType == Enum.UserInputType.Gamepad4

			newPage.DontResetCharFunc(v)
		end
	end
	function newPage.DontResetCharFromButton(p)
		newPage.DontResetCharFunc(p)
	end

	newPage.TabHeader = nil

	newPage.Page.Name = "ResetCharacter"
	newPage.ShouldShowBottomBar = false
	newPage.ShouldShowHubBar = false

	local function fn(p)
		local localPlayer = Players.LocalPlayer

		if localPlayer then
			local character = localPlayer.Character

			local humanoid = character and character:FindFirstChild("Humanoid")

			if humanoid then
				humanoid.Health = 0
			end
		end

		local joined = {
			confirmed = Constants2.AnalyticsConfirmedName,
			universeid = tostring(game.GameId)
		}

		if FFlagRespawnActionChromeShortcutTelemetry and p and type(p) == "table" and p.resetTelemetryFields then
			joined = Cryo.Dictionary.join(joined, p.resetTelemetryFields)
		end

		RbxAnalyticsService:SetRBXEventStream(
			Constants2.AnalyticsTargetName,
			Constants2.AnalyticsInGameMenuName,
			Constants2.AnalyticsRespawnCharacterName,
			joined
		)
		RbxAnalyticsService:ReportCounter("InGameMenu-ResetCharacter")
	end

	newPage.ResetBindable = true

	local function onResetFunction(p)
		AvatarEditorService:BustAvatarFetchCache()

		if newPage.ResetBindable == true then
			fn(p)
		elseif newPage.ResetBindable then
			newPage.ResetBindable:Fire()
		end

		if newPage.HubRef then
			newPage.HubRef:SetVisibility(false, true)
		end
	end

	if FFlagEnableConsoleExpControls then
		newPage.ResetFunction = onResetFunction
	end

	function newPage.RenderPage()
		newPage.PageRoot = ReactRoblox.createRoot(newPage.Page)
		newPage.PageRoot:render(React.createElement(ResetCharacterContainer, {
			onResetFunction = onResetFunction,
			dontResetCharFromButton = newPage.DontResetCharFromButton
		}))
	end

	function newPage.UnmountPage()
		if newPage.PageRoot then
			newPage.PageRoot:unmount()
		end
	end

	newPage.Page.Size = UDim2.new(1, 0, 0, 0)

	return newPage
end

local initialize = Initialize()
local v = false

initialize.Displayed.Event:connect(function()
	v = true
	initialize.RenderPage()

	if FFlagEnableConsoleExpControls then
		if enabled then
			if FFlagChromeShortcutRemoveLeaveOnRespawnPage then
				Service:setShortcutBar(Constants.TILTMENU_RESPAWN_DIALOG_SHORTCUTBAR_ID)
			else
				Service:setShortcutBar(Constants.TILTMENU_DIALOG_SHORTCUTBAR_ID)
			end
		end
	else
		ContextActionService:BindCoreAction(
			"ResetCharacterAction",
			initialize.DontResetCharFromHotkey,
			false,
			Enum.KeyCode.ButtonB
		)
	end
end)

initialize.Hidden.Event:connect(function()
	v = false
	initialize.UnmountPage()
	ContextActionService:UnbindCoreAction("ResetCharacterAction")
end)

function initialize.SetResetCallback(_, resetBindable)
	if resetBindable == false and v then
		initialize.HubRef:PopMenu(nil, true)
	end

	initialize.ResetBindable = resetBindable
end

return initialize
