local LocalizationService = game:GetService("LocalizationService")

local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/Dash")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/React")

local appLinking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RoactServiceTags").AppLinking
local appLogging = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RoactServiceTags").AppLogging
local appAppLifecycleObserverService = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RoactServiceTags").AppAppLifecycleObserverService
local appStartupMessageService = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RoactServiceTags").AppStartupMessageService
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RobloxAppHooks").useRoactService
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RoactUtils").Hooks.RoactRodux.useDispatch
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RoactUtils").Hooks.RoactRodux.useSelector
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/Localization").Hooks.useLocalization
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/Style").useDesignTokens
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RobloxAppEnums").AppPage
local navigateDown = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/NavigationRodux").Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/RobloxAppNavigation").NavigationCommands else nil

local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AppStartup/FocusNavigationUtils")
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local StartupMessageLocalizationKeys = require("@game/CorePackages/Workspace/Packages/_Index/AppStartup/AppStartup/Components/StartupMessage/StartupMessageLocalizationKeys")

local defineFastFlag = game:DefineFastFlag("ShowStartupMessageOnUnhide", false)
local defineFastFlag2 = game:DefineFastFlag("StartupMessagePassOsVersionParams", false)
local defineFastFlag3 = game:DefineFastFlag("StartupMessageValidateLocalizationKeys", false)
local engineFeature = game:GetEngineFeature("StartupMessageActionButtonEnabled")

local function selectScreenSize(p2)
	return p2.ScreenSize
end

local function isKnownLocalizationKey(p2): boolean
	return p2 ~= nil and StartupMessageLocalizationKeys[p2] == true
end

local function useStartupMessageProps()
	local v5 = useRoactService(appLinking)
	local v6 = useRoactService(appLogging)

	local v7 = if defineFastFlag then useRoactService(appAppLifecycleObserverService) else nil

	local v8 = useRoactService(appStartupMessageService)
	local v9 = useSelector(selectScreenSize)
	local v10 = useDispatch()
	local v11 = useDesignTokens(function(p2)
		return p2.Color.Common.Scrim
	end)

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local v12

	if defineFastFlag then
		v12 = React.useCallback(function()
			setState(false)
			setState2(false)
		end, {})
	else
		v12 = nil
	end

	if defineFastFlag then
		React.useEffect(function()
			if not v7 then
				return
			end

			local onUnhideConnection = v7.OnUnhide:Connect(v12)
			return function()
				if onUnhideConnection then
					onUnhideConnection:Disconnect()
				end
			end
		end, { v7, v12 })
	end

	local startupMessage = v8:getStartupMessage()

	local v13 = false

	if defineFastFlag3 and startupMessage then
		local titleLocalizationKey = startupMessage.titleLocalizationKey
		local v14 = not (titleLocalizationKey == nil) and StartupMessageLocalizationKeys[titleLocalizationKey] == true

		if v14 then
			local bodyLocalizationKey = startupMessage.bodyLocalizationKey
			local v15 = not (bodyLocalizationKey == nil) and StartupMessageLocalizationKeys[bodyLocalizationKey] == true

			if not v15 then
				startupMessage = nil
				v13 = true
			end
		else
			startupMessage = nil
			v13 = true
		end
	end

	local v14 = startupMessage and not state and true or false
	local v15 = startupMessage or {}
	local titleLocalizationKey = v15.titleLocalizationKey
	local v16 = v15.bodyLocalizationKey

	local actionButtonLocalizationKey = if engineFeature then v15.actionButtonLocalizationKey else nil

	if defineFastFlag3 and actionButtonLocalizationKey then
		local v17 = not (actionButtonLocalizationKey == nil)
			and StartupMessageLocalizationKeys[actionButtonLocalizationKey] == true

		if not v17 then
			actionButtonLocalizationKey = nil
			v13 = true
		end
	end

	local loggingEventName = v15.loggingEventName
	local v17 = v15.links or {}

	if defineFastFlag3 then
		local filtered = Dash.filter(v17, function(p2): boolean
			local localizationKey = p2.localizationKey
			return localizationKey ~= nil and StartupMessageLocalizationKeys[localizationKey] == true
		end)

		v13 = #filtered < #v17 or v13
		v17 = filtered
	end

	local v18 = useLocalization(Dash.map(v17, function(p2)
		return p2.localizationKey
	end))

	local reduced = Dash.reduce(v17, function(p2, p3, p4)
		return Dash.append(p2, {
			{ label = v18[p4], url = p3.url }
		})
	end, {})

	local v19 = v15.date

	local robloxLocaleId = LocalizationService.RobloxLocaleId
	local date = tonumber(v15.date)

	if date then
		v19 = DateTime.fromUnixTimestamp(date):FormatUniversalTime("LL", robloxLocaleId)
	end

	if v16 then
		v16 = {
			[1] = nil,
			[1] = nil,
			v16,
			date = v19
		}

		local v22 = if defineFastFlag2 then v15.currentOsVersion else nil
		v16.currentOsVersion = v22
		local v23 = if defineFastFlag2 then v15.minimumOsVersion else nil
		v16.minimumOsVersion = v23
	end

	local v22 = useLocalization({
		titleText = titleLocalizationKey,
		bodyText = v16,
		buttonText = "CommonUI.Messages.Action.Dismiss",
		actionButtonText = actionButtonLocalizationKey
	})

	local v23 = React.useCallback(function()
		setState(true)
	end, {})

	local function onActionButtonActivated()
		v8:executeActionButton()
	end

	local v24 = React.useCallback(function(p2, p3)
		v5:isURLRegistered(p2):andThen(function(p4)
			if p4 then
				if not v5:isInternalDlicEnabled() then
					v5:detectURL(p2)
					return
				end

				v5:detectDeeplinkIntent((v5:createInternalDlic(p2, v5.DeepLinkSource.LuaInternal)))
			else
				local v25 = {
					name = appPage.GenericWebPage,
					detail = p2,
					extraProps = { title = p3 }
				}

				if fFlagSignalsNavP3Dispatch then
					navigationCommands.down(navigationCommands.fromLegacyPage(v25))
				else
					v10(navigateDown(v25))
				end
			end
		end)
	end, { v10, v5 })

	local v25 = useAppFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isAutoFocusRoot = true,
		isFocusable = not state
	})

	React.useEffect(function()
		if not state2 and v14 and loggingEventName then
			v6:logEphemeralCounterEvent({
				eventName = loggingEventName,
				backends = { "EphemeralCounter" },
				lastUpdated = { 24, 2, 18 },
				description = "Startup Message Displayed Event"
			})

			setState2(true)
		end
	end, { state2, v14, loggingEventName })

	React.useEffect(function()
		if v13 then
			v6:logEphemeralCounterEvent({
				eventName = "StartupMessageUnknownLocalizationKey",
				backends = { "EphemeralCounter" },
				lastUpdated = { 26, 12, 3 },
				description = "Startup message, link or action button dropped for a key not in StartupMessageLocalizationKeys"
			})
		end
	end, { v13 })

	local v26 = {
		displayStartupMessage = v14,
		screenSize = v9,
		message = v15,
		localizedStrings = v22,
		localizedLinks = reduced,
		overlayColor = v11,
		onDismissed = v23,
		onOpenUrl = v24,
		onActionButtonActivated = nil,
		focusNavRef = nil
	}

	if not engineFeature then
		onActionButtonActivated = nil
	end

	v26.onActionButtonActivated = onActionButtonActivated

	v26.focusNavRef = v25
	return v26
end

return useStartupMessageProps
