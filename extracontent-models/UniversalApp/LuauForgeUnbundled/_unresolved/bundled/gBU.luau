local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local AppStorageService = game:GetService("AppStorageService")
local MemStorageService = game:GetService("MemStorageService")
local ContentProvider = game:GetService("ContentProvider")

local module = require("@luauforge/bundled/gwf")
require("@luauforge/bundled/gAo")

local userIdentifierType = module.UserIdentifierType

local module2 = require("@luauforge/bundled/gwp")
local module3 = require("@luauforge/bundled/gvR")
local module4 = require("@luauforge/bundled/gwc")
local module5 = require("@luauforge/bundled/gBV")
local module6 = require("@luauforge/bundled/gBd")

require("@luauforge/bundled/gBW")

local useDispatch = require("@luauforge/bundled/gwq").Hooks.RoactRodux.useDispatch
local useRoactService = require("@luauforge/bundled/gAB").useRoactService
local useAppPolicy = require("@luauforge/bundled/gAy").useAppPolicy
local launchContext = require("@luauforge/bundled/gBX").Enums.LaunchContext
local closeCentralOverlay = require("@luauforge/bundled/gwd").Thunks.CloseCentralOverlay
local setCentralOverlay = require("@luauforge/bundled/gwd").Actions.SetCentralOverlay
local notificationType = require("@luauforge/bundled/gwr").NotificationType
local centralOverlayType = require("@luauforge/bundled/gwr").CentralOverlayType
local appPage = require("@luauforge/bundled/gwr").AppPage
local openAccountSwitchingErrorOverlay = require("@luauforge/bundled/gAH").OpenAccountSwitchingErrorOverlay
local renderChallenge = require("@luauforge/bundled/gBY").Middleware.RenderChallenge
local createChallengeNetwork = require("@luauforge/bundled/gBY").Middleware.createChallengeNetwork
local challengeType = require("@luauforge/bundled/gBY").Types.ChallengeType
local twoStepVerificationActionType = require("@luauforge/bundled/gBY").Types.TwoStepVerificationActionType
local navigateDown = require("@luauforge/bundled/gBZ").Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = require("@luauforge/bundled/gAr").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/gCa").NavigationCommands else nil

local module7 = require("@luauforge/bundled/gAj")
local statusCodes = require("@luauforge/bundled/gvU").StatusCodes

local eventStreamConstants = require("@luauforge/bundled/gAj").EventStreamConstants
local module8 = require("@luauforge/bundled/gAz")
local appBtidLayers = require("@luauforge/bundled/gAA").AppBtidLayers

local module9 = require("@luauforge/bundled/gAC")
local roactNetworking = module9.RoactNetworking
local roactAnalytics = module9.RoactAnalytics
local appLinking = module9.AppLinking

local module10 = require("@luauforge/bundled/gCb")
local constants = module10.Constants
local default = module10.CredentialsProtocol.default
local credentialsProtocolErrorCodes = module10.CredentialsProtocolErrorCodes

local module11 = require("@luauforge/bundled/gAr")
local getFFlagEnableLoginAccountSelector = module11.GetFFlagEnableLoginAccountSelector
local fFlagEnableLuaAccountSwitch = module11.FFlagEnableLuaAccountSwitch
local fFlagLuaEnableDidSwitchAccount = module11.FFlagLuaEnableDidSwitchAccount
local fFlagAccountSwitchRelaunchFallback = module11.FFlagAccountSwitchRelaunchFallback
local getFStringVNGDownloadNowUrl = module11.GetFStringVNGDownloadNowUrl

local fFlagLuaEnableLoginAndSignupDifferentiatedStatusValues = module11.FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues
local fFlagAddReasonToEveryLogout = module11.FFlagAddReasonToEveryLogout
local fFlagEnablePasskeyLoginErrorLogging = module11.FFlagEnablePasskeyLoginErrorLogging
local fFlagDisableMemStorageServicePasswordEvent = module11.FFlagDisableMemStorageServicePasswordEvent
local fFlagEnableLoginV2Modalization = module11.FFlagEnableLoginV2Modalization
local fFlagEnableAccountIneligibleLoginModal = module11.FFlagEnableAccountIneligibleLoginModal
local fFlagLoginV2FullFlowDevOverride = module11.FFlagLoginV2FullFlowDevOverride
local fFlagUseGenericAccountSwitchSignOutCopy = module11.FFlagUseGenericAccountSwitchSignOutCopy
local fFlagEnableAccountSwitchSsoLogin = module11.FFlagEnableAccountSwitchSsoLogin
local fFlagFixLoginV2AccountSwitchOverlaySoftLock = module11.FFlagFixLoginV2AccountSwitchOverlaySoftLock
local module12 = require("@luauforge/bundled/gAI")
local fFlagEnablePWManagerSignupCheck = module11.FFlagEnablePWManagerSignupCheck
local getFFlagKeystoreAutoLoginAvailable = module11.GetFFlagKeystoreAutoLoginAvailable

local fFlagEnable2SVRecovery = module11.FFlagEnable2SVRecovery
local module13 = require("@luauforge/bundled/gCc")
local isTenFootInterface = require("@luauforge/bundled/gBT").isTenFootInterface

local module14 = require("@luauforge/bundled/gCd")
local module15 = require("@luauforge/bundled/gCe")
local module16 = require("@luauforge/bundled/gCf")
local module17 = require("@luauforge/bundled/gCg")
local module18 = require("@luauforge/bundled/gAt")
local module19 = require("@luauforge/bundled/gCh")
local module20 = require("@luauforge/bundled/gCi")
local fFlagSkipAccountSwitchRelaunchForPioneerLogin = module11.FFlagSkipAccountSwitchRelaunchForPioneerLogin
local isPioneerLaunch = require("@luauforge/bundled/gCj").isPioneerLaunch

local defineFastFlag = game:DefineFastFlag("LoginV2AwaitPasswordRegistration", false)

local defineFastFlag2 = game:DefineFastFlag(
	"EnableIllegalChildAccountLinkingErrorMessageOn2SVLoginV2",
	false
)
local module21 = require("@luauforge/bundled/gAn")
local module22 = require("@luauforge/bundled/gCk")
local module23 = require("@luauforge/bundled/gvX")
local module24 = require("@luauforge/bundled/gvZ")
local module25 = require("@luauforge/bundled/gwh")
local module26 = require("@luauforge/bundled/gwi")

local base64 = module4.Utils.Base64
local accountSwitcherConstants = module4.Common.AccountSwitcherConstants
local loginResult = module4.Models.LoginResult
local authClientError = module7.Events.authClientError
local authButtonClick = module7.Events.authButtonClick
local fFlagEnableTimeToLoginMetrics = module7.Flags.FFlagEnableTimeToLoginMetrics

local fFlagRestartTimeToLoginOnHumanInteractionRetry = module7.Flags.FFlagRestartTimeToLoginOnHumanInteractionRetry
local default2 = module7.RobloxTelemetry.TimeToLoginTracker.default
local loginType = module7.LoginType
local reportEphemeralCounter = module4.Analytics.reportEphemeralCounter
local appStorageUtilities = module4.Utils.AppStorageUtilities
local scheduleAccountSwitchRelaunchFallback = module4.Utils.scheduleAccountSwitchRelaunchFallback
local loginByPasskey = module4.Thunks.LoginByPasskey
local loginByCode = module4.Thunks.LoginByCode
local loginByOtp = module4.Thunks.LoginByOtp
local login = module4.Thunks.Login
local user = module4.Thunks.User
local appLoginCounterNames = module4.Enums.AppLoginCounterNames
local loginErrorCodes = module4.Enums.LoginErrorCodes
local accountLinkingAlertType = module4.Enums.AccountLinkingAlertType
local getTwoStepLoginErrorKey = module4.Utils.getTwoStepLoginErrorKey
local openCentralOverlayForLoginPasswordResetPrompt = module4.Thunks.OpenCentralOverlayForLoginPasswordResetPrompt
local openAccountIneligibleLoginModal = module4.Thunks.OpenAccountIneligibleLoginModal
local logoutAllLoggedInUsers = module4.Thunks.LogoutAllLoggedInUsers
local authLocalStorageKeys = module4.Enums.AuthLocalStorageKeys
local openAccountSelector = module4.Thunks.OpenAccountSelector
local authMemStorageKeys = module4.Enums.AuthMemStorageKeys
local twoStepRequests = module4.Http.Requests.TwoStepRequests
local redeemAuthenticationTicket = module4.Http.Requests.RedeemAuthenticationTicket
local logoutReasonNames = module4.Enums.LogoutReasonNames
local passkeyConstants = module4.Common.PasskeyConstants
local record2svCompletion = module4.Utils.record2svCompletion
local recordLogin = module4.Utils.recordLogin
local twoStepErrorCodes = module4.Enums.TwoStepErrorCodes
local getUserByUsername = module4.Thunks.GetUserByUsername
local keystoreConstants = module4.Common.KeystoreConstants
local keystoreAnalyticsEvents = module4.Analytics.KeystoreAnalyticsEvents
local keystoreEventConstants = module4.Analytics.KeystoreEventConstants
local fFlagEnableRecordLogin = require("@luauforge/bundled/gAr").FFlagEnableRecordLogin
local loginMethods = module4.Enums.LoginMethods
local getPasswordManagerUsageStore = module4.Stores.GetPasswordManagerUsageStore

local sendCode = module6.Thunks.SendCode
local resendCode = module6.Thunks.ResendCode
local constants2 = module6.Constants

local logger = require("@luauforge/bundled/gwe").Logger
local default3 = require("@luauforge/bundled/gCl").default
local telemetryConfigs = require("@luauforge/bundled/gAj").TelemetryConfigs
local iosAuthServiceHealthCounters = require("@luauforge/bundled/gAj").RobloxTelemetry.IosAuthServiceHealthCounters
local credentialSheetTelemetry = require("@luauforge/bundled/gAj").RobloxTelemetry.CredentialSheetTelemetry
local keystoreSaveCredentialsTelemetryConfig = telemetryConfigs.KeystoreSaveCredentialsTelemetryConfig
local TelemetryService = game:GetService("TelemetryService")

local isIosAuthServiceEnabled = module4.Utils.isIosAuthServiceEnabled
local coarseLoginErrorBucket = module4.Utils.coarseLoginErrorBucket
local isNonTerminalLoginError = module4.Utils.isNonTerminalLoginError

local useNavigationProps = require("@luauforge/bundled/gCa").useNavigationProps

local v5 = nil
local v6 = nil
local v7 = nil

local function getSharedExternalIdentityClient()
	if v5 ~= nil then
		return v5
	end

	local module27 = require("@luauforge/bundled/gCm")
	local create = module27.create
	local v9

	if module17 or fFlagEnableAccountSwitchSsoLogin or module19 then
		v9 = module27.createRequests(nil, nil, {
			appleUsesBrowserSignIn = fFlagEnableAccountSwitchSsoLogin and function()
				return v6.appleUsesBrowserSignIn()
			end or nil,
			usesBrowserSignIn = function()
				return module27.isDesktopBrowserSignInEnabled()
			end,
			withChallengeHandling = module19 and function(p2)
				return createChallengeNetwork(nil, p2)
			end or nil
		})
	end

	local v10 = create({
		requests = v9,
		redeemTicket = function(p2)
			v7 = nil
			return redeemAuthenticationTicket(v6.networking, p2):andThen(function(p3)
				v7 = if p3.responseBody then p3.responseBody.accountBlob else nil

				return p3
			end)
		end,
		completeSession = function(): boolean
			local v10 = v7
			v7 = nil

			if fFlagEnableAccountSwitchSsoLogin and v10 == nil then
				local accountBlob = appStorageUtilities.getAccountBlob()

				if accountBlob ~= nil and accountBlob ~= "" then
					v10 = accountBlob
				end
			end

			v6.completeLogin(v10)
			return true
		end
	})

	v5 = v10
	return v10
end

return function(props)
	local v8 = useNavigationProps(function(p2, data)
		return {
			credProtocolIsAvailableResponse = data.credProtocolIsAvailableResponse,
			forcedUsernameOverride = data.forcedUsernameOverride,
			forceDialogLayout = data.forceDialogLayout
		}
	end)

	local v9 = {
		userIdentifier = "",
		userIdentifierType = userIdentifierType.Unknown,
		numLoginAttempts = 0,
		forceLoginByUsername = false,
		availableLoginMethods = {},
		credentialsProtocolStatus = {
			fido2Supported = false,
			passwordsSupported = false,
			v2InterfaceSupported = false,
			shouldShowAuthScreenCredentialsPopup = false,
			shouldShowAuthScreenUserSpecificPasskeyPopup = false,
			initialStateUpdated = false
		},
		shouldAutoShowCredentialPopup = true,
		componentState = {
			LoginScreenV2 = {
				errorKey = "",
				userIdentifier = "",
				shouldAttemptCredentialPrefill = true
			},
			AuthenticationScreen = { errorKey = "", errorType = nil, password = "" },
			EmailOtpScreen = {
				errorKey = "",
				emailOtp = "",
				sessionToken = "",
				sentToEnteredEmail = false,
				enteredEmail = ""
			}
		},
		monoDeps = props.monoDeps,
		extraProps = v8
	}

	local v10, v11 = module2.useReducer(module22, v9)

	local ref = module2.useRef(v10.userIdentifier)
	ref.current = v10.userIdentifier

	local v12 = module8.useBrowserTrackerExperiment({ appBtidLayers.LoginLayer }, function(p2)
		local v13 = p2[appBtidLayers.LoginLayer] or {}

		return {
			showFoundationDisambiguationSelector = v13.showFoundationDisambiguationSelector or false,
			showLoginModalization = v13.showLoginModalization or false
		}
	end)

	local forceDialogLayout = v8.forceDialogLayout == true

	local v13 = fFlagEnableLoginV2Modalization
		and (forceDialogLayout or fFlagLoginV2FullFlowDevOverride or v12.showLoginModalization)
	local v14

	if module12() then
		if v13 then
			v14 = eventStreamConstants.Origin.LoginV2Modalized
		else
			v14 = eventStreamConstants.Origin.LoginV2Fullscreen
		end
	else
		v14 = nil
	end

	local v15 = module13 and isTenFootInterface()

	local v16 = useDispatch()

	local v17 = useRoactService(roactNetworking)
	local v18 = useRoactService(roactAnalytics)
	local v19 = useRoactService(appLinking)
	local v20 = useAppPolicy(function(p2)
		return p2
	end)

	local launchApp = v10.monoDeps.LaunchApp
	local resetAppState = v10.monoDeps.ResetAppState
	local logout = v10.monoDeps.Logout

	local function fn()
		return v16(module24(v17))
	end

	local function fn2(p2)
		return v16(module23(v17, p2))
	end

	local function fn3()
		return v16(launchApp(v17, nil, v18, v20, launchContext.Login))
	end

	local function fn4()
		v16(resetAppState())
		return module3.resolve()
	end

	local function fn5()
		v11({
			type = module26.SetComponentState,
			data = {
				component = module25.AuthenticationScreen,
				payload = { errorKey = "", errorType = nil, password = "" }
			}
		})

		v11({
			type = module26.SetComponentState,
			data = {
				component = module25.LoginScreenV2,
				payload = { errorKey = "", userIdentifier = "" }
			}
		})

		v11({
			type = module26.SetUserIdentifierAndType,
			data = {
				userIdentifier = "",
				userIdentifierType = userIdentifierType.Unknown
			}
		})
	end

	local passwordManagerUsageStore = getPasswordManagerUsageStore(false)

	if fFlagEnablePWManagerSignupCheck and passwordManagerUsageStore then
		passwordManagerUsageStore.resetAll()
	elseif passwordManagerUsageStore then
		passwordManagerUsageStore.setLoggedinUsingSavedPassword(false)
		passwordManagerUsageStore.setSavedPasswordAfterLogin(false)
	end

	local function fn6()
		return v16(closeCentralOverlay())
	end

	local function fn7(...)
		return v16(login(...))
	end

	local function fn8(p2)
		if not (fFlagLoginV2FullFlowDevOverride or v12.showFoundationDisambiguationSelector or module20 and v13 and forceDialogLayout) then
			return v16(openAccountSelector(p2, true, false))
		end

		local clone = table.clone(p2)
		clone.hideActions = true
		clone.showFoundationDisambiguationSelector = true
		return v16(openAccountSelector(clone, true, true))
	end

	local function fn9(): boolean
		return user.fromLocalStorage().userId ~= -1
	end

	local function fn10(p2)
		local v21 = {
			name = appPage.GenericWebPage,
			detail = p2,
			extraProps = { title = "", transitionAnimation = "SlideInFromBottom" }
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v21))
		else
			v16(navigateDown(v21))
		end
	end

	local function fn11(p2)
		local v21 = {
			name = appPage.AccountRecovery,
			extraProps = { identifier = p2, recoverPassword = true }
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v21))
		else
			v16(navigateDown(v21))
		end
	end

	local function fn12(p2)
		local v21 = fFlagSkipAccountSwitchRelaunchForPioneerLogin and isPioneerLaunch()

		if user.fromLocalStorage().userId ~= -1 and not v21 then
			v16(resetAppState())
			module3.resolve():andThen(function(p3)
				local v22 = if fFlagLuaEnableLoginAndSignupDifferentiatedStatusValues then accountSwitcherConstants.AccountSwitcherSwitchedFromLoginStatus else accountSwitcherConstants.AccountSwitcherSwitchedStatus
				appStorageUtilities.setAccountSwitchStatus(v22)
				appStorageUtilities.setAccountBlob(p2)
				appStorageUtilities.flush()

				if fFlagLuaEnableDidSwitchAccount then
					GuiService:BroadcastNotification("", notificationType.DID_SWITCH_ACCOUNT)
				else
					GuiService:BroadcastNotification("", notificationType.DID_LOG_OUT)
				end

				if fFlagAccountSwitchRelaunchFallback then
					scheduleAccountSwitchRelaunchFallback(fn3)
				end
			end, function(p3)
				appStorageUtilities.setAccountSwitchStatus("switched")
				appStorageUtilities.setAccountBlob(p2)
				appStorageUtilities.flush()
				v16(launchApp(v17, nil, v18, v20, launchContext.Login))
			end)
		else
			appStorageUtilities.setAccountBlob(p2)
			appStorageUtilities.flush()
			v16(launchApp(v17, nil, v18, v20, launchContext.Login))
		end
	end

	v6 = {
		networking = v17,
		appleUsesBrowserSignIn = function(): boolean
			return v20.getExternalIdentityAppleUsesBrowserSignIn ~= nil
				and v20.getExternalIdentityAppleUsesBrowserSignIn() == true
		end,
		completeLogin = function(p2)
			if fFlagEnableLuaAccountSwitch and p2 then
				fn12(p2)
			else
				v16(launchApp(v17, nil, v18, v20, launchContext.Login))
			end
		end
	}

	local function fn13()
		return getSharedExternalIdentityClient().getCapabilitiesAsync()
	end

	local function fn14(p2, p3)
		if module18 then
			return getSharedExternalIdentityClient().authenticate(p2, p3)
		end

		return getSharedExternalIdentityClient().authenticate(p2)
	end

	local openSsoAccountLink = if module18 then v10.monoDeps.OpenSsoAccountLink else nil

	local fn15 = openSsoAccountLink and function(p2, p3, p4)
		v16(openSsoAccountLink({
			linkCandidateTokenId = p3,
			provider = p2,
			entryContext = p4,
			completeWithTicket = getSharedExternalIdentityClient().completeWithTicket
		}))
	end or nil

	local function fn16(json)
		if json == nil then
			default3:logRobloxTelemetryCounter(
				telemetryConfigs.IosAuthServiceLoginPasswordSaveSkippedConfig,
				1,
				{ reason = "missingCredentialsJson" }
			)

			return nil
		end

		local jsonDecode = HttpService:JSONDecode(json)

		local v21 = if module14 then module15(jsonDecode) else nil

		local v22 = if module14 then v21 == nil else jsonDecode.cvalue == nil or jsonDecode.password == nil

		if v22 then
			default3:logRobloxTelemetryCounter(
				telemetryConfigs.IosAuthServiceLoginPasswordSaveSkippedConfig,
				1,
				{ reason = "missingUsernameOrPassword" }
			)

			return nil
		end

		if v10.credentialsProtocolStatus.passwordsSupported then
			local v23

			if v21 == nil then
				v23 = { username = jsonDecode.cvalue, password = jsonDecode.password }
			else
				v23 = {
					username = v21.username,
					password = v21.password,
					context = "login"
				}
			end

			local jsonEncode = HttpService:JSONEncode(v23)
			default3:logRobloxTelemetryCounter(
				telemetryConfigs.IosAuthServiceLoginPasswordSaveAttemptedConfig,
				1
			)

			return default:registerCredentials(
				default.CredentialsTypes.password,
				jsonEncode,
				constants.Defaults.PASSWORD_REGISTRATION_CREDENTIALSPROTOCOL_TIMEOUT
			):andThen(
				function(json2)
					if json2 then
						local jsonDecode2 = HttpService:JSONDecode(json2)

						if jsonDecode2.errorCode == nil then
							if passwordManagerUsageStore then
								passwordManagerUsageStore.setSavedPasswordAfterLogin(true)
							end

							logger:info("Successfully registered password.")

							authButtonClick(
								eventStreamConstants.Context.CMPasswordLogin,
								eventStreamConstants.Button.SavePassword,
								nil,
								nil,
								nil,
								v14
							)

							default3:logRobloxTelemetryCounter(
								telemetryConfigs.IosAuthServiceLoginPasswordSaveSuccessConfig,
								1
							)

							iosAuthServiceHealthCounters.reportPasswordSaveSuccess({
								credentialType = "password",
								iosAuthServiceEnabled = isIosAuthServiceEnabled()
							})
						elseif
							module14
							and jsonDecode2.errorCode == credentialsProtocolErrorCodes.RegisterCredentialsErrorCodes.PASSWORD_AUTOFILL_DISABLED
						then
							logger:info("Skipping password save: iCloud Keychain Password AutoFill is disabled.")

							if not fFlagDisableMemStorageServicePasswordEvent then
								MemStorageService:Fire(authMemStorageKeys.AuthenticatedCredentials, json)
							end

							default3:logRobloxTelemetryCounter(
								telemetryConfigs.IosAuthServiceLoginPasswordSaveSkippedConfig,
								1,
								{ reason = "passwordAutoFillDisabled" }
							)
						else
							logger:warning("Error registering password: {}", jsonDecode2.errorMsg)
							default3:logRobloxTelemetryCounter(
								telemetryConfigs.IosAuthServiceLoginPasswordSaveFailureConfig,
								1,
								{
									errorCode = tostring(jsonDecode2.errorCode)
								}
							)

							iosAuthServiceHealthCounters.reportPasswordSaveFailure({
								credentialType = "password",
								errorCode = tostring(jsonDecode2.errorCode),
								iosAuthServiceEnabled = isIosAuthServiceEnabled()
							})
						end
					end
				end,
				function(p2)
					logger:warning("Error registering password: {}", p2)
					default3:logRobloxTelemetryCounter(
						telemetryConfigs.IosAuthServiceLoginPasswordSaveFailureConfig,
						1,
						{ error = tostring(p2) }
					)

					iosAuthServiceHealthCounters.reportPasswordSaveFailure({
						credentialType = "password",
						errorCode = "transportError",
						iosAuthServiceEnabled = isIosAuthServiceEnabled()
					})
				end
			)
		end

		if not fFlagDisableMemStorageServicePasswordEvent then
			MemStorageService:Fire(authMemStorageKeys.AuthenticatedCredentials, json)
		end

		default3:logRobloxTelemetryCounter(
			telemetryConfigs.IosAuthServiceLoginPasswordSaveSkippedConfig,
			1,
			{ reason = "passwordsNotSupported" }
		)

		return nil
	end

	local function fn17(p2, p3)
		local twoStepLoginErrorKey = getTwoStepLoginErrorKey(p2)

		if p2 and p2 == twoStepErrorCodes.IllegalChildAccountLinking then
			reportEphemeralCounter(appLoginCounterNames.FailureTwoStepVerification, 1)
		else
			reportEphemeralCounter(appLoginCounterNames.FailureUnknownError, 1)
		end

		if fFlagEnableAccountIneligibleLoginModal and p2 == twoStepErrorCodes.PioneerAccountIneligible then
			p3.setInProgress(false)
			p3.setErrorKey("")
			v16(openAccountIneligibleLoginModal(function()
				props.parentNavigation.goBack()
			end, v13))
		else
			p3.setInProgress(false)
			p3.setErrorKey(twoStepLoginErrorKey)
		end
	end

	local function fn18(p2, p3, p4, p5)
		local ticket = p2.twoStepVerificationData.ticket
		local id = p2.user.id
		renderChallenge({
			title = "Authentication.Login.Label.TwoStepVerification",
			challengeType = challengeType.TwoStepVerification,
			challengeParameters = {
				actionType = twoStepVerificationActionType.Login,
				challengeId = ticket,
				userId = id,
				allowRememberDevice = true,
				clientSupports2svRecovery = fFlagEnable2SVRecovery and true or false
			},
			callbacks = {
				OnChallengeCompleted = function(p6)
					twoStepRequests.login(
						v17,
						id,
						ticket,
						p6.data.verificationToken,
						p6.data.rememberDevice
					):andThen(
						function(p7)
							module5.setDisabled(false)

							reportEphemeralCounter(appLoginCounterNames.Success, 1)

							if p5 then
								iosAuthServiceHealthCounters.reportLoginSuccess({
									credentialType = p5,
									iosAuthServiceEnabled = isIosAuthServiceEnabled()
								})
							end

							local v22 = defineFastFlag and fn16(p3)

							if v22 then
								v22:await()
							end

							if fFlagEnableRecordLogin then
								pcall(function()
									record2svCompletion(id)
								end)
							end

							if fFlagEnableLuaAccountSwitch then
								fn12(p7.responseBody and p7.responseBody.accountBlob)
							else
								v16(launchApp(v17, nil, v18, v20, launchContext.Login))
							end
						end,
						function(p7)
							if fFlagEnableTimeToLoginMetrics then
								default2.cancel()
							end

							reportEphemeralCounter(appLoginCounterNames.Failure, 1)

							if p5 then
								iosAuthServiceHealthCounters.reportLoginFailure({
									credentialType = p5,
									errorCode = "twoStepFailed",
									iosAuthServiceEnabled = isIosAuthServiceEnabled()
								})
							end

							if defineFastFlag2 then
								local success, result = pcall(function()
									return HttpService:JSONDecode(p7.Body).errors[1].code
								end)

								if not success then
									result = nil
								end

								fn17(result, p4)
							else
								reportEphemeralCounter(appLoginCounterNames.FailureUnknownError, 1)
								p4.setInProgress(false)
								p4.setErrorKey("Authentication.Login.Response.SomethingWentWrong")
							end
						end
					):finally(function()
						if not defineFastFlag then
							fn16(p3)
						end
					end)
				end,
				OnChallengeAbandoned = function()
					if fFlagEnableTimeToLoginMetrics then
						default2.cancel()
					end

					p4.setInProgress(false)
				end,
				OnChallengeInvalidated = function()
					if fFlagEnableTimeToLoginMetrics then
						default2.cancel()
					end

					p4.setInProgress(false)
					p4.setErrorKey("Authentication.Login.Response.SomethingWentWrong")
				end,
				OnChallengeLoadFailed = function()
					if fFlagEnableTimeToLoginMetrics then
						default2.cancel()
					end

					p4.setInProgress(false)
					p4.setErrorKey("Authentication.Login.Response.SomethingWentWrong")
				end
			}
		})
	end

	local function fn19(value, p2, securityQuestionsData, securityQuestionsCallback, data)
		renderChallenge({
			challengeType = challengeType.SecurityQuestions,
			challengeParameters = {
				sessionId = securityQuestionsData.sessionId,
				userId = securityQuestionsData.userId
			},
			callbacks = {
				OnChallengeCompleted = function(p3)
					securityQuestionsCallback({
						sessionId = securityQuestionsData.sessionId,
						redemptionToken = p3.data.redemptionToken
					})
				end,
				OnChallengeAbandoned = function()
					if fFlagEnableTimeToLoginMetrics then
						default2.cancel()
					end

					data.setInProgress(false)
				end,
				OnChallengeInvalidated = function()
					if fFlagEnableTimeToLoginMetrics then
						default2.cancel()
					end

					data.setInProgress(false)
					data.setErrorKey("Authentication.Login.Response.SomethingWentWrong")
				end,
				OnChallengeLoadFailed = function()
					if fFlagEnableTimeToLoginMetrics then
						default2.cancel()
					end

					data.setInProgress(false)
					data.setErrorKey("Authentication.Login.Response.SomethingWentWrong")
				end
			}
		})
	end

	local function fn20(p2, json, p3, p4)
		module5.setDisabled(false)

		module3.new(function(callback, callback2)
			if getFFlagKeystoreAutoLoginAvailable() == false or json == nil then
				callback()
				return
			end

			local jsonEncode = HttpService:JSONEncode({
				server = ContentProvider.BaseUrl
			})

			local jsonDecode = HttpService:JSONDecode(json)

			getUserByUsername(v17, jsonDecode.cvalue)():andThen(function(p5)
				if p5 and p5.id then
					return default:isAvailable(
						default.CredentialsTypes.keystore,
						keystoreConstants.KeystoreTimeout
					):andThen(function(p6)
						if p6 and p6.keystore and p6.keystore.isAvailable then
							return default:deleteAllCredentialsFromKeystore(
								default.CredentialsTypes.keystore,
								jsonEncode,
								keystoreConstants.KeystoreTimeout
							)
						end

						return module3.resolve(nil)
					end):andThen(function()
						return p5
					end)
				end

				return callback2("Invalid usernameInfo")
			end):andThen(function(p5)
				keystoreAnalyticsEvents.sendPageLoadEvent(
					keystoreEventConstants.origin.saveCredentials,
					(tostring(p5.id))
				)

				TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
					customFields = { result = "attempt" }
				}, 1)

				local jsonEncode2 = HttpService:JSONEncode({
					server = tostring(ContentProvider.BaseUrl),
					username = tostring(jsonDecode.cvalue),
					userId = tostring(p5.id),
					password = tostring(jsonDecode.password)
				})

				return default:registerCredentials(
					default.CredentialsTypes.keystore,
					jsonEncode2,
					keystoreConstants.KeystoreTimeout
				)
			end):andThen(function(p5)
				callback()
			end):catch(function(p5)
				TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
					customFields = { result = "error" }
				}, 1)

				callback2(p5)
			end)
		end):finally(function()
			if loginResult.hasTwoStepData(p2) then
				if fFlagEnableTimeToLoginMetrics then
					default2.markTwoStepVerification()
				end

				reportEphemeralCounter(appLoginCounterNames.FailureTwoStepVerification, 1)

				spawn(function()
					fn18(p2, json, p3, p4)
				end)
			else
				reportEphemeralCounter(appLoginCounterNames.Success, 1)

				if json then
					if defineFastFlag then
						local v21 = fn16(json)

						if v21 then
							v21:await()
						end
					else
						fn16(json)
					end
				end

				if fFlagEnableLuaAccountSwitch then
					fn12(p2.accountBlob)
				else
					v16(launchApp(v17, nil, v18, v20, launchContext.Login))
				end
			end

			if getFFlagEnableLoginAccountSelector() then
				v16(closeCentralOverlay())
			end
		end)
	end

	local fn21
	local function handleLoginWithFormData(p2, p3, p4, p5, p6, p7, data)
		local v21 = fn21(data)

		local v22 = p2 or v10.userIdentifier

		if
			fFlagEnableTimeToLoginMetrics
			and (fFlagRestartTimeToLoginOnHumanInteractionRetry or p4 == nil and p5 == nil and p6 == nil)
		then
			default2.start(loginType.Password, v10.userIdentifierType)
		end

		module5.setDisabled(true)

		local function fn22(p8, p9)
			local onCaptchaClosed = data.onCaptchaClosed

			if v15 and onCaptchaClosed ~= nil then
				onCaptchaClosed(p8 == true)
			end

			if p8 then
				handleLoginWithFormData(p2, p3, p9, p5, p6, p7, data)
			elseif fFlagEnableTimeToLoginMetrics then
				default2.cancel()
			end
		end

		local function fn23(p8)
			handleLoginWithFormData(p2, p3, p4, p8, p6, p7, data)
		end

		local forceLoginByUsername = v15 and data.forceLoginByUsername or v10.forceLoginByUsername
		local v25 = if v15 then data.keepMultipleAccounts else nil
		return fn7(v17, v22, p3, fn22, p4, fn23, p5, p6, forceLoginByUsername, v25):andThen(function(p8)
			AppStorageService:SetItem(authLocalStorageKeys.CredentialValue, v22)
			AppStorageService:Flush()

			if loginResult.hasTwoStepData(p8) then
				iosAuthServiceHealthCounters.reportLoginTwoStepRequired({
					credentialType = "password",
					iosAuthServiceEnabled = isIosAuthServiceEnabled()
				})
			else
				iosAuthServiceHealthCounters.reportLoginSuccess({
					credentialType = "password",
					iosAuthServiceEnabled = isIosAuthServiceEnabled()
				})

				if p7 and isIosAuthServiceEnabled() then
					credentialSheetTelemetry.report(
						telemetryConfigs.IosAuthServiceLoginCredentialSheetLoginSuccessConfig,
						{ credentialType = "password" }
					)
				end
			end

			if passwordManagerUsageStore and p7 then
				passwordManagerUsageStore.setLoggedinUsingSavedPassword(true)
			end

			local v26

			if p7 then
				v26 = nil
			else
				local v28 = {
					cvalue = v22,
					password = p3,
					authType = "login",
					canonicalUsername = 0
				}

				local v29 = if module14 then p8 and p8.user and p8.user.name else nil
				v28.canonicalUsername = v29
				v26 = HttpService:JSONEncode(v28)
			end

			local v27 = data
			module5.setDisabled(false)

			local v28 = "password"
			module3.new(function(callback, callback2)
				if getFFlagKeystoreAutoLoginAvailable() == false or v26 == nil then
					callback()
					return
				end

				local jsonEncode = HttpService:JSONEncode({
					server = ContentProvider.BaseUrl
				})

				local jsonDecode = HttpService:JSONDecode(v26)

				getUserByUsername(v17, jsonDecode.cvalue)():andThen(function(p9)
					if p9 and p9.id then
						return default:isAvailable(
							default.CredentialsTypes.keystore,
							keystoreConstants.KeystoreTimeout
						):andThen(function(p10)
							if p10 and p10.keystore and p10.keystore.isAvailable then
								return default:deleteAllCredentialsFromKeystore(
									default.CredentialsTypes.keystore,
									jsonEncode,
									keystoreConstants.KeystoreTimeout
								)
							end

							return module3.resolve(nil)
						end):andThen(function()
							return p9
						end)
					end

					return callback2("Invalid usernameInfo")
				end):andThen(function(p9)
					keystoreAnalyticsEvents.sendPageLoadEvent(
						keystoreEventConstants.origin.saveCredentials,
						(tostring(p9.id))
					)

					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "attempt" }
					}, 1)

					local jsonEncode2 = HttpService:JSONEncode({
						server = tostring(ContentProvider.BaseUrl),
						username = tostring(jsonDecode.cvalue),
						userId = tostring(p9.id),
						password = tostring(jsonDecode.password)
					})

					return default:registerCredentials(
						default.CredentialsTypes.keystore,
						jsonEncode2,
						keystoreConstants.KeystoreTimeout
					)
				end):andThen(function(p9)
					callback()
				end):catch(function(p9)
					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "error" }
					}, 1)

					callback2(p9)
				end)
			end):finally(function()
				if loginResult.hasTwoStepData(p8) then
					if fFlagEnableTimeToLoginMetrics then
						default2.markTwoStepVerification()
					end

					reportEphemeralCounter(appLoginCounterNames.FailureTwoStepVerification, 1)

					spawn(function()
						fn18(p8, v26, v27, v28)
					end)
				else
					reportEphemeralCounter(appLoginCounterNames.Success, 1)

					if v26 then
						if defineFastFlag then
							local v29 = fn16(v26)

							if v29 then
								v29:await()
							end
						else
							fn16(v26)
						end
					end

					if fFlagEnableLuaAccountSwitch then
						fn12(p8.accountBlob)
					else
						v16(launchApp(v17, nil, v18, v20, launchContext.Login))
					end
				end

				if getFFlagEnableLoginAccountSelector() then
					v16(closeCentralOverlay())
				end
			end)
		end, function(p8)
			if v15 and typeof(p8) == "table" and p8.errorCode == loginErrorCodes.Captcha then
				local onCaptchaRequired = data.onCaptchaRequired

				if onCaptchaRequired ~= nil then
					onCaptchaRequired()
				end
			end

			if not isNonTerminalLoginError(p8, {
				credentialValue = v22,
				password = p3,
				accountSelectorRequiresCredentials = true,
				accountSwitchEnabled = fFlagEnableLuaAccountSwitch
			}) then
				if fFlagEnableTimeToLoginMetrics then
					default2.cancel()
				end

				iosAuthServiceHealthCounters.reportLoginFailure({
					credentialType = "password",
					errorCode = coarseLoginErrorBucket(p8),
					iosAuthServiceEnabled = isIosAuthServiceEnabled()
				})

				if p7 and isIosAuthServiceEnabled() then
					local v26 = { credentialType = "password" }

					if p8 and p8.errorCode ~= nil then
						v26.errorCode = tostring(p8.errorCode)
					end

					credentialSheetTelemetry.report(
						telemetryConfigs.IosAuthServiceLoginCredentialSheetLoginFailureConfig,
						v26
					)
				end
			end

			v21(p8, v22, p3, true)
		end)
	end

	local function fn22(p2, sessionId, p3, p4)
		local v21 = fn21(p3)

		if fFlagEnableTimeToLoginMetrics then
			default2.start(loginType.Passkey, v10.userIdentifierType)
		end

		module5.setDisabled(true)

		return v16(loginByPasskey(v17, p2, sessionId)):andThen(function(p5)
			if loginResult.hasTwoStepData(p5) then
				iosAuthServiceHealthCounters.reportLoginTwoStepRequired({
					credentialType = "passkey",
					iosAuthServiceEnabled = isIosAuthServiceEnabled()
				})
			else
				iosAuthServiceHealthCounters.reportLoginSuccess({
					credentialType = "passkey",
					iosAuthServiceEnabled = isIosAuthServiceEnabled()
				})

				if p4 and isIosAuthServiceEnabled() then
					credentialSheetTelemetry.report(
						telemetryConfigs.IosAuthServiceLoginCredentialSheetLoginSuccessConfig,
						{ credentialType = "passkey" }
					)
				end
			end

			local v22 = p3
			module5.setDisabled(false)

			local v23 = nil

			local v24 = nil
			local v25 = "passkey"
			module3.new(function(callback, callback2)
				if getFFlagKeystoreAutoLoginAvailable() == false or v23 == nil then
					callback()
					return
				end

				local jsonEncode = HttpService:JSONEncode({
					server = ContentProvider.BaseUrl
				})

				local jsonDecode = HttpService:JSONDecode(v23)

				getUserByUsername(v17, jsonDecode.cvalue)():andThen(function(p6)
					if p6 and p6.id then
						return default:isAvailable(
							default.CredentialsTypes.keystore,
							keystoreConstants.KeystoreTimeout
						):andThen(function(p7)
							if p7 and p7.keystore and p7.keystore.isAvailable then
								return default:deleteAllCredentialsFromKeystore(
									default.CredentialsTypes.keystore,
									jsonEncode,
									keystoreConstants.KeystoreTimeout
								)
							end

							return module3.resolve(nil)
						end):andThen(function()
							return p6
						end)
					end

					return callback2("Invalid usernameInfo")
				end):andThen(function(p6)
					keystoreAnalyticsEvents.sendPageLoadEvent(
						keystoreEventConstants.origin.saveCredentials,
						(tostring(p6.id))
					)

					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "attempt" }
					}, 1)

					local jsonEncode2 = HttpService:JSONEncode({
						server = tostring(ContentProvider.BaseUrl),
						username = tostring(jsonDecode.cvalue),
						userId = tostring(p6.id),
						password = tostring(jsonDecode.password)
					})

					return default:registerCredentials(
						default.CredentialsTypes.keystore,
						jsonEncode2,
						keystoreConstants.KeystoreTimeout
					)
				end):andThen(function(p6)
					callback()
				end):catch(function(p6)
					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "error" }
					}, 1)

					callback2(p6)
				end)
			end):finally(function()
				if loginResult.hasTwoStepData(p5) then
					if fFlagEnableTimeToLoginMetrics then
						default2.markTwoStepVerification()
					end

					reportEphemeralCounter(appLoginCounterNames.FailureTwoStepVerification, 1)

					spawn(function()
						fn18(p5, v24, v22, v25)
					end)
				else
					reportEphemeralCounter(appLoginCounterNames.Success, 1)

					if v24 then
						if defineFastFlag then
							local v26 = fn16(v24)

							if v26 then
								v26:await()
							end
						else
							fn16(v24)
						end
					end

					if fFlagEnableLuaAccountSwitch then
						fn12(p5.accountBlob)
					else
						v16(launchApp(v17, nil, v18, v20, launchContext.Login))
					end
				end

				if getFFlagEnableLoginAccountSelector() then
					v16(closeCentralOverlay())
				end
			end)
		end, function(p5)
			if not isNonTerminalLoginError(p5, {
				accountSelectorRequiresCredentials = true,
				accountSwitchEnabled = fFlagEnableLuaAccountSwitch
			}) then
				if fFlagEnableTimeToLoginMetrics then
					default2.cancel()
				end

				iosAuthServiceHealthCounters.reportLoginFailure({
					credentialType = "passkey",
					errorCode = coarseLoginErrorBucket(p5),
					iosAuthServiceEnabled = isIosAuthServiceEnabled()
				})

				if p4 and isIosAuthServiceEnabled() then
					local v22 = { credentialType = "passkey" }

					if p5 and p5.errorCode ~= nil then
						v22.errorCode = tostring(p5.errorCode)
					end

					credentialSheetTelemetry.report(
						telemetryConfigs.IosAuthServiceLoginCredentialSheetLoginFailureConfig,
						v22
					)
				end
			end

			v21(p5, p2, nil)
		end)
	end

	local function handleLoginWithCode(p2, p3, p4, p5, p6)
		local v21 = fn21(p6)

		if
			fFlagEnableTimeToLoginMetrics
			and (fFlagRestartTimeToLoginOnHumanInteractionRetry or p4 == nil and p5 == nil)
		then
			default2.start(loginType.AuthCode, v10.userIdentifierType)
		end

		module5.setDisabled(true)

		return v16(loginByCode(v17, p2, p3, function(p7, p8)
			local onCaptchaClosed = p6.onCaptchaClosed

			if onCaptchaClosed ~= nil then
				onCaptchaClosed(p7 == true)
			end

			if p7 then
				handleLoginWithCode(p2, p3, p8, nil, p6)
			elseif fFlagEnableTimeToLoginMetrics then
				default2.cancel()
			end
		end, p4, function(p7)
			handleLoginWithCode(p2, p3, nil, p7, p6)
		end, p5)):andThen(function(p7)
			local v22 = p6
			module5.setDisabled(false)

			local v23 = nil

			local v24 = nil
			local v25 = nil
			module3.new(function(callback, callback2)
				if getFFlagKeystoreAutoLoginAvailable() == false or v23 == nil then
					callback()
					return
				end

				local jsonEncode = HttpService:JSONEncode({
					server = ContentProvider.BaseUrl
				})

				local jsonDecode = HttpService:JSONDecode(v23)

				getUserByUsername(v17, jsonDecode.cvalue)():andThen(function(p8)
					if p8 and p8.id then
						return default:isAvailable(
							default.CredentialsTypes.keystore,
							keystoreConstants.KeystoreTimeout
						):andThen(function(p9)
							if p9 and p9.keystore and p9.keystore.isAvailable then
								return default:deleteAllCredentialsFromKeystore(
									default.CredentialsTypes.keystore,
									jsonEncode,
									keystoreConstants.KeystoreTimeout
								)
							end

							return module3.resolve(nil)
						end):andThen(function()
							return p8
						end)
					end

					return callback2("Invalid usernameInfo")
				end):andThen(function(p8)
					keystoreAnalyticsEvents.sendPageLoadEvent(
						keystoreEventConstants.origin.saveCredentials,
						(tostring(p8.id))
					)

					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "attempt" }
					}, 1)

					local jsonEncode2 = HttpService:JSONEncode({
						server = tostring(ContentProvider.BaseUrl),
						username = tostring(jsonDecode.cvalue),
						userId = tostring(p8.id),
						password = tostring(jsonDecode.password)
					})

					return default:registerCredentials(
						default.CredentialsTypes.keystore,
						jsonEncode2,
						keystoreConstants.KeystoreTimeout
					)
				end):andThen(function(p8)
					callback()
				end):catch(function(p8)
					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "error" }
					}, 1)

					callback2(p8)
				end)
			end):finally(function()
				if loginResult.hasTwoStepData(p7) then
					if fFlagEnableTimeToLoginMetrics then
						default2.markTwoStepVerification()
					end

					reportEphemeralCounter(appLoginCounterNames.FailureTwoStepVerification, 1)

					spawn(function()
						fn18(p7, v24, v22, v25)
					end)
				else
					reportEphemeralCounter(appLoginCounterNames.Success, 1)

					if v24 then
						if defineFastFlag then
							local v26 = fn16(v24)

							if v26 then
								v26:await()
							end
						else
							fn16(v24)
						end
					end

					if fFlagEnableLuaAccountSwitch then
						fn12(p7.accountBlob)
					else
						v16(launchApp(v17, nil, v18, v20, launchContext.Login))
					end
				end

				if getFFlagEnableLoginAccountSelector() then
					v16(closeCentralOverlay())
				end
			end)
		end, function(p7)
			if typeof(p7) == "table" and p7.errorCode == loginErrorCodes.Captcha then
				local onCaptchaRequired = p6.onCaptchaRequired

				if onCaptchaRequired ~= nil then
					onCaptchaRequired()
				end
			end

			if
				fFlagEnableTimeToLoginMetrics
				and not isNonTerminalLoginError(p7, {
					credentialValue = p2,
					password = p3,
					accountSelectorRequiresCredentials = true,
					accountSwitchEnabled = fFlagEnableLuaAccountSwitch
				})
			then
				default2.cancel()
			end

			reportEphemeralCounter(appLoginCounterNames.FailureAuthCode, 1)
			v21(p7, p2, p3)
		end)
	end

	local function handleLoginWithOtp(p2, p3, p4, p5, p6)
		local v21 = fn21(p6)

		if
			fFlagEnableTimeToLoginMetrics
			and (fFlagRestartTimeToLoginOnHumanInteractionRetry or p4 == nil and p5 == nil)
		then
			default2.start(loginType.EmailOtp, userIdentifierType.Email)
		end

		module5.setDisabled(true)

		return v16(loginByOtp(v17, p2, p3, function(p7)
			handleLoginWithOtp(p2, p3, p7, p5, p6)
		end, p4, p5)):andThen(function(p7)
			AppStorageService:SetItem(authLocalStorageKeys.CredentialValue, v10.userIdentifier)

			if fFlagEnableRecordLogin then
				pcall(function()
					recordLogin(p7, loginMethods.EmailOtp, v10.userIdentifier)
				end)
			end

			local v22 = p6
			module5.setDisabled(false)

			local v23 = nil

			local v24 = nil
			local v25 = nil
			module3.new(function(callback, callback2)
				if getFFlagKeystoreAutoLoginAvailable() == false or v23 == nil then
					callback()
					return
				end

				local jsonEncode = HttpService:JSONEncode({
					server = ContentProvider.BaseUrl
				})

				local jsonDecode = HttpService:JSONDecode(v23)

				getUserByUsername(v17, jsonDecode.cvalue)():andThen(function(p8)
					if p8 and p8.id then
						return default:isAvailable(
							default.CredentialsTypes.keystore,
							keystoreConstants.KeystoreTimeout
						):andThen(function(p9)
							if p9 and p9.keystore and p9.keystore.isAvailable then
								return default:deleteAllCredentialsFromKeystore(
									default.CredentialsTypes.keystore,
									jsonEncode,
									keystoreConstants.KeystoreTimeout
								)
							end

							return module3.resolve(nil)
						end):andThen(function()
							return p8
						end)
					end

					return callback2("Invalid usernameInfo")
				end):andThen(function(p8)
					keystoreAnalyticsEvents.sendPageLoadEvent(
						keystoreEventConstants.origin.saveCredentials,
						(tostring(p8.id))
					)

					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "attempt" }
					}, 1)

					local jsonEncode2 = HttpService:JSONEncode({
						server = tostring(ContentProvider.BaseUrl),
						username = tostring(jsonDecode.cvalue),
						userId = tostring(p8.id),
						password = tostring(jsonDecode.password)
					})

					return default:registerCredentials(
						default.CredentialsTypes.keystore,
						jsonEncode2,
						keystoreConstants.KeystoreTimeout
					)
				end):andThen(function(p8)
					callback()
				end):catch(function(p8)
					TelemetryService:LogCounter(keystoreSaveCredentialsTelemetryConfig, {
						customFields = { result = "error" }
					}, 1)

					callback2(p8)
				end)
			end):finally(function()
				if loginResult.hasTwoStepData(p7) then
					if fFlagEnableTimeToLoginMetrics then
						default2.markTwoStepVerification()
					end

					reportEphemeralCounter(appLoginCounterNames.FailureTwoStepVerification, 1)

					spawn(function()
						fn18(p7, v24, v22, v25)
					end)
				else
					reportEphemeralCounter(appLoginCounterNames.Success, 1)

					if v24 then
						if defineFastFlag then
							local v26 = fn16(v24)

							if v26 then
								v26:await()
							end
						else
							fn16(v24)
						end
					end

					if fFlagEnableLuaAccountSwitch then
						fn12(p7.accountBlob)
					else
						v16(launchApp(v17, nil, v18, v20, launchContext.Login))
					end
				end

				if getFFlagEnableLoginAccountSelector() then
					v16(closeCentralOverlay())
				end
			end)
		end, function(p7)
			if
				fFlagEnableTimeToLoginMetrics
				and not isNonTerminalLoginError(p7, {
					credentialValue = p2,
					password = p3,
					accountSelectorRequiresCredentials = true,
					accountSwitchEnabled = fFlagEnableLuaAccountSwitch
				})
			then
				default2.cancel()
			end

			v21(p7, p2, p3)
		end)
	end

	local function fn23(callback, p2, p3)
		module5.setDisabled(true)

		return v16(sendCode(v17, {
			origin = constants2.otpServiceOrigin,
			contactType = constants2.otpServiceContactType,
			contactValue = p3 or v10.userIdentifier
		})):andThen(function(p4)
			callback(p4.otpSessionToken)
		end, function(p4)
			p2.setInProgress(false)
			local v22 = tonumber(p4) or 0
			local v23 = constants2.statusCodeMap[v22] or "Unknown"
			local v24 = constants2.errorMessageKeys[v23] or constants2.errorMessageKeys.Unknown
			p2.setErrorKey(v24)
		end)
	end

	local function fn24(p2, callback, p3)
		module5.setDisabled(true)

		return v16(resendCode(v17, {
			origin = constants2.otpServiceOrigin,
			contactType = constants2.otpServiceContactType,
			otpSessionToken = p2
		})):andThen(
			function(p4)
				callback(p4.otpSessionToken)
			end,
			function(p4)
				p3.setInProgress(false)
				local v22 = tonumber(p4) or 0
				local v23 = constants2.statusCodeMap[v22] or "Unknown"
				local v24 = constants2.errorMessageKeys[v23] or constants2.errorMessageKeys.Unknown
				p3.setErrorKey(v24)
			end
		)
	end

	local function fn25(data, p2, deviceBoundOnly)
		local fn26

		if p2 then
			fn26 = function()
				return fn2({
					cvalue = v10.userIdentifier,
					ctype = v10.userIdentifierType
				})
			end
		else
			fn26 = function()
				return fn()
			end
		end

		local v21 = false
		return fn26():andThen(function(p3)
			local jsonDecode = HttpService:JSONDecode(p3.authenticationOptions)
			local sessionId = p3.sessionId
			local timeout = tonumber(jsonDecode.publicKey.timeout)
			local v22

			if timeout then
				v22 = timeout / 1000
			else
				v22 = constants.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT
			end

			jsonDecode.keyType = "platform"
			jsonDecode.deviceBoundOnly = deviceBoundOnly

			if UserInputService:GetPlatform() ~= Enum.Platform.Android then
				jsonDecode.publicKey.challenge = base64.FromUrlSafeBase64(jsonDecode.publicKey.challenge)

				if jsonDecode.publicKey.allowCredentials then
					for i, allowCredential in ipairs(jsonDecode.publicKey.allowCredentials) do
						allowCredential.id = base64.FromUrlSafeBase64(allowCredential.id)
					end
				end
			end

			local jsonEncode = HttpService:JSONEncode(jsonDecode)
			default:getCredentials(default.CredentialsTypes.FIDO2, jsonEncode, v22):andThen(function(json)
				if json ~= nil then
					local jsonDecode2 = HttpService:JSONDecode(json)

					if jsonDecode2 == nil or next(jsonDecode2) == nil then
						logger:info("Passkey credential signing failed. No result returned.")
					elseif jsonDecode2.errorCode == nil then
						logger:info("Passkey credential signing completed. Attempting login.")

						jsonDecode2.id = base64.ToUrlSafeBase64(jsonDecode2.id)
						jsonDecode2.rawId = base64.ToUrlSafeBase64(jsonDecode2.rawId)
						jsonDecode2.response.signature = base64.ToUrlSafeBase64(jsonDecode2.response.signature)
						jsonDecode2.response.userHandle = base64.ToUrlSafeBase64(jsonDecode2.response.userHandle)
						jsonDecode2.response.authenticatorData = base64.ToUrlSafeBase64(jsonDecode2.response.authenticatorData)
						jsonDecode2.response.clientDataJSON = base64.ToUrlSafeBase64(jsonDecode2.response.clientDataJSON)
						data.setInProgress(true)
						v21 = true
						fn22(jsonDecode2, sessionId, data)
					else
						logger:info(
							"Passkey credential signing failed. Error {} (msg: {}) returned.",
							jsonDecode2.errorCode,
							jsonDecode2.errorMsg
						)

						local errorCode = tonumber(jsonDecode2.errorCode)
						local v23 = credentialsProtocolErrorCodes.GetCredentialsErrorCodes[errorCode or -1]
							or string.format(
								credentialsProtocolErrorCodes.UNMAPPED_ERROR_CODE,
								(tostring(jsonDecode2.errorCode))
							)

						authClientError(
							eventStreamConstants.Context.PasskeyLoginAttempt,
							v23,
							passkeyConstants.PASSKEY_FETCH_LOGIN_V2,
							v14
						)
					end
				end
			end, function(p4)
				logger:warning("Passkey credential signing failed. Error: {}", p4)
			end):await()
		end, function(p3)
			logger:warning("Fetching passkey login options failed with error code: {}", p3.errorCode)

			if p2 and not deviceBoundOnly then
				data.setErrorKey("Authentication.Login.Response.UnableToSignIn")
			end
		end):finally(function()
			if data.onCredentialsPopupAbandoned and not v21 then
				data.onCredentialsPopupAbandoned()
			end
		end)
	end

	local function fn26(p2, p3, p4, p5)
		if p2 or p3 then
			local fn27

			if p4 then
				fn27 = function()
					return fn2({
						cvalue = v10.userIdentifier,
						ctype = v10.userIdentifierType
					})
				end
			else
				fn27 = function()
					return fn()
				end
			end

			local v21 = nil
			local sessionId = nil
			local timeout = nil

			local v22 = {}

			if p2 then
				fn27():andThen(function(p6)
					v21 = HttpService:JSONDecode(p6.authenticationOptions)
					sessionId = p6.sessionId
					timeout = tonumber(v21.publicKey.timeout)
						or constants.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT
					v21.keyType = "platform"
					v21.deviceBoundOnly = true

					if UserInputService:GetPlatform() ~= Enum.Platform.Android then
						v21.publicKey.challenge = base64.FromUrlSafeBase64(v21.publicKey.challenge)

						if v21.publicKey.allowCredentials then
							for i, allowCredential in ipairs(v21.publicKey.allowCredentials) do
								allowCredential.id = base64.FromUrlSafeBase64(allowCredential.id)
							end
						end
					end
				end, function(p6)
					logger:warning(
						"Fetching passkey login options failed with error code: {}",
						p6.errorCode
					)
				end):await()

				if v21 ~= nil then
					v22.FIDO2 = v21
				end
			end

			if p3 then
				v22.password = {}

				if p4 then
					v22.password.username = v10.userIdentifier
				end
			end

			local v23

			if timeout then
				v23 = timeout / 1000
			else
				v23 = constants.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT
			end

			local v24 = false
			local jsonEncode = HttpService:JSONEncode(v22)

			if isIosAuthServiceEnabled() then
				credentialSheetTelemetry.report(telemetryConfigs.IosAuthServiceLoginCredentialSheetShownConfig)
			end

			local v25 = module16

			if v25 then
				v25 = not (v22.FIDO2 == nil) and p3
			end

			local v26 = false

			local v27 = false

			local function fn28(json)
				if json ~= nil then
					local jsonDecode = HttpService:JSONDecode(json)

					if jsonDecode == nil or not (jsonDecode.response or jsonDecode.errorCode) then
						logger:info("Generic credential fetch failed. No result returned.")

						if isIosAuthServiceEnabled() then
							credentialSheetTelemetry.report(telemetryConfigs.IosAuthServiceLoginCredentialSheetDismissedConfig)
						end
					elseif jsonDecode.errorCode == nil then
						if jsonDecode.credentialType == default.CredentialsTypes.password then
							if isIosAuthServiceEnabled() then
								credentialSheetTelemetry.report(telemetryConfigs.IosAuthServiceLoginCredentialSheetPasswordSelectedConfig)
							end

							p5.setInProgress(true)
							v24 = true
							handleLoginWithFormData(
								jsonDecode.response.username,
								jsonDecode.response.password,
								nil,
								nil,
								nil,
								true,
								p5
							)
						elseif jsonDecode.credentialType == default.CredentialsTypes.FIDO2 then
							if isIosAuthServiceEnabled() then
								credentialSheetTelemetry.report(telemetryConfigs.IosAuthServiceLoginCredentialSheetPasskeySelectedConfig)
							end

							jsonDecode.response.id = base64.ToUrlSafeBase64(jsonDecode.response.id)
							jsonDecode.response.rawId = base64.ToUrlSafeBase64(jsonDecode.response.rawId)
							jsonDecode.response.response.signature = base64.ToUrlSafeBase64(jsonDecode.response.response.signature)
							jsonDecode.response.response.userHandle = base64.ToUrlSafeBase64(jsonDecode.response.response.userHandle)
							jsonDecode.response.response.authenticatorData = base64.ToUrlSafeBase64(jsonDecode.response.response.authenticatorData)
							jsonDecode.response.response.clientDataJSON = base64.ToUrlSafeBase64(jsonDecode.response.response.clientDataJSON)
							p5.setInProgress(true)
							v24 = true
							fn22(jsonDecode.response, sessionId, p5, true)
						end
					else
						logger:info(
							"Generic credential fetch failed. Error {} (msg: {}) returned.",
							jsonDecode.errorCode,
							jsonDecode.errorMsg
						)

						local getCredentialsErrorCode = credentialsProtocolErrorCodes.GetCredentialsErrorCodes[tonumber(jsonDecode.errorCode) or -1]

						if isIosAuthServiceEnabled() then
							if getCredentialsErrorCode == "CANCELLATION_ERROR" then
								credentialSheetTelemetry.report(telemetryConfigs.IosAuthServiceLoginCredentialSheetDismissedConfig)
							else
								credentialSheetTelemetry.report(
									telemetryConfigs.IosAuthServiceLoginCredentialSheetErrorConfig,
									{
										errorCode = getCredentialsErrorCode or tostring(jsonDecode.errorCode)
									}
								)
							end
						end

						if
							fFlagEnablePasskeyLoginErrorLogging
							and type(jsonDecode.errorMsg) == "string"
						then
							authClientError(
								eventStreamConstants.Context.PasskeyLoginAttempt,
								jsonDecode.errorMsg,
								passkeyConstants.GENERIC_CREDENTIAL_FETCH_LOGIN_V2,
								v14
							)
						end

						if getCredentialsErrorCode == "NO_CREDENTIALS_FOUND" and v25 and not v26 then
							v27 = true
						end
					end
				end
			end

			local function fn29(p6)
				logger:warning("Generic credential signing failed. Error: {}", p6)

				if isIosAuthServiceEnabled() then
					local v28 = if typeof(p6) == "table" then tonumber(p6.errorCode) else tonumber(p6)
					local getCredentialsErrorCode = credentialsProtocolErrorCodes.GetCredentialsErrorCodes[v28 or -1]

					if getCredentialsErrorCode == "CANCELLATION_ERROR" then
						credentialSheetTelemetry.report(telemetryConfigs.IosAuthServiceLoginCredentialSheetDismissedConfig)
					else
						credentialSheetTelemetry.report(
							telemetryConfigs.IosAuthServiceLoginCredentialSheetErrorConfig,
							{
								errorCode = getCredentialsErrorCode or "rejected"
							}
						)
					end
				end
			end

			local function fn30(p6)
				return default:getCredentials(default.CredentialsTypes.all, p6, v23):andThen(fn28, fn29)
			end

			return default:getCredentials(default.CredentialsTypes.all, jsonEncode, v23):andThen(fn28, fn29):andThen(function()
				if not v27 then
					return nil
				end

				v26 = true
				v22.FIDO2.deviceBoundOnly = false

				if isIosAuthServiceEnabled() then
					credentialSheetTelemetry.report(
						telemetryConfigs.IosAuthServiceLoginCredentialSheetUnavailableConfig,
						{ errorCode = "noDeviceBoundCredential" }
					)
				end

				return fn30(HttpService:JSONEncode(v22))
			end):andThen(function(p6)
				if p5.onCredentialsPopupAbandoned and not v24 then
					p5.onCredentialsPopupAbandoned()
				end
			end):catch(function(p6)
				if p5.onCredentialsPopupAbandoned and not v24 then
					p5.onCredentialsPopupAbandoned()
				end
			end)
		elseif isIosAuthServiceEnabled() then
			credentialSheetTelemetry.report(
				telemetryConfigs.IosAuthServiceLoginCredentialSheetUnavailableConfig,
				{ errorCode = "noSupportedCredentials" }
			)
		end
	end

	local function fn27(p2, p3, p4, p5, p6, p7, p8, p9, p10)
		return v16(openAccountSwitchingErrorOverlay(p2, p3, p4, p5, p6, p7, p8, p9, nil, v13, p10))
	end

	local function fn28()
		return v16(openCentralOverlayForLoginPasswordResetPrompt())
	end

	local function fn29(p2, p3)
		return logoutAllLoggedInUsers(p2, p3)
	end

	local function fn30()
		return v16(setCentralOverlay(centralOverlayType.NewAppAvailableModal, {
			onButtonActivated = function()
				v19:openURL(getFStringVNGDownloadNowUrl())
			end
		}))
	end

	local function fn31(usersData, value, p2, data)
		local v21 = ""

		if data.isLoginByOtp then
			v21 = eventStreamConstants.Context.DisambiguationOTP
		elseif v10.userIdentifierType == userIdentifierType.Email then
			v21 = eventStreamConstants.Context.DisambiguationEmail
		elseif v10.userIdentifierType == userIdentifierType.Phone then
			v21 = eventStreamConstants.Context.DisambiguationPhone
		end

		fn8({
			origin = eventStreamConstants.Context.Login,
			context = v21,
			users = usersData,
			onAccountSelection = function(p3)
				if data.isLoginByOtp then
					handleLoginWithOtp(value, p2, nil, p3, data)
				else
					handleLoginWithFormData(value, p2, nil, nil, p3, false, data):await()
				end
			end,
			onAccountSelectionAbandoned = function()
				if fFlagEnableTimeToLoginMetrics then
					default2.cancel()
				end

				data.setInProgress(false)
				v16(closeCentralOverlay())
			end,
			titleTextKey = v13 and "Authentication.Login.Label.SelectAnAccount" or "Authentication.Login.Label.AccountSelectorTitle"
		})
	end

	local function fn32(state)
		fn5()
		v11({
			type = module26.SetComponentState,
			data = {
				component = module25.LoginScreenV2,
				payload = { errorKey = state.errorKey }
			}
		})

		v11({ type = module26.ForceLoginByUsername })
	end

	local function fn33(data)
		if data.errorCode == loginErrorCodes.IncorrectCValueOrPassword then
			reportEphemeralCounter(appLoginCounterNames.FailureCredentials, 1)
		elseif data.errorCode == loginErrorCodes.AccountLocked then
			reportEphemeralCounter(appLoginCounterNames.FailurePasswordReset, 1)
		elseif data.errorCode == loginErrorCodes.CTypeNotSupported then
			reportEphemeralCounter(appLoginCounterNames.FailureBadRequest, 1)
		elseif data.errorCode == loginErrorCodes.CValueAndPasswordRequired then
			reportEphemeralCounter(appLoginCounterNames.FailureBadRequest, 1)
		elseif data.errorCode == loginErrorCodes.SecurityQuestions then
			reportEphemeralCounter(appLoginCounterNames.FailureSecurityQuestions, 1)
		elseif data.errorCode == loginErrorCodes.MultipleUsersPerCredential then
			reportEphemeralCounter(appLoginCounterNames.FailureMultipleUsersPerCredential, 1)
		elseif data.HttpError == Enum.HttpError.OK and data.StatusCode == statusCodes.TOO_MANY_REQUESTS then
			reportEphemeralCounter(appLoginCounterNames.FailureThrottled, 1)
		elseif data.HttpError == Enum.HttpError.OK and data.StatusCode == statusCodes.REQUEST_TIMEOUT then
			reportEphemeralCounter(appLoginCounterNames.FailureTimeout, 1)
		elseif data.HttpError == Enum.HttpError.OK and data.StatusCode == statusCodes.BAD_REQUEST then
			reportEphemeralCounter(appLoginCounterNames.FailureBadRequest, 1)
		elseif data.HttpError == Enum.HttpError.OK and data.StatusCode == statusCodes.NOT_FOUND then
			reportEphemeralCounter(appLoginCounterNames.FailureNotFound, 1)
		elseif
			data.HttpError == Enum.HttpError.OK
			and data.StatusCode == statusCodes.INTERNAL_SERVER_ERROR
		then
			reportEphemeralCounter(appLoginCounterNames.FailureInternalServerError, 1)
		else
			reportEphemeralCounter(appLoginCounterNames.FailureUnknownError, 1)
		end
	end

	fn21 = function(data)
		local function handleLoginError(state, value, p2, p3)
			local v21 = state.errorCode == loginErrorCodes.MultipleUsersPerCredential
			local v22 = state.errorCode == loginErrorCodes.SecurityQuestions
			local v23 = (v21 or v22) and true or false
			reportEphemeralCounter(appLoginCounterNames.Failure, 1)

			fn33(state)

			authClientError(data.eventContext, state.errorCode, nil, data.eventOrigin)

			local function fn34()
				if fFlagEnableTimeToLoginMetrics then
					default2.cancel()
				end

				data.setInProgress(v23)
				v16(closeCentralOverlay())
			end

			local function fn35()
				if fFlagEnableTimeToLoginMetrics then
					default2.cancel()
				end

				data.setInProgress(v23)
			end

			local function fn36()
				local v24 = user.fromLocalStorage().userId ~= -1
				data.setInProgress(true)
				logoutAllLoggedInUsers(v17, v24):await()

				local v25 = false

				if p3 then
					local success, result = pcall(function()
						local v35 = if v15 then data.forceLoginByUsername or v10.forceLoginByUsername else nil
						return fn7(v17, value, p2, nil, nil, nil, nil, nil, v35):expect()
					end)

					if success and result and not loginResult.hasTwoStepData(result) then
						if fFlagEnableLuaAccountSwitch then
							fn12(result.accountBlob)
						else
							v16(launchApp(v17, nil, v18, v20, launchContext.Login))
						end

						return
					end
				else
					v25 = type(value) ~= "string" or false
				end

				if v24 == true then
					v16(resetAppState())
					module3.resolve()

					AppStorageService:SetItem(authLocalStorageKeys.CredentialValue, "")
					AppStorageService:Flush()

					local v26 = if v25 then accountSwitcherConstants.AccountSwitcherPendingPasskeyLoginV2AfterLogoutAll else accountSwitcherConstants.AccountSwitcherPendingLoginV2AfterLogoutAll
					appStorageUtilities.setAccountSwitchStatus(v26)
					appStorageUtilities.flush()

					if fFlagAddReasonToEveryLogout then
						v16(logout(
							v17,
							GuiService,
							logoutReasonNames.LoginContextAccountSwitchingErrorOverlay
						))
					else
						v16(logout(v17, GuiService, nil))
					end
				end

				data.setInProgress(false)
				v16(closeCentralOverlay())
			end

			if
				fFlagEnableAccountIneligibleLoginModal
				and state.errorCode == loginErrorCodes.PioneerAccountIneligible
			then
				data.setErrorKey("")
				data.setInProgress(false)
				v16(openAccountIneligibleLoginModal(function()
					props.parentNavigation.goBack()
				end, v13))
			else
				local v24 = fFlagUseGenericAccountSwitchSignOutCopy and not p3

				if
					fFlagEnableLuaAccountSwitch
					and state.errorCode == loginErrorCodes.EmptyAccountSwitchBlobRequired
				then
					data.setErrorKey("")
					local v25 = if p3 then value else ref.current
					appStorageUtilities.setAccountSwitchTargetUsername(v25)

					local accountSwitcherLoginEmptyBlobRequiredError = accountSwitcherConstants.AccountSwitcherLoginEmptyBlobRequiredError

					if not fFlagFixLoginV2AccountSwitchOverlaySoftLock then
						fn35 = nil
					end

					v16(openAccountSwitchingErrorOverlay(
						"Authentication.AccountSwitch.Header.SignOutOtherAccounts",
						v24 and "Authentication.AccountSwitch.Description.ContinueSignOutOthersGeneric" or "Authentication.AccountSwitch.Description.ContinueSignOutOthers",
						"Authentication.AccountSwitch.Action.Continue",
						"Authentication.CrossDevice.Action.CancelLogin",
						fn36,
						fn34,
						accountSwitcherLoginEmptyBlobRequiredError,
						v25 or nil,
						nil,
						v13,
						fn35
					))
				elseif
					fFlagEnableLuaAccountSwitch
					and state.errorCode == loginErrorCodes.ParentEmptyAccountSwitchBlobRequired
				then
					data.setErrorKey("")
					local v25 = if p3 then value else ref.current
					appStorageUtilities.setAccountSwitchTargetUsername(v25)

					local accountSwitcherParentLoginEmptyBlobRequiredError = accountSwitcherConstants.AccountSwitcherParentLoginEmptyBlobRequiredError

					if not fFlagFixLoginV2AccountSwitchOverlaySoftLock then
						fn35 = nil
					end

					v16(openAccountSwitchingErrorOverlay(
						"Authentication.AccountSwitch.Header.SignOutOtherAccounts",
						v24 and "Authentication.AccountSwitch.Description.ContinueSignOutOthersGeneric" or "Authentication.AccountSwitch.Description.ContinueSignOutOthers",
						"Authentication.AccountSwitch.Action.Continue",
						"Authentication.CrossDevice.Action.CancelLogin",
						fn36,
						fn34,
						accountSwitcherParentLoginEmptyBlobRequiredError,
						v25 or nil,
						nil,
						v13,
						fn35
					))
				elseif
					state.errorCode == loginErrorCodes.MoreThanOneUsername
					and not (v15 and data.treatsCredentialsCollisionAsError)
				then
					fn32(state)
					data.navigation.navigate(module25.LoginScreenV2)
				else
					if state.errorCode == loginErrorCodes.AccountLocked then
						v16(openCentralOverlayForLoginPasswordResetPrompt())
					end

					if state.errorCode == loginErrorCodes.GlobalAppAccessDeniedVNG then
						fn30()
					end

					if v22 and state.securityQuestionsData and state.securityQuestionsCallback then
						spawn(function()
							fn19(
								value,
								p2,
								state.securityQuestionsData,
								state.securityQuestionsCallback,
								data
							)
						end)
					elseif v21 and state.usersData and value and p2 then
						local onAccountSelectionRequired = if v15 then data.onAccountSelectionRequired else nil

						if onAccountSelectionRequired then
							onAccountSelectionRequired(state.usersData, function(p4)
								if data.isLoginByOtp then
									handleLoginWithOtp(value, p2, nil, p4, data)
								else
									handleLoginWithFormData(value, p2, nil, nil, p4, false, data)
								end
							end)
						else
							fn31(state.usersData, value, p2, data)
						end
					else
						if v15 and p3 then
							if state.errorCode == loginErrorCodes.PlatformNotSupported then
								state.errorKey = "Authentication.Login.Error.PlatformAccountConnectionFailure"
							elseif v20.getLinkedAuthEndpointsEnabled() then
								if state.errorCode == loginErrorCodes.AccountLinkingRequired then
									v16(setCentralOverlay(centralOverlayType.AccountLinkingAlert, {
										alertType = accountLinkingAlertType.IncompatibleAccounts,
										userFacingMessage = state.userFacingMessage
									}))
								elseif state.errorCode == loginErrorCodes.AccountLinkingFailed then
									v16(setCentralOverlay(centralOverlayType.AccountLinkingAlert, {
										alertType = accountLinkingAlertType.RetryLogInConnectionFailure
									}))
								end
							end
						end

						data.setErrorKey(state.errorKey or "Authentication.Login.Response.SomethingWentWrong")
						data.setInProgress(v23)
					end
				end
			end
		end

		return handleLoginError
	end

	return module2.createElement(module21.Provider, {
		value = {
			state = v10,
			dispatch = v11,
			parentNavigation = props.parentNavigation,
			showLoginModalization = v13,
			isDialogLayoutForced = v13 and forceDialogLayout,
			isPageVisible = not fFlagEnableLoginV2Modalization or props.isVisible ~= false,
			eventOrigin = v14,
			utils = {
				handleLoginCompletionWithAccountSwitching = fn12,
				handleLoginResult = fn20,
				showPasskeyLoginPopup = fn25,
				showGenericCredentialLoginPopup = fn26,
				handleLoginWithCode = handleLoginWithCode,
				handleLoginWithFormData = handleLoginWithFormData,
				handleLoginWithPasskey = fn22,
				handleLoginWithOtp = handleLoginWithOtp,
				handleSendEmailOtp = fn23,
				handleResendEmailOtp = fn24,
				openAccountSwitchingErrorOverlay = fn27,
				openPasswordResetPrompt = fn28,
				openWebView = fn10,
				openAccountRecovery = fn11,
				logoutAllLoggedInUsers = fn29,
				logoutWithoutShowConfirmation = function(p2, p3, p4)
					return v16(logout(p2, p3, p4))
				end,
				openNewAppAvailableModal = fn30,
				closeCentralOverlay = fn6,
				clearApp = fn4,
				openAccountSelector = fn31,
				handleCredentialsCollision = fn32,
				registerPassword = fn16,
				isUserAuthenticated = fn9,
				getExternalIdentityCapabilities = fn13,
				authenticateWithExternalIdentity = fn14,
				openSsoAccountLink = fn15
			}
		}
	}, props.children)
end
