local CorePackages = game:GetService("CorePackages")

local MemStorageService = game:GetService("MemStorageService")
local GuiService = game:GetService("GuiService")
local LocalizationService = game:GetService("LocalizationService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

local module = require("@luauforge/bundled/gxi")
local Models = require("@game/CorePackages/Packages/_Index/RoduxUsers/RoduxUsers/Models")
local getLocalUser = require("@luauforge/bundled/cpV").Thunks.GetLocalUser
local module3 = require("@luauforge/bundled/guv")

local setAuthenticationStatus = require("@luauforge/bundled/gvy").Actions.SetAuthenticationStatus
local module4 = require("@luauforge/bundled/dZS")
local module5 = require("@luauforge/bundled/gxt")
local module6 = require("@luauforge/bundled/gvu")
local module7 = require("@luauforge/bundled/guX")
local isPioneerLaunch = require("@luauforge/bundled/gxv").isPioneerLaunch
local module8 = require("@luauforge/bundled/dPm")
local module9 = require("@luauforge/bundled/gxw")
local module10 = require("@luauforge/bundled/gvb")
local module11 = require("@luauforge/bundled/gvA")
local module12 = require("@luauforge/bundled/fMG")
local module13 = require("@luauforge/bundled/gxx")
local module14 = require("@luauforge/bundled/gxy")
local statusCodes = require("@game/CorePackages/Workspace/Packages/Http").StatusCodes
local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local module15 = require("@luauforge/bundled/gxz")
local module16 = require("@luauforge/bundled/ezM")
local module17 = require("@luauforge/bundled/gvt")
local module18 = require("@luauforge/bundled/gxp")
local module19 = require("@luauforge/bundled/gvK")

local module20 = require("@luauforge/bundled/gxA")
local module21 = require("@luauforge/bundled/gxB")
local experienceService = require("@luauforge/bundled/ciJ").ExperienceService

local receivedUserCountryCode = require("@luauforge/bundled/dKW").ReceivedUserCountryCode
local linkingProtocol = require("@luauforge/bundled/ciH").LinkingProtocol

local TracerService = game:GetEngineFeature("AppTracing") and game:GetService("TracerService") or nil

local module22 = require("@luauforge/bundled/gvG")
local module23 = require("@luauforge/bundled/gxk")
local module24 = require("@luauforge/bundled/gxl")

local defineFastFlag = game:DefineFastFlag("EnableLaunchAppCheckForAccountSwitchGameParams", false)
local fFlagUseSignalsForUserAccess = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForUserAccess

local isRestrictedBySource = if fFlagUseSignalsForUserAccess then require("@luauforge/bundled/gxE").isRestrictedBySource else nil

local module25 = require("@luauforge/bundled/gvM")
local HttpService = game:GetService("HttpService")
local default = require("@luauforge/bundled/gvL").CredentialsProtocol.default
local ContentProvider = game:GetService("ContentProvider")
local AuthCommon = require("@game/CorePackages/Workspace/Packages/AuthCommon")
local keystoreAnalyticsEvents = AuthCommon.Analytics.KeystoreAnalyticsEvents
local keystoreEventConstants = AuthCommon.Analytics.KeystoreEventConstants
local keystoreConstants = AuthCommon.Common.KeystoreConstants

local telemetryConfigs = require("@luauforge/bundled/fOK").TelemetryConfigs
local keystoreDeleteCredentialsTelemetryConfig = telemetryConfigs.KeystoreDeleteCredentialsTelemetryConfig
local TelemetryService = game:GetService("TelemetryService")

local default2 = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default
local handlePreHomePageRouting = require("@luauforge/bundled/gxG").HandlePreHomePageRouting
local module27 = require("@luauforge/bundled/gyR")

local module28 = require("@luauforge/bundled/gzu")
local fFlagLuaAppSsoAccessCheckBeforeRoute = module27.Flags.FFlagLuaAppSsoAccessCheckBeforeRoute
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
local fFlagEnableMagicLogin = SharedFlags.FFlagEnableMagicLogin
local fFlagEnablePostAuthRoutingInAllCases = SharedFlags.FFlagEnablePostAuthRoutingInAllCases
local getFFlagFixPlatformRestrictedHomeClobber = SharedFlags.GetFFlagFixPlatformRestrictedHomeClobber
local fFlagLuaAppBirthdayComplianceGate = SharedFlags.FFlagLuaAppBirthdayComplianceGate
local getFFlagKeystoreAutoLoginAvailable = SharedFlags.GetFFlagKeystoreAutoLoginAvailable
local setMagicLoginAdvertisement = require("@luauforge/bundled/gvO").SetMagicLoginAdvertisement
local fFlagEnableRecordLogin = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableRecordLogin
local fFlagFixPreviousAccountsListEntries = SharedFlags.FFlagFixPreviousAccountsListEntries
local fFlagUseSignalsForCountryCode = SharedFlags.FFlagUseSignalsForCountryCode
local fFlagEnablePioneerPostAuthGameJoin = SharedFlags.FFlagEnablePioneerPostAuthGameJoin
local fFlagEdpGameLeavePromptsPassIsRecentInstall = SharedFlags.FFlagEdpGameLeavePromptsPassIsRecentInstall

local getCountryCodeStore = if fFlagUseSignalsForCountryCode then require("@luauforge/bundled/dKW").GetCountryCodeStore else nil

local updateLoginEntryData = AuthCommon.Utils.updateLoginEntryData
local ensureLoginEntry = AuthCommon.Utils.ensureLoginEntry

local function handleUserLoggedIn(object, object2)
	GuiService:BroadcastNotification(object:toJsonData(), module12.DID_LOG_IN)

	if fFlagUseSignalsForAuthenticationStatus then
		getAuthenticationStatusStore(false).setAuthenticationStatus(module11.LOGGED_IN)
	else
		object2:dispatch(setAuthenticationStatus(module11.LOGGED_IN))
	end
end

local function navigateToPostAuthLandingPage(object, p2, p3, p4, p5, object2)
	local v5 = not (linkingProtocol:getLastLuaURL() == nil) and linkingProtocol:getLastLuaURL() ~= ""
	local v6 = not game:GetEngineFeature("SignupActionRequiredKeyAvailable") and ""
		or module7.getSignupActionRequired()

	local function isRestrictedByUserAccessSource(p6): boolean
		if fFlagUseSignalsForUserAccess then
			return isRestrictedBySource(p6) == true
		end

		local userAccess = object:getState().UserAccess

		return userAccess ~= nil
			and userAccess.restrictionDetail ~= nil
			and userAccess.restrictionDetail.source == p6
	end

	local function resetToPostAuthLanding()
		if getFFlagFixPlatformRestrictedHomeClobber() then
			local platformAccess = module9.PlatformAccess
			local v7

			if fFlagUseSignalsForUserAccess then
				v7 = isRestrictedBySource(platformAccess) == true
			else
				local userAccess = object:getState().UserAccess

				if userAccess == nil or userAccess.restrictionDetail == nil then
					v7 = false
				else
					v7 = userAccess.restrictionDetail.source == platformAccess
				end
			end

			if v7 then
				return
			end
		end

		if fFlagLuaAppBirthdayComplianceGate then
			local birthdayCompliance = module9.BirthdayCompliance
			local v7

			if fFlagUseSignalsForUserAccess then
				v7 = isRestrictedBySource(birthdayCompliance) == true
			else
				local userAccess = object:getState().UserAccess

				if userAccess == nil or userAccess.restrictionDetail == nil then
					v7 = false
				else
					v7 = userAccess.restrictionDetail.source == birthdayCompliance
				end
			end

			if v7 then
				return
			end
		end

		object:dispatch(module4({
			{ name = p3 }
		}))
	end

	if fFlagLuaAppSsoAccessCheckBeforeRoute and fFlagLuaAppBirthdayComplianceGate then
		if object2 then
			object2:andThen(function(p6)
				if not p6 then
					navigateToPostAuthLandingPage(object, p2, p3, p4, p5)
				end
			end)
			return
		end

		local birthdayCompliance = module9.BirthdayCompliance
		local v7

		if fFlagUseSignalsForUserAccess then
			v7 = isRestrictedBySource(birthdayCompliance) == true
		else
			local userAccess = object:getState().UserAccess

			if userAccess == nil or userAccess.restrictionDetail == nil then
				v7 = false
			else
				v7 = userAccess.restrictionDetail.source == birthdayCompliance
			end
		end

		if v7 then
			return
		end
	end

	if p2 and p4.isUnder13 then
		object:dispatch(module4({
			{ name = module8.UAppBlock }
		}))
	elseif fFlagEnablePioneerPostAuthGameJoin and isPioneerLaunch() then
		resetToPostAuthLanding()
	elseif v6 == "auth" then
		if module23() or module24() then
			object:dispatch(module4({
				{ name = module8.AddAuthMethodPage }
			}))
			return
		end

		module7.setSignupActionRequired("")
		module7.flush()
		object:dispatch(module4({
			{ name = p3 }
		}))
	elseif fFlagPreHomePageRoutingEnabled or fFlagPasskeyUpsellEnabled then
		handlePreHomePageRouting(p5, object, module4):andThen(function(p6)
			if not (p6 or v5) then
				resetToPostAuthLanding()
			end
		end)
	elseif not v5 then
		resetToPostAuthLanding()
	end
end

local function fn()
	local jsonEncode = HttpService:JSONEncode({ server = ContentProvider.BaseUrl })

	if getFFlagKeystoreAutoLoginAvailable() then
		return module19(jsonEncode)
	end

	return default:deleteAllCredentialsFromiOSKeychain(
		default.CredentialsTypes.iosKeychainPassword,
		jsonEncode,
		keystoreConstants.KeystoreTimeout
	)
end

local function handleAccountInfo(p2, p3, object, p4, object2, p5, callback, object3, p6, p7)
	local v5

	if
		fFlagLuaAppSsoAccessCheckBeforeRoute
		and fFlagLuaAppBirthdayComplianceGate
		and module27.consumeCompletedSignIn()
	then
		v5 = object2:dispatch(module28(p2))
	else
		v5 = nil
	end

	local v6 = not TracerService and "" or TracerService:StartSpan("luaAccountInfo", "")

	if object3 then
		object3:logEventOnce("lua_auth_request_begin")
	end

	module(p2):andThen(function(p8)
		if object3 then
			object3:logEventOnce("lua_auth_request_end")
		end

		if TracerService and v6 ~= "" then
			TracerService:FinishSpan(v6)
		end

		RbxAnalyticsService:ReportCounter("Network_AccountInfo_Ok")
		module13(module14.Success, 1)

		local v7 = defineFastFlag and module7.getAccountSwitchStartupGameParams()

		if v7 then
			module7.clearAccountSwitchStartupGameParams()
			module7.flush()

			if not (fFlagEnablePioneerPostAuthGameJoin and isPioneerLaunch()) then
				experienceService:LaunchExperience(v7, "AuthTicket", nil)
			end
		end

		local v8 = Models.fromUserInfoRequest(p8)
		local v9 = false

		if fFlagEdpGameLeavePromptsPassIsRecentInstall then
			task.defer(module18, v8.userId)
		end

		if fFlagEnableRecordLogin then
			pcall(function()
				if fFlagFixPreviousAccountsListEntries then
					ensureLoginEntry(tostring(v8.userId), {
						username = v8.username,
						displayName = v8.displayName
					})
				else
					updateLoginEntryData(v8.userId, { displayName = v8.displayName })
				end
			end)
		end

		if object2:getState().CentralOverlay.OverlayType == module16.AccountAuthenticationFailureOverlay then
			object2:dispatch(module15())

			if not fFlagEnablePostAuthRoutingInAllCases and v8:isEqual(p3) then
				navigateToPostAuthLandingPage(object2, p6, p5, v8, p2, v5)
				v9 = true
			end
		end

		if not v8:isEqual(p3) then
			v8:setToLocalPlayer()
			v8:setToLocalStorage()

			if p4 then
				object2:dispatch(module6())
				p7 = false
			end

			object2:dispatch(getLocalUser())

			if fFlagUseSignalsForCountryCode then
				getCountryCodeStore(false).setCountryCode(v8.countryCode)
			else
				object2:dispatch(receivedUserCountryCode(v8.countryCode))
			end

			if not fFlagEnablePostAuthRoutingInAllCases then
				navigateToPostAuthLandingPage(object2, p6, p5, v8, p2, v5)
				v9 = true
			end

			RoactAppExperiment.initializeUserLayers(v8.userId)
		end

		if
			fFlagEnablePostAuthRoutingInAllCases
			or fFlagEnablePioneerPostAuthGameJoin and isPioneerLaunch() and not v9
		then
			navigateToPostAuthLandingPage(object2, p6, p5, v8, p2, v5)
		end

		if not p7 then
			p7 = true
			callback()
		end

		local v10 = {}
		table.insert(v10, object:andThen(function(p9)
			module7.setRobloxLocaleId(p9.generalExperienceLocale)
			module7.setGameLocaleId(p9.ugcLocale)
			LocalizationService:SetRobloxLocaleId(p9.generalExperienceLocale)
		end))

		local v11 = module5(p2, v8.userId)

		object2:dispatch(module21(p2))
		local v12

		if (not game:GetEngineFeature("SignupActionRequiredKeyAvailable") and "" or module7.getSignupActionRequired()) == "auth" then
			v12 = module23()
		else
			v12 = false
		end

		local v13 = fFlagEnablePioneerPostAuthGameJoin and isPioneerLaunch()
		table.insert(v10, v11:andThen(function(p9)
			module7.setAuthenticatedTheme(p9)

			if not (v12 or v13) then
				MemStorageService:Fire(module10.ThemeUpdate, p9)
			end
		end))

		module3.Batch(v10):andThen(function()
			module7.flush()
		end)
		handleUserLoggedIn(v8, object2)

		if fFlagEnableMagicLogin then
			setMagicLoginAdvertisement(true)
		end
	end, function(p8)
		if p8.HttpError == Enum.HttpError.ConnectFail then
			RbxAnalyticsService:ReportCounter("Network_AccountInfo_None")
		else
			RbxAnalyticsService:ReportCounter("Network_AccountInfo_Error")
		end

		if p8.StatusCode == statusCodes.UNAUTHORIZED then
			module13(module14.Failure401Unauthenticated, 1)
		else
			module13(module14.FailureUnknownError, 1)
		end

		module13(module14.Failure, 1)

		if p8.StatusCode ~= statusCodes.UNAUTHORIZED then
			module20(object2, function()
				handleAccountInfo(p2, p3, object, p4, object2, p5, callback)
			end)

			return
		end

		pcall(function()
			default2:logRobloxTelemetryCounter(telemetryConfigs.NoCookieForCachedUserTelemetryConfig, 1)
		end)

		if module25 or getFFlagKeystoreAutoLoginAvailable() then
			keystoreAnalyticsEvents.sendPageLoadEvent(keystoreEventConstants.origin.remoteLogoutDelete)
			TelemetryService:LogCounter(keystoreDeleteCredentialsTelemetryConfig, {
				customFields = { reason = "remote_logout" }
			}, 1)

			fn()
		end

		if defineFastFlag then
			module7.clearAccountSwitchStartupGameParams()
			module7.flush()
		end

		module17(p4, object2, p2, object, module22.UnauthorizedAutoLogin, nil, nil, false)
	end)
end

return handleAccountInfo
