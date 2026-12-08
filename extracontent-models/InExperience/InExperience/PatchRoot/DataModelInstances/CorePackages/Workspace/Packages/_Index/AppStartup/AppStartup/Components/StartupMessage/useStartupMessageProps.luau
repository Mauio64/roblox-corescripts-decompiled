local LocalizationService = game:GetService("LocalizationService")
local parent = script:FindFirstAncestor("AppStartup").Parent
local Dash = require(parent.Dash)
local React = require(parent.React)

local RoactServiceTags = require(parent.RoactServiceTags)
local AppLinking = RoactServiceTags.AppLinking
local RoactServiceTags2 = require(parent.RoactServiceTags)
local AppLogging = RoactServiceTags2.AppLogging
local RoactServiceTags3 = require(parent.RoactServiceTags)
local AppAppLifecycleObserverService = RoactServiceTags3.AppAppLifecycleObserverService
local RoactServiceTags4 = require(parent.RoactServiceTags)
local AppStartupMessageService = RoactServiceTags4.AppStartupMessageService
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RoactUtils2 = require(parent.RoactUtils)
local useSelector = RoactUtils2.Hooks.RoactRodux.useSelector
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local NavigationRodux = require(parent.NavigationRodux)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local SharedFlags = require(parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if FFlagSignalsNavP3Dispatch then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local StartupMessageLocalizationKeys = require(script.Parent.StartupMessageLocalizationKeys)

local defineFastFlag = game:DefineFastFlag("ShowStartupMessageOnUnhide", false)
local defineFastFlag2 = game:DefineFastFlag("StartupMessagePassOsVersionParams", false)
local defineFastFlag3 = game:DefineFastFlag("StartupMessageValidateLocalizationKeys", false)
local engineFeature = game:GetEngineFeature("StartupMessageActionButtonEnabled")

local function selectScreenSize(p)
	return p.ScreenSize
end

local function isKnownLocalizationKey(p: string?): boolean -- 4 equivalent calls inferred from this helper
	return p ~= nil and StartupMessageLocalizationKeys[p] == true
end

local function useStartupMessageProps()
	local v = useRoactService(AppLinking)
	local v2 = useRoactService(AppLogging)
	local v3

	if defineFastFlag then
		v3 = useRoactService(AppAppLifecycleObserverService)
	else
		v3 = nil
	end

	local v4 = useRoactService(AppStartupMessageService)
	local screenSize = useSelector(selectScreenSize)
	local v5 = useDispatch()
	local overlayColor = useDesignTokens(function(p)
		return p.Color.Common.Scrim
	end)

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local v6

	if defineFastFlag then
		v6 = React.useCallback(function()
			setState(false)
			setState2(false)
		end, {})
	else
		v6 = nil
	end

	if defineFastFlag then
		React.useEffect(function()
			if not v3 then
				return
			end

			local onUnhideConnection = v3.OnUnhide:Connect(v6)
			return function()
				if onUnhideConnection then
					onUnhideConnection:Disconnect()
				end
			end
		end, { v3, v6 })
	end

	local startupMessage = v4:getStartupMessage()

	local v7 = false

	if defineFastFlag3 and startupMessage then
		if isKnownLocalizationKey(startupMessage.titleLocalizationKey) then -- inferred equivalent call
			if not isKnownLocalizationKey(startupMessage.bodyLocalizationKey) then -- inferred equivalent call
				startupMessage = nil
				v7 = true
			end
		else
			startupMessage = nil
			v7 = true
		end
	end

	local displayStartupMessage = startupMessage and not state and true or false
	local message = startupMessage or {}
	local titleLocalizationKey = message.titleLocalizationKey
	local bodyText = message.bodyLocalizationKey
	local actionButtonLocalizationKey

	if engineFeature then
		actionButtonLocalizationKey = message.actionButtonLocalizationKey
	end

	if defineFastFlag3 and actionButtonLocalizationKey and not isKnownLocalizationKey(actionButtonLocalizationKey) then -- inferred equivalent call
		actionButtonLocalizationKey = nil
		v7 = true
	end

	local loggingEventName = message.loggingEventName
	local v8 = message.links or {}

	if defineFastFlag3 then
		local filtered = Dash.filter(v8, function(p)
			return isKnownLocalizationKey(p.localizationKey) -- inferred equivalent call
		end)

		v7 = #filtered < #v8 or v7
		v8 = filtered
	end

	local v9 = useLocalization(Dash.map(v8, function(p)
		return p.localizationKey
	end))

	local reduced = Dash.reduce(v8, function(p, p2, p3)
		return Dash.append(p, {
			{ label = v9[p3], url = p2.url }
		})
	end, {})

	local date2 = message.date

	local robloxLocaleId = LocalizationService.RobloxLocaleId
	local date = tonumber(message.date)

	if date then
		date2 = DateTime.fromUnixTimestamp(date):FormatUniversalTime("LL", robloxLocaleId)
	end

	if bodyText then
		bodyText = {
			[1] = nil,
			[1] = nil,
			bodyText,
			date = date2
		}
		local currentOsVersion

		if defineFastFlag2 then
			currentOsVersion = message.currentOsVersion
		end

		bodyText.currentOsVersion = currentOsVersion
		local minimumOsVersion

		if defineFastFlag2 then
			minimumOsVersion = message.minimumOsVersion
		end

		bodyText.minimumOsVersion = minimumOsVersion
	end

	local localizedStrings = useLocalization({
		titleText = titleLocalizationKey,
		bodyText = bodyText,
		buttonText = "CommonUI.Messages.Action.Dismiss",
		actionButtonText = actionButtonLocalizationKey
	})

	local onDismissed = React.useCallback(function()
		setState(true)
	end, {})

	local function onActionButtonActivated()
		v4:executeActionButton()
	end

	local onOpenUrl = React.useCallback(function(detail: string, title: string)
		v:isURLRegistered(detail):andThen(function(p)
			if p then
				if not v:isInternalDlicEnabled() then
					v:detectURL(detail)
					return
				end

				v:detectDeeplinkIntent((v:createInternalDlic(detail, v.DeepLinkSource.LuaInternal)))
			else
				local v10 = {
					name = AppPage.GenericWebPage,
					detail = detail,
					extraProps = { title = title }
				}

				if FFlagSignalsNavP3Dispatch then
					navigationCommands.down(navigationCommands.fromLegacyPage(v10))
				else
					v5(NavigateDown(v10))
				end
			end
		end)
	end, { v5, v })

	local focusNavRef = useAppFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isAutoFocusRoot = true,
		isFocusable = not state
	})

	React.useEffect(function()
		if not state2 and displayStartupMessage and loggingEventName then
			v2:logEphemeralCounterEvent({
				eventName = loggingEventName,
				backends = { "EphemeralCounter" },
				lastUpdated = { 24, 2, 18 },
				description = "Startup Message Displayed Event"
			})

			setState2(true)
		end
	end, { state2, displayStartupMessage, loggingEventName })

	React.useEffect(function()
		if v7 then
			v2:logEphemeralCounterEvent({
				eventName = "StartupMessageUnknownLocalizationKey",
				backends = { "EphemeralCounter" },
				lastUpdated = { 26, 12, 3 },
				description = "Startup message, link or action button dropped for a key not in StartupMessageLocalizationKeys"
			})
		end
	end, { v7 })

	local v10 = {
		displayStartupMessage = displayStartupMessage,
		screenSize = screenSize,
		message = message,
		localizedStrings = localizedStrings,
		localizedLinks = reduced,
		overlayColor = overlayColor,
		onDismissed = onDismissed,
		onOpenUrl = onOpenUrl,
		onActionButtonActivated = nil,
		focusNavRef = nil
	}

	if not engineFeature then
		onActionButtonActivated = nil
	end

	v10.onActionButtonActivated = onActionButtonActivated

	v10.focusNavRef = focusNavRef
	return v10
end

return useStartupMessageProps
