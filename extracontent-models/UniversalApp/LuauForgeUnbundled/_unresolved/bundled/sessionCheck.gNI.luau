local MemStorageService = game:GetService("MemStorageService")
local GuiService = game:GetService("GuiService")
local LocalizationService = game:GetService("LocalizationService")

local module = require("@luauforge/bundled/gxi")
local Models = require("@game/CorePackages/Packages/_Index/RoduxUsers/RoduxUsers/Models")
local getLocalUser = require("@luauforge/bundled/cpV").Thunks.GetLocalUser
local module3 = require("@luauforge/bundled/guv")

local setAuthenticationStatus = require("@luauforge/bundled/gvy").Actions.SetAuthenticationStatus
local module4 = require("@luauforge/bundled/dZS")
local module5 = require("@luauforge/bundled/gxt")
local module6 = require("@luauforge/bundled/guX")
local isPioneerLaunch = require("@luauforge/bundled/gxv").isPioneerLaunch
local module7 = require("@luauforge/bundled/dPm")
local module8 = require("@luauforge/bundled/gvb")
local module9 = require("@luauforge/bundled/gvA")
local module10 = require("@luauforge/bundled/fMG")
local module11 = require("@luauforge/bundled/gxz")
local module12 = require("@luauforge/bundled/ezM")
local module13 = require("@luauforge/bundled/gxB")

local receivedUserCountryCode = require("@luauforge/bundled/dKW").ReceivedUserCountryCode
local module14 = require("@luauforge/bundled/gyR")

local module15 = require("@luauforge/bundled/gzu")
local module16 = require("@luauforge/bundled/gxw")

local fFlagUseSignalsForModeration = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForModeration

local getModerationStore = if fFlagUseSignalsForModeration then require("@luauforge/bundled/gzz").GetModerationStore else nil

local fFlagUseSignalsForUserAccess = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForUserAccess

local isRestrictedBySource = if fFlagUseSignalsForUserAccess then require("@luauforge/bundled/gxE").isRestrictedBySource else nil

local HttpService = game:GetService("HttpService")
local default = require("@luauforge/bundled/gvL").CredentialsProtocol.default
local ContentProvider = game:GetService("ContentProvider")
local AuthCommon = require("@game/CorePackages/Workspace/Packages/AuthCommon")
local keystoreAnalyticsEvents = AuthCommon.Analytics.KeystoreAnalyticsEvents
local keystoreEventConstants = AuthCommon.Analytics.KeystoreEventConstants
local keystoreConstants = AuthCommon.Common.KeystoreConstants

local handlePreHomePageRouting = require("@luauforge/bundled/gxG").HandlePreHomePageRouting
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local getAuthenticationStatusStore

if fFlagUseSignalsForAuthenticationStatus then
	getAuthenticationStatusStore = require("@luauforge/bundled/gvy").GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local fFlagPreHomePageRoutingEnabled = SharedFlags.FFlagPreHomePageRoutingEnabled
local fFlagPasskeyUpsellEnabled = SharedFlags.FFlagPasskeyUpsellEnabled
local fFlagLuaAppBirthdayComplianceGate = SharedFlags.FFlagLuaAppBirthdayComplianceGate
local fFlagLuaAppSsoAccessCheckBeforeRoute = module14.Flags.FFlagLuaAppSsoAccessCheckBeforeRoute
local module19 = require("@luauforge/bundled/gxl")
local statusCodes = require("@game/CorePackages/Workspace/Packages/Http").StatusCodes
local getFFlagKeystoreAutoLoginAvailable = SharedFlags.GetFFlagKeystoreAutoLoginAvailable
local fFlagUseSignalsForCountryCode = SharedFlags.FFlagUseSignalsForCountryCode
local fFlagEnablePioneerPostAuthGameJoin = SharedFlags.FFlagEnablePioneerPostAuthGameJoin

local getCountryCodeStore = if fFlagUseSignalsForCountryCode then require("@luauforge/bundled/dKW").GetCountryCodeStore else nil

local TelemetryService = game:GetService("TelemetryService")

local keystoreDeleteCredentialsTelemetryConfig = require("@luauforge/bundled/fOK").TelemetryConfigs.KeystoreDeleteCredentialsTelemetryConfig

local module20 = require("@luauforge/bundled/gxA")
local module21 = require("@luauforge/bundled/gvK")
local module22 = require("@luauforge/bundled/gus")
local module23 = require("@luauforge/bundled/guu")
local appStartupSequenceTag = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppStartupSequenceTag
local appPrefetch = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppPrefetch
local involuntaryLogoutAnalyticsEvents = AuthCommon.Analytics.InvoluntaryLogoutAnalyticsEvents
local module24 = require("@luauforge/bundled/fOJ")

local function handleUserLoggedIn(object, object2)
	involuntaryLogoutAnalyticsEvents.sendImmediatelyPageLoadEvent(
		module24.Origin.LandingScreen,
		module24.Context.SessionCheckDidLogin
	)

	GuiService:BroadcastNotification(object:toJsonData(), module10.DID_LOG_IN)

	if fFlagUseSignalsForAuthenticationStatus then
		getAuthenticationStatusStore(false).setAuthenticationStatus(module9.LOGGED_IN)
	else
		object2:dispatch(setAuthenticationStatus(module9.LOGGED_IN))
	end
end

local function fn()
	local jsonEncode = HttpService:JSONEncode({ server = ContentProvider.BaseUrl })

	if getFFlagKeystoreAutoLoginAvailable() then
		return module21(jsonEncode)
	end

	return default:deleteAllCredentialsFromiOSKeychain(
		default.CredentialsTypes.iosKeychainPassword,
		jsonEncode,
		keystoreConstants.KeystoreTimeout
	)
end

local function isBirthdayComplianceRestricted(object): boolean
	if fFlagUseSignalsForUserAccess then
		return isRestrictedBySource(module16.BirthdayCompliance) == true
	end

	local userAccess = object:getState().UserAccess

	return userAccess ~= nil
		and userAccess.restrictionDetail ~= nil
		and userAccess.restrictionDetail.source == module16.BirthdayCompliance
end

local function navigateToPostAuthPage(object, home, p2, p3, object2)
	if fFlagEnablePioneerPostAuthGameJoin and isPioneerLaunch() then
		return
	end

	if fFlagLuaAppSsoAccessCheckBeforeRoute and fFlagLuaAppBirthdayComplianceGate then
		if object2 then
			object2:andThen(function(p4)
				if not p4 then
					navigateToPostAuthPage(object, home, p2, p3)
				end
			end)
			return
		end

		local v5

		if fFlagUseSignalsForUserAccess then
			v5 = isRestrictedBySource(module16.BirthdayCompliance) == true
		else
			local userAccess = object:getState().UserAccess

			if userAccess == nil or userAccess.restrictionDetail == nil then
				v5 = false
			else
				v5 = userAccess.restrictionDetail.source == module16.BirthdayCompliance
			end
		end

		if v5 then
			return
		end
	end

	if (not game:GetEngineFeature("SignupActionRequiredKeyAvailable") and "" or module6.getSignupActionRequired()) == "auth" then
		if module19() then
			object:dispatch(module4({
				{ name = module7.AddAuthMethodPage }
			}))
			return
		end

		module6.setSignupActionRequired("")
		module6.flush()
		object:dispatch(module4({
			{ name = home }
		}))
	elseif fFlagPreHomePageRoutingEnabled or fFlagPasskeyUpsellEnabled then
		handlePreHomePageRouting(p3, object, module4):andThen(function(p4)
			if not p4 then
				object:dispatch(module4({
					{ name = home }
				}))
			end
		end)
	else
		object:dispatch(module4({
			{ name = home }
		}))
	end
end

local function isUserModerated(object)
	if fFlagUseSignalsForModeration then
		return getModerationStore(false).getUserModerated(false) or false
	end

	local moderation = object:getState().Moderation
	return moderation and moderation.userModerated or false
end

local function sessionCheck(p2, p3, p4, p5, home, fn2)
	return function(object)
		local v5 = fFlagLuaAppSsoAccessCheckBeforeRoute
			and fFlagLuaAppBirthdayComplianceGate
			and module14.consumeCompletedSignIn()
		local v6

		if fFlagUseSignalsForModeration then
			v6 = getModerationStore(false).getUserModerated(false) or false
		else
			local moderation = object:getState().Moderation
			v6 = moderation and moderation.userModerated or false
		end

		if v6 then
			involuntaryLogoutAnalyticsEvents.sendImmediatelyPageLoadEvent(
				module24.Origin.LandingScreen,
				module24.Context.SessionCheckSkippedForModeratedUser
			)

			return
		end

		local v7 = if v5 then object:dispatch(module15(p2)) else nil

		local v8 = module22(p2)

		local home2 = module7.Home
		local v9 = appStartupSequenceTag
		local v10 = appPrefetch

		local function fn3()
			return object:dispatch(module23(p2, p2, p4, p5, fn2, v9, v10))
		end

		return module(p2):andThen(function(p6)
			involuntaryLogoutAnalyticsEvents.sendImmediatelyPageLoadEvent(
				module24.Origin.LandingScreen,
				module24.Context.SessionCheckSuccess
			)

			local v11 = Models.fromUserInfoRequest(p6)

			if object:getState().CentralOverlay.OverlayType == module12.AccountAuthenticationFailureOverlay then
				object:dispatch(module11())

				if v11:isEqual(p3) then
					involuntaryLogoutAnalyticsEvents.sendImmediatelyPageLoadEvent(
						module24.Origin.LandingScreen,
						module24.Context.SessionCheckLocalPlayerMatch
					)

					navigateToPostAuthPage(object, home2, v11, p2, v7)
				end
			end

			if not v11:isEqual(p3) then
				involuntaryLogoutAnalyticsEvents.sendImmediatelyPageLoadEvent(
					module24.Origin.LandingScreen,
					module24.Context.SessionCheckLocalPlayerMismatch
				)

				v11:setToLocalPlayer()
				v11:setToLocalStorage()

				object:dispatch(getLocalUser())

				if fFlagUseSignalsForCountryCode then
					getCountryCodeStore(false).setCountryCode(v11.countryCode)
				else
					object:dispatch(receivedUserCountryCode(v11.countryCode))
				end

				navigateToPostAuthPage(object, home2, v11, p2, v7)
			end

			local v12 = {}
			table.insert(v12, v8:andThen(function(p7)
				module6.setRobloxLocaleId(p7.generalExperienceLocale)
				module6.setGameLocaleId(p7.ugcLocale)
				LocalizationService:SetRobloxLocaleId(p7.generalExperienceLocale)
			end))

			local v13 = module5(p2, v11.userId)

			object:dispatch(module13(p2))
			local v14 = (not game:GetEngineFeature("SignupActionRequiredKeyAvailable") and "" or module6.getSignupActionRequired()) == "auth"

			local v15 = fFlagEnablePioneerPostAuthGameJoin and isPioneerLaunch()

			table.insert(v12, v13:andThen(function(p7)
				module6.setAuthenticatedTheme(p7)

				if not (v14 or v15) then
					MemStorageService:Fire(module8.ThemeUpdate, p7)
				end
			end))

			module3.Batch(v12):andThen(function()
				module6.flush()
			end)
			handleUserLoggedIn(v11, object)

			if v7 then
				return v7:andThen(function()
					return v11
				end)
			end

			return v11
		end, function(p6)
			if p6.StatusCode == statusCodes.UNAUTHORIZED then
				involuntaryLogoutAnalyticsEvents.sendImmediatelyPageLoadEvent(
					module24.Origin.LandingScreen,
					module24.Context.SessionCheckUnauthorized
				)

				keystoreAnalyticsEvents.sendPageLoadEvent(keystoreEventConstants.origin.remoteLogoutDelete)
				TelemetryService:LogCounter(keystoreDeleteCredentialsTelemetryConfig, {
					customFields = { reason = "remote_logout" }
				}, 1)

				fn()
			else
				involuntaryLogoutAnalyticsEvents.sendImmediatelyPageLoadEvent(
					module24.Origin.LandingScreen,
					"ErrorCode: " .. tostring(p6.StatusCode) .. " Msg: " .. tostring(p6)
				)

				module20(object, function()
					sessionCheck(p2, p3, v8, true, home2, fn3)
				end)
			end
		end)
	end
end

return sessionCheck
