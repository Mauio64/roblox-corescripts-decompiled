local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")

local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Foundation = require(CorePackages.Packages.Foundation)
local LinkingProtocol = require(CorePackages.Workspace.Packages.LinkingProtocol)
local linkingProtocol = LinkingProtocol.LinkingProtocol
local Localization = require(CorePackages.Workspace.Packages.Localization)
local useLocalization = Localization.Hooks.useLocalization

local BuildModeLaunch = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.BuildModeLaunch)

local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local SettingsShowSignal = CoreScriptsCommon.SettingsShowSignal
local GetPlaytestModeStore = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon.GetPlaytestModeStore)

local ChromeUtils = require(RobloxGui.Modules.Chrome.ChromeShared.Service.ChromeUtils)
local ObservableValue = ChromeUtils.ObservableValue

local useIsPlaytestMode = require(RobloxGui.Modules.Chrome.ChromeShared.Hooks.useIsPlaytestMode)
local useObservableValue = require(RobloxGui.Modules.Chrome.ChromeShared.Hooks.useObservableValue)

local EducationalTooltip = Foundation.EducationalTooltip
local OverlayProvider = Foundation.OverlayProvider
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local ButtonVariant = Foundation.Enums.ButtonVariant

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local Chrome = require(CorePackages.Workspace.Packages.Chrome)
local enabled = Chrome.Enabled()
local GamepadConnector

if FFlagEnableConsoleExpControls and enabled then
	GamepadConnector = require(script.Parent.Parent.GamepadConnector)
else
	GamepadConnector = nil
end

local defineFastFlag = game:DefineFastFlag("PlaytestModeTooltipExcludeBuildMode", false)
local SharedFlags2 = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagPlaytestModeTooltipOncePerWeek = SharedFlags2.FFlagPlaytestModeTooltipOncePerWeek
local SharedFlags3 = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagPlaytestModeTooltipOnlyPrivateTesters = SharedFlags3.FFlagPlaytestModeTooltipOnlyPrivateTesters

local defineFastString = game:DefineFastString(
	"PlaytestModeTooltipLearnMoreUrl",
	"https://about.roblox.com/community-standards"
)
local defineFastInt = game:DefineFastInt("PlaytestModeTooltipDisplayOrder", -1)

local flag = false
local v = false
local v2 = ObservableValue.new(false)

local function getCanShow(anchorRef, flag2: boolean?, flag3: boolean, flag4: boolean?): boolean
	if
		FFlagPlaytestModeTooltipOncePerWeek and not flag3
		or FFlagPlaytestModeTooltipOnlyPrivateTesters and flag4 ~= true
		or defineFastFlag and BuildModeLaunch:hasBuildMode()
	then
		return false
	end

	if FFlagPlaytestModeTooltipOncePerWeek then
		if not (v or GetPlaytestModeStore(false).getHasTooltipCooldownExpired()) then
			return false
		end
	elseif flag then
		return false
	end

	return anchorRef ~= nil and anchorRef.current ~= nil and flag2 ~= false
end

local function PlaytestModeTooltip(p)
	local v3 = useLocalization(FFlagPlaytestModeTooltipOnlyPrivateTesters and {
		title = "CoreScripts.FTUX.Heading.YouAreAnEarlyTester",
		text = "CoreScripts.FTUX.Description.WhiteMenuPreviewing",
		continueText = "CommonUI.Features.Action.OK",
		learnMoreText = "CommonUI.Features.Action.ViewDetails"
	} or {
		title = "CoreScripts.FTUX.Heading.ReadyToPlaytest",
		text = "CoreScripts.FTUX.Description.WhiteMenuPlaytestMode",
		continueText = "CommonUI.Features.Action.Continue",
		learnMoreText = "CommonUI.Features.Action.LearnMore"
	})

	local v4 = useIsPlaytestMode()
	local v5

	if FFlagPlaytestModeTooltipOnlyPrivateTesters then
		v5 = SignalsReact.useSignalState(GetPlaytestModeStore(false).getIsPrivatePlaytester)
	else
		v5 = nil
	end

	local v6

	if GamepadConnector == nil then
		v6 = v2
	else
		v6 = GamepadConnector:getShowTopBar()
	end

	local v7 = useObservableValue(v6)

	local state, setState = React.useState(getCanShow(p.anchorRef, v7, v4, v5))

	if FFlagPlaytestModeTooltipOncePerWeek then
		React.useEffect(function()
			if state and not v then
				v = true
				GetPlaytestModeStore(false).markTooltipSeen()
			end
		end, { state })
	end

	local v8 = React.useCallback(function()
		if FFlagPlaytestModeTooltipOncePerWeek then
			v = false
		else
			flag = true
		end

		setState(false)
	end, {})

	local onActivated = React.useCallback(function()
		linkingProtocol.default:openURL(defineFastString)
		v8()
	end, { v8 })

	local useEffect = React.useEffect
	local function fn()
		setState(getCanShow(p.anchorRef, v7, v4, v5))
	end
	local anchorRef = p.anchorRef
	local v9

	if FFlagPlaytestModeTooltipOncePerWeek then
		v9 = v4
	end

	local v10

	if FFlagPlaytestModeTooltipOnlyPrivateTesters then
		v10 = v5
	end

	useEffect(fn, { anchorRef, v7, v9, v10 })

	React.useEffect(function()
		if state and not v7 then
			v8()
		end
	end, { state, v7 })

	React.useEffect(function()
		local connection = SettingsShowSignal:connect(function(p2)
			if p2 then
				v8()
			end
		end)

		return function()
			connection:Disconnect()
		end
	end, { v8 })

	if (FFlagPlaytestModeTooltipOncePerWeek or not flag and v4) and state then
		return React.createElement(OverlayProvider, { DisplayOrder = defineFastInt }, {
			Tooltip = React.createElement(EducationalTooltip, {
				anchorRef = p.anchorRef,
				title = v3.title,
				text = v3.text,
				side = PopoverSide.Bottom,
				align = PopoverAlign.Start,
				isOpen = true,
				onClose = v8,
				actions = {
					{ text = v3.continueText, variant = ButtonVariant.Emphasis, onActivated = v8 },
					{
						text = v3.learnMoreText,
						variant = ButtonVariant.Standard,
						onActivated = onActivated
					}
				}
			})
		})
	end

	return nil
end

return React.memo(PlaytestModeTooltip)
