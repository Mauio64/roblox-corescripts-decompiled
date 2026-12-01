local LocalizationService = game:GetService("LocalizationService")
local MemStorageService = game:GetService("MemStorageService")
local CorePackages = game:GetService("CorePackages")

local module = require("@luauforge/bundled/gnv")
local module2 = require("@luauforge/bundled/gnX")
local module3 = require("@luauforge/bundled/gou")
local GuiService = game:GetService("GuiService")

local setAuthenticationStatus = require("@luauforge/bundled/goy").Actions.SetAuthenticationStatus
local module4 = require("@luauforge/bundled/goz")
local module5 = require("@luauforge/bundled/goG")
local module6 = require("@luauforge/bundled/dRK")
local module7 = require("@luauforge/bundled/goA")
local module8 = require("@luauforge/bundled/gob")
local module9 = require("@luauforge/bundled/dMs")
local module10 = require("@luauforge/bundled/epT")
local module11 = require("@luauforge/bundled/gqg")
local module12 = require("@luauforge/bundled/dMt")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local getAuthenticationStatusStore

if fFlagUseSignalsForAuthenticationStatus then
	getAuthenticationStatusStore = require("@luauforge/bundled/goy").GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local fFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/dMy").NavigationCommands else nil

local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local experimentCacheManager = require("@luauforge/bundled/goD").ExperimentCacheManager
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol")
local module15 = require("@luauforge/bundled/goF")
local TelemetryService = game:GetService("TelemetryService")

local getAppFeaturePolicies = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").getAppFeaturePolicies
local module16 = require("@luauforge/bundled/goM")
local getFFlagKeystoreAutoLoginAvailable = SharedFlags.GetFFlagKeystoreAutoLoginAvailable
local AuthCommon = require("@game/CorePackages/Workspace/Packages/AuthCommon")
local keystoreAnalyticsEvents = AuthCommon.Analytics.KeystoreAnalyticsEvents
local keystoreEventConstants = AuthCommon.Analytics.KeystoreEventConstants
local telemetryConfigs = require("@luauforge/bundled/fJb").TelemetryConfigs
local luaLogoutTelemetryConfig = telemetryConfigs.LuaLogoutTelemetryConfig
local keystoreRedirectTelemetryConfig = telemetryConfigs.KeystoreRedirectTelemetryConfig

local getFFlagEnableStorePreviousAccountData = SharedFlags.GetFFlagEnableStorePreviousAccountData
local storePreviousAccountData = AuthCommon.Thunks.StorePreviousAccountData

local fFlagEnableCallingLogoutOnResetIXP = SharedFlags.FFlagEnableCallingLogoutOnResetIXP
local appBtidLayers = require("@luauforge/bundled/dXg").AppBtidLayers
local IXPService = game:GetService("IXPService")
local authEntryIxpGate = AuthCommon.Experiments.AuthEntryIxpGate
local fFlagWaitForBtidIxpBeforeAuthEntry = SharedFlags.FFlagWaitForBtidIxpBeforeAuthEntry
local fFlagLogBtidIxpReadyTimeAtAuthEntry = SharedFlags.FFlagLogBtidIxpReadyTimeAtAuthEntry

local function isEnableCallingLogoutOnResetFromIxp()
	local success, result = pcall(function()
		return IXPService:GetBrowserTrackerLayerVariables(appBtidLayers.LandingLayer)
	end)

	if success and result ~= nil and result.iOSEnableCallingLogoutOnReset ~= nil then
		return result.iOSEnableCallingLogoutOnReset
	end

	return true
end

local function hasNonNilEntries(items): boolean
	if items == nil then
		return false
	end

	for k, item in pairs(items) do
		if item ~= nil then
			return true
		end
	end

	return false
end

return function(p2, object, p3, p4, p5, p6, p7, p8)
	local weChatLoginEnabled = module9.WeChatLoginEnabled()
	local luaAppLoginUIEnabled = module9.LuaAppLoginUIEnabled()
	local useSingleSignOn = getAppFeaturePolicies().getUseSingleSignOn()

	local v5 = { p4 }
	local v6 = nil

	if
		fFlagWaitForBtidIxpBeforeAuthEntry
		and not p2
		and not weChatLoginEnabled
		and luaAppLoginUIEnabled
		and not useSingleSignOn
	then
		table.insert(v5, authEntryIxpGate.wait(IXPService, p4):andThen(function(p9)
			v6 = p9
		end))
	end

	module.Batch(v5):andThen(function(list)
		if list and list[1] then
			list[1]:match(function(p9)
				module2.setRobloxLocaleId(p9.signupAndLoginLocale)
				LocalizationService:SetRobloxLocaleId(p9.signupAndLoginLocale)
			end)
		end

		if p2 then
			if fFlagEnableCallingLogoutOnResetIXP then
				local success, result = pcall(function()
					return IXPService:GetBrowserTrackerLayerVariables(appBtidLayers.LandingLayer)
				end)

				if
					(not success or result == nil or result.iOSEnableCallingLogoutOnReset == nil or result.iOSEnableCallingLogoutOnReset)
					and p5 == module5.UnauthorizedAutoLogin
				then
					object:dispatch(module4(p3, GuiService, p5))
				else
					if getFFlagEnableStorePreviousAccountData() then
						storePreviousAccountData()
					end

					object:dispatch(module3())
					MemStorageService:Fire(module8.ThemeUpdate, "dark")
				end
			else
				if getFFlagEnableStorePreviousAccountData() then
					storePreviousAccountData()
				end

				object:dispatch(module3())
				MemStorageService:Fire(module8.ThemeUpdate, "dark")
			end
		end

		if fFlagUseSignalsForAuthenticationStatus then
			getAuthenticationStatusStore(false).setAuthenticationStatus(module7.LOGGED_OUT)
		else
			object:dispatch(setAuthenticationStatus(module7.LOGGED_OUT))
		end

		if p5 ~= nil then
			LoggingProtocol.default:logRobloxTelemetryEvent(module15, nil, {
				lualogoutreasons = p5
			})
		end

		TelemetryService:LogCounter(luaLogoutTelemetryConfig, {
			customFields = {
				reason = p5 or module5.Unknown
			}
		}, 1)

		if weChatLoginEnabled then
			object:dispatch(module6({
				{ name = module12.WeChatLoginWrapper }
			}))
		elseif luaAppLoginUIEnabled then
			if useSingleSignOn then
				local v7 = {
					{ name = module12.SingleSignOnContainer }
				}

				if fFlagSignalsNavP3Dispatch then
					navigationCommands.to(navigationCommands.fromLegacyPage(v7[#v7]))
				else
					object:dispatch(module11(v7))
				end
			else
				local v7 = p6
				local v8

				if v7 == nil then
					v8 = false
				else
					local flag = true

					for k, v9 in pairs(v7) do
						if v9 ~= nil then
							v8 = true
							flag = false
							break
						end
					end

					if flag then
						v8 = false
					end
				end

				local v9 = module16 or getFFlagKeystoreAutoLoginAvailable()

				if v9 then
					if p6 == nil then
						v8 = false
					end
				else
					v8 = v9
				end

				if fFlagLogBtidIxpReadyTimeAtAuthEntry and not p2 then
					local v10 = v8 and p8 and "login" or "landing"
					authEntryIxpGate.logNavigation(IXPService, v10, v6)

					if not fFlagWaitForBtidIxpBeforeAuthEntry then
						authEntryIxpGate.measureUnheldWait(IXPService, v10)
					end
				end

				if v8 and p6 then
					local v10 = {}

					if p8 == nil or p8 == false then
						keystoreAnalyticsEvents.sendPageLoadEvent(keystoreEventConstants.origin.redirectToLandingPage)
						TelemetryService:LogCounter(keystoreRedirectTelemetryConfig, {
							customFields = { destination = "landing_page" }
						}, 1)

						object:dispatch(module6({
							{ name = module12.Landing, extraProps = v10 }
						}))
					else
						TelemetryService:LogCounter(keystoreRedirectTelemetryConfig, {
							customFields = { destination = "login_page" }
						}, 1)

						v10.forcedUsernameOverride = p6.username

						keystoreAnalyticsEvents.sendPageLoadEvent(keystoreEventConstants.origin.redirectToLoginPage)
						object:dispatch(module6({
							{ name = module12.Landing, extraProps = {} },
							{ name = module12.LoginV2, extraProps = v10 }
						}))
					end
				else
					if getFFlagEnableStorePreviousAccountData() then
						storePreviousAccountData()
					end

					object:dispatch(module6({
						{ name = module12.Landing, extraProps = {} }
					}))
				end
			end
		elseif fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage({
				name = module12.LoginNative
			}))
		else
			object:dispatch(module10({ name = module12.LoginNative }))
		end

		RoactAppExperiment.clearUserLayers()
		experimentCacheManager.default:clearCache()
	end)
end
