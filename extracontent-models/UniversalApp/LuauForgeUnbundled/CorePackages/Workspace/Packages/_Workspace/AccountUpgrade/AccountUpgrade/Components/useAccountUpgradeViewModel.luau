local LocalizationService = game:GetService("LocalizationService")

local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/Promise")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/React")

local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/Localization").Hooks.useLocalization
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/RobloxAppHooks").useRoactService
local roactNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/RoactServiceTags").RoactNetworking
local AuthCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AuthCommon")
local AuthAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AuthAnalytics")
local eventStreamConstants = AuthAnalytics.EventStreamConstants
local authButtonClick = AuthAnalytics.Events.authButtonClick
local authClientError = AuthAnalytics.Events.authClientError
local usernameSuggestor = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AuthSignup").Thunks.UsernameSuggestor
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/SharedFlags")
local fFlagAllowCurrentUsernameOnSignup = SharedFlags.FFlagAllowCurrentUsernameOnSignup
local getFFlagEnableAuditForSinglePageSignUp = SharedFlags.GetFFlagEnableAuditForSinglePageSignUp
local dateHelper = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/Time").DateHelper
local FFlagEnableDesktopSsoSignupDialog = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FFlagEnableDesktopSsoSignupDialog")
local AccountUpgradeField = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/AccountUpgradeField")
local AccountUpgradeFlow = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/AccountUpgradeFlow")
local AccountUpgradeSurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/AccountUpgradeSurface")
local AccountUpgradeAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Analytics/AccountUpgradeAnalytics")
local getFlowSpec = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/FlowSpec").getFlowSpec
local computeIsAccountUpgradeButtonEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Utils/computeIsAccountUpgradeButtonEnabled")
local getAccountUpgradeErrorCode = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Utils/getAccountUpgradeErrorCode")
local getAccountUpgradeErrorTextKey = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Utils/getAccountUpgradeErrorTextKey")
local resolveFieldStates = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Utils/resolveFieldStates")

local useMarketingConsent = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Hooks/useMarketingConsent")
local useSignupAgreementIds = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Hooks/useSignupAgreementIds")
local useTextFieldValue = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Hooks/useTextFieldValue")
local FFlagAccountUpgradeOAuthTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FFlagAccountUpgradeOAuthTelemetry")
local FFlagAccountUpgradeOAuthDialogFitsContent = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FFlagAccountUpgradeOAuthDialogFitsContent")
local FFlagAccountUpgradeMarketingConsent = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FFlagAccountUpgradeMarketingConsent")
local FFlagAccountUpgradeSendAgreementIds = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FFlagAccountUpgradeSendAgreementIds")
require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Components/AccountUpgradeView")
require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Components/AccountUpgradeFields")

local inputValidity = AuthCommon.Enums.InputValidity
local userGender = AuthCommon.Enums.UserGender
local usernameValidationContext = AuthCommon.Enums.UsernameValidationContext
local isStringEmail = AuthCommon.Utils.isStringEmail
local accountUpgradeRequest = AuthCommon.Http.Requests.AccountUpgradeRequest

local v5 = {
	startTermsTag = "<a href=\"terms\">",
	endTermsTag = "</a>",
	startPrivacyTag = "<a href=\"privacy\">",
	endPrivacyTag = "</a>"
}

local function noop() end

local v6 = {
	text = nil,
	isChecked = false,
	isDisabled = false,
	onToggled = noop,
	submit = noop
}

local function hasField(p2, p3): boolean
	return table.find(p2.requiredFields, p3) ~= nil or table.find(p2.optionalFields, p3) ~= nil
end

local v7 = {
	[AccountUpgradeField.Birthday] = "Authentication.SignUp.Response.BirthdayMustBeSetFirst",
	[AccountUpgradeField.Username] = "Authentication.SignUp.Response.UsernameMustBeSetFirst"
}

local function getSummaryErrorTextKey(p2, p3)
	local blockingField = p2.blockingField

	if blockingField == nil then
		return p3
	end

	return assert(v7[blockingField], `Account upgrade field has no blocker error key: {blockingField}`)
end

local function resolveLegalText(flowSpec, data)
	local v8 = if data.flow == AccountUpgradeFlow.OAuth then FFlagAccountUpgradeOAuthDialogFitsContent else FFlagEnableDesktopSsoSignupDialog

	if not v8 or data.hidesLegalText == true then
		return {}
	end

	local linkedPlatformAccountName = if flowSpec.linkedAccountLegalTextKey then data.linkedPlatformAccountName else nil

	if linkedPlatformAccountName then
		return {
			activeKey = flowSpec.linkedAccountLegalTextKey,
			linkedPlatformAccountName = linkedPlatformAccountName
		}
	end

	local clone

	if flowSpec.legalTextKey then
		clone = table.clone(v5)
		clone[1] = flowSpec.legalTextKey
	end

	return { activeKey = flowSpec.legalTextKey, standardKey = clone }
end

local function reportEmail() end

local function useAccountUpgradeViewModel(data)
	local flow = data.flow or AccountUpgradeFlow.Pioneer
	local flowSpec = getFlowSpec(flow)
	assert(flowSpec ~= nil, `Unsupported account upgrade flow: {flow}`)
	local surface = data.surface or AccountUpgradeSurface.Dialog

	local v8 = if FFlagAccountUpgradeOAuthTelemetry then AccountUpgradeAnalytics.getEventOrigin(flow, surface) else flow

	local v9 = useRoactService(roactNetworking)
	local submit = if FFlagEnableDesktopSsoSignupDialog then data.submit else nil
	local v10 = FFlagEnableDesktopSsoSignupDialog and flowSpec.hostReportsSubmit == true
	local currentUsername = if fFlagAllowCurrentUsernameOnSignup then data.currentUsername else nil

	local state, setState = React.useState(nil)
	local useState = React.useState
	local v11

	if currentUsername == nil or currentUsername == "" then
		v11 = inputValidity.Unvalidated
	else
		v11 = inputValidity.Valid
	end

	local state2, setState2 = useState(v11)

	local state3, setState3 = React.useState(inputValidity.Unvalidated)
	local state4, setState4 = React.useState(userGender.Unknown)
	local state5, setState5 = React.useState(false)
	local state6, setState6 = React.useState(false)
	local state7, setState7 = React.useState(false)
	local state8, setState8 = React.useState(true)
	local state9, setState9 = React.useState({})
	local state10, setState10 = React.useState(false)

	local state11, setState11 = React.useState(nil)

	local ref = React.useRef(false)

	React.useEffect(function()
		if FFlagAccountUpgradeOAuthTelemetry then
			AccountUpgradeAnalytics.reportOpened(flow, surface)
		end
	end, { flow, surface })

	local v12 = React.useCallback(function()
		setState2(inputValidity.Unvalidated)
		setState9({})
	end, {})

	local v13 = React.useCallback(function()
		setState3(inputValidity.Unvalidated)
	end, {})

	local v14 = useTextFieldValue(currentUsername, v12)

	local ref2 = React.useRef(currentUsername)
	local v15 = useTextFieldValue(nil, v13)
	local v16 = useTextFieldValue(nil, reportEmail)

	local v17 = FFlagEnableDesktopSsoSignupDialog and data.isHidden == true
	local onChanged = v15.onChanged
	local valueRef = v14.valueRef

	if FFlagEnableDesktopSsoSignupDialog then
		React.useEffect(function()
			if v17 then
				ref2.current = valueRef.current
				onChanged("")
			end
		end, { v17, onChanged, valueRef })
	end

	local value = v14.value
	local value2 = v15.value
	local value3 = v16.value
	local v18 = value3 == "" or isStringEmail(value3)
	local v19 = value3 ~= "" and not v18 and "Authentication.SignUp.Response.InvalidEmail" or nil
	local monthsLocalizationKeys = dateHelper.MonthsLocalizationKeys
	local v20 = if state then monthsLocalizationKeys[state.Month] else nil
	local errorTextKey

	if not (state11 == nil or state11.isHandled) then
		local v21 = if not submit then state11.errorCode else nil
		errorTextKey = state11.errorTextKey or getAccountUpgradeErrorTextKey(v21)
	end

	local onLegalLinkSelected = data.onLegalLinkSelected
	local v21

	if FFlagEnableDesktopSsoSignupDialog or FFlagAccountUpgradeOAuthTelemetry or FFlagAccountUpgradeOAuthDialogFitsContent then
		v21 = React.useCallback(function(p2)
			if p2 == "terms" then
				if FFlagAccountUpgradeOAuthTelemetry then
					AccountUpgradeAnalytics.reportLegalLinkActivated(flow, surface, "terms")
				end

				if onLegalLinkSelected then
					onLegalLinkSelected("terms")
				end
			elseif p2 == "privacy" then
				if FFlagAccountUpgradeOAuthTelemetry then
					AccountUpgradeAnalytics.reportLegalLinkActivated(flow, surface, "privacy")
				end

				if onLegalLinkSelected then
					onLegalLinkSelected("privacy")
				end
			end
		end, { flow, surface, onLegalLinkSelected })
	end

	local v22 = FFlagEnableDesktopSsoSignupDialog

	if v22 then
		v22 = flowSpec.capturesAuditContent == true and getFFlagEnableAuditForSinglePageSignUp()
	end

	local legalText = resolveLegalText(flowSpec, data)
	local activeKey = legalText.activeKey
	local linkedPlatformAccountName = legalText.linkedPlatformAccountName

	local v23 = FFlagAccountUpgradeSendAgreementIds

	if v23 then
		v23 = flow == AccountUpgradeFlow.OAuth and submit == nil and activeKey ~= nil
	end

	local v24 = if FFlagAccountUpgradeSendAgreementIds then useSignupAgreementIds(v23) else nil

	local v28 = useLocalization({
		titleText = flowSpec.titleTextKey,
		subtitleText = flowSpec.subtitleTextKey,
		legalText = legalText.standardKey,
		legalTextTemplate = if v22 then activeKey else nil,
		usernameTitle = v22 and "Authentication.Login.Label.Username" or nil,
		passwordTitle = v22 and "CommonUI.Messages.Label.Password" or nil,
		birthdayLabel = "Authentication.SignUp.Label.Birthday",
		birthdayPlaceholder = "Authentication.SignUp.Description.BirthdayHint",
		usernamePlaceholder = "Authentication.SignUp.Message.Username.NoRealNameUse",
		usernameSuggestionPrompt = "Authentication.SignUp.Description.Try",
		passwordPlaceholder = "Authentication.SignUp.Label.PasswordPlaceholder",
		emailLabel = "Authentication.Login.Label.Email",
		emailPlaceholder = "Authentication.SignUp.Label.EnterYourEmail",
		genderLabel = "Authentication.SignUp.Label.Gender",
		femaleText = "Authentication.SignUp.Label.GenderFemale",
		maleText = "Authentication.SignUp.Label.GenderMale",
		saveText = flowSpec.submitTextKey,
		emailError = v19,
		submitError = errorTextKey,
		monthText = v20,
		dayAffix = dateHelper.DayAffixLocalizationKey,
		yearAffix = dateHelper.YearAffixLocalizationKey
	})
	local legalText2

	if FFlagEnableDesktopSsoSignupDialog then
		legalText2 = useLocalization({
			legalText = linkedPlatformAccountName and {
				flowSpec.linkedAccountLegalTextKey,
				platform = linkedPlatformAccountName,
				ctaButton = v28.saveText
			} or nil
		}).legalText
	end

	local v29

	if FFlagEnableDesktopSsoSignupDialog then
		v29 = React.useMemo(function()
			if not v22 then
				return nil
			end

			local translationEntries = {}
			local function add(p2, p3, p4)
				if p3 ~= nil then
					table.insert(translationEntries, {
						translationKey = p2,
						translatedSourceString = p3,
						parameters = p4
					})
				end
			end

			local v30 = flowSpec
			local birthday = AccountUpgradeField.Birthday

			if
				table.find(v30.requiredFields, birthday) ~= nil
				or table.find(v30.optionalFields, birthday) ~= nil
			then
				local birthdayLabel = v28.birthdayLabel

				if birthdayLabel ~= nil then
					table.insert(translationEntries, {
						translationKey = "Authentication.SignUp.Label.Birthday",
						translatedSourceString = birthdayLabel,
						parameters = nil
					})
				end
			end

			local usernameTitle = v28.usernameTitle

			if usernameTitle ~= nil then
				table.insert(translationEntries, {
					translationKey = "Authentication.Login.Label.Username",
					translatedSourceString = usernameTitle,
					parameters = nil
				})
			end

			local v31 = flowSpec
			local password = AccountUpgradeField.Password

			if
				table.find(v31.requiredFields, password) ~= nil
				or table.find(v31.optionalFields, password) ~= nil
			then
				local passwordTitle = v28.passwordTitle

				if passwordTitle ~= nil then
					table.insert(translationEntries, {
						translationKey = "CommonUI.Messages.Label.Password",
						translatedSourceString = passwordTitle,
						parameters = nil
					})
				end
			end

			local v32 = flowSpec
			local email = AccountUpgradeField.Email

			if
				table.find(v32.requiredFields, email) ~= nil
				or table.find(v32.optionalFields, email) ~= nil
			then
				local emailLabel = v28.emailLabel

				if emailLabel ~= nil then
					table.insert(translationEntries, {
						translationKey = "Authentication.Login.Label.Email",
						translatedSourceString = emailLabel,
						parameters = nil
					})
				end
			end

			local v33 = flowSpec
			local gender = AccountUpgradeField.Gender

			if
				table.find(v33.requiredFields, gender) ~= nil
				or table.find(v33.optionalFields, gender) ~= nil
			then
				local genderLabel = v28.genderLabel

				if genderLabel ~= nil then
					table.insert(translationEntries, {
						translationKey = "Authentication.SignUp.Label.Gender",
						translatedSourceString = genderLabel,
						parameters = nil
					})
				end
			end

			if not activeKey then
				return translationEntries
			end

			local v34 = activeKey
			local legalTextTemplate = v28.legalTextTemplate
			local v35

			if linkedPlatformAccountName then
				v35 = { platform = linkedPlatformAccountName, ctaButton = v28.saveText }
			else
				v35 = v5
			end

			if legalTextTemplate ~= nil then
				table.insert(translationEntries, {
					translationKey = v34,
					translatedSourceString = legalTextTemplate,
					parameters = v35
				})
			end

			return translationEntries
		end, {
			v22,
			flowSpec,
			activeKey,
			linkedPlatformAccountName,
			v28.saveText,
			v28.birthdayLabel,
			v28.usernameTitle,
			v28.passwordTitle,
			v28.emailLabel,
			v28.genderLabel,
			v28.legalTextTemplate
		})
	end

	local v30 = (state == nil or v28.monthText == nil) and ""
		or dateHelper:GetFormattedFullString(
			v28.monthText,
			state.Day,
			v28.dayAffix,
			state.Year,
			v28.yearAffix,
			" ",
			LocalizationService.RobloxLocaleId
		)

	local v32 = { spec = flowSpec, isSatisfied = 0 }

	local v33 = {
		[AccountUpgradeField.Birthday] = state ~= nil
	}
	local username = AccountUpgradeField.Username
	v33[username] = value ~= "" and state2 ~= inputValidity.Invalid
	local password = AccountUpgradeField.Password
	v33[password] = value2 ~= "" and state3 == inputValidity.Valid
	v32.isSatisfied = v33
	local v36 = resolveFieldStates(v32)

	local v37 = v36[AccountUpgradeField.Username]
	local v38 = v36[AccountUpgradeField.Password]
	assert(v37 ~= nil, "Account upgrade flow must include a username state")

	local v39 = React.useMemo(function()
		return {
			birthday = not state and "" or state:FormatForEndpoint(),
			context = usernameValidationContext.Signup,
			currentUsername = currentUsername
		}
	end, { state, currentUsername })

	local v40 = React.useMemo(function()
		return { username = value }
	end, { value })

	local v41 = React.useCallback(function(p2, p3)
		setState2(p3)

		if state == nil or p2 == "" then
			return
		end

		usernameSuggestor.suggestUsernames(
			v9,
			p2,
			state:FormatForEndpoint(),
			usernameValidationContext.Signup
		):andThen(function(p4)
			if v14.valueRef.current == p2 and p4.shouldUpdateState then
				setState9(p4.suggestions or {})
			end
		end)
	end, { v9, state, v14.valueRef })

	local v42 = React.useCallback(function(p2, p3)
		setState3(p3)
	end, {})

	local onFieldInteraction = if FFlagEnableDesktopSsoSignupDialog then data.onFieldInteraction else nil

	local v43 = React.useCallback(function()
		if FFlagAccountUpgradeOAuthTelemetry then
			AccountUpgradeAnalytics.reportBirthdayActivated(flow, surface)
		end

		if onFieldInteraction then
			onFieldInteraction("BirthdayFocused")
		end

		setState5(true)
	end, { flow, surface, onFieldInteraction })

	local v44 = React.useCallback(function()
		if FFlagAccountUpgradeOAuthTelemetry then
			AccountUpgradeAnalytics.reportBirthdayPickerClosed(flow, surface)
		end

		setState5(false)
	end, { flow, surface })
	local v45

	if FFlagAccountUpgradeOAuthTelemetry then
		v45 = React.useCallback(function()
			AccountUpgradeAnalytics.reportBirthdayPickerAllPicked(flow, surface)
		end, { flow, surface })
	end

	local v46 = React.useCallback(function(p2)
		if FFlagAccountUpgradeOAuthTelemetry then
			AccountUpgradeAnalytics.reportBirthdayConfirmed(flow, surface)
		end

		if onFieldInteraction then
			onFieldInteraction("BirthdayConfirmed")
		end

		setState(p2)
		setState5(false)
	end, { flow, surface, onFieldInteraction })
	local v47

	if FFlagEnableDesktopSsoSignupDialog or FFlagAccountUpgradeOAuthTelemetry then
		v47 = React.useCallback(function()
			if FFlagAccountUpgradeOAuthTelemetry then
				AccountUpgradeAnalytics.reportUsernameFocused(flow, surface)
			end

			if onFieldInteraction then
				onFieldInteraction("UsernameFocused")
			end
		end, { flow, surface, onFieldInteraction })
	end

	local v48

	if FFlagEnableDesktopSsoSignupDialog then
		v48 = React.useCallback(function()
			if onFieldInteraction then
				onFieldInteraction("PasswordFocused")
			end
		end, { onFieldInteraction })
	end

	local v49

	if FFlagEnableDesktopSsoSignupDialog or FFlagAccountUpgradeOAuthTelemetry then
		v49 = React.useCallback(function(p2)
			local v50 = if p2 == userGender.Unknown then state4 else p2

			if FFlagAccountUpgradeOAuthTelemetry then
				AccountUpgradeAnalytics.reportGenderActivated(flow, surface, v50)
			end

			if onFieldInteraction then
				onFieldInteraction(v50 == userGender.Male and "GenderMaleActivated" or "GenderFemaleActivated")
			end

			setState4(p2)
		end, { flow, surface, state4, onFieldInteraction })
	end

	local v50 = React.useCallback(function()
		if FFlagAccountUpgradeOAuthTelemetry then
			AccountUpgradeAnalytics.reportCloseButtonClicked(flow, surface)
		end

		setState6(true)
	end, { flow, surface })

	local v51 = React.useCallback(function()
		if FFlagAccountUpgradeOAuthTelemetry then
			AccountUpgradeAnalytics.reportCloseWarningBack(flow, surface)
		end

		setState6(false)
	end, { flow, surface })

	local onSignOut = data.onSignOut
	local v52 = React.useMemo(function()
		if onSignOut == nil then
			return nil
		end

		return function()
			if FFlagAccountUpgradeOAuthTelemetry then
				AccountUpgradeAnalytics.reportCloseWarningClose(flow, surface)
			end

			onSignOut()
		end
	end, { flow, surface, onSignOut })

	if flowSpec.canDismiss then
		if flowSpec.signsOutOnDismiss then
			if data.onSignOut == nil or state7 then
				v50 = nil
			end
		else
			v50 = data.onClose
		end
	else
		v50 = nil
	end

	local v53 = computeIsAccountUpgradeButtonEnabled({
		birthday = state,
		username = value,
		password = value2,
		usernameValid = state2,
		passwordValid = state3,
		email = value3,
		emailValid = v18,
		isSubmitting = state7,
		requiredFields = flowSpec.requiredFields
	})

	local v54 = React.useCallback(function()
		if onFieldInteraction then
			onFieldInteraction(state8 and "PasswordShown" or "PasswordHidden")
		end

		setState8(function(p2): boolean
			return not p2
		end)
	end, { state8, onFieldInteraction })

	local v55 = React.useCallback(function(p2)
		v14.onChanged(p2)
		setState9({})

		if FFlagAccountUpgradeOAuthTelemetry and flow == AccountUpgradeFlow.OAuth then
			AccountUpgradeAnalytics.reportUsernameSuggestionSelected(flow, surface, p2)
		else
			authButtonClick(
				eventStreamConstants.Context.SinglePageSignUpScreen,
				eventStreamConstants.Button.UsernameSuggestion,
				p2
			)
		end
	end, { flow, surface, v14.onChanged })

	local v56 = React.useCallback(function()
		setState10(true)
	end, {})

	local v57 = React.useCallback(function()
		setState10(false)
	end, {})

	local v58 = (state2 ~= inputValidity.Invalid or not (#state9 > 0)) and {} or state9

	local v59 = v6

	if FFlagAccountUpgradeMarketingConsent then
		v59 = useMarketingConsent({
			spec = flowSpec,
			flow = flow,
			surface = surface,
			birthday = state
		})
	end

	local v60 = React.useCallback(function()
		if state7 then
			return
		end

		if not v10 then
			authButtonClick(
				eventStreamConstants.Context.AccountUpgrade,
				eventStreamConstants.Button.Save,
				if FFlagAccountUpgradeOAuthTelemetry then flow else nil,
				nil,
				nil,
				v8
			)
		end

		setState7(true)
		setState11(nil)

		local v61 = {
			username = value,
			password = value2,
			birthday = not state and "" or state:FormatForEndpoint(),
			age = 0,
			email = 0,
			gender = 0
		}
		local v62 = if state then state:GetAgeInYears() else nil
		v61.age = v62
		v61.email = value3
		v61.gender = state4
		local v63

		if submit then
			v63 = Promise.try(function()
				local v64 = submit(v61)

				if Promise.is(v64) then
					return v64
				end

				return Promise.reject({})
			end)
		elseif v23 and v24 then
			v63 = v24():andThen(function(p2)
				if p2 == nil then
					AccountUpgradeAnalytics.reportAgreementIdsMissing(flow, surface)
				end

				return accountUpgradeRequest(v9, {
					upgradeType = flowSpec.upgradeType,
					username = v61.username,
					password = v61.password,
					birthday = v61.birthday,
					email = v61.email,
					gender = v61.gender,
					agreementIds = p2
				})
			end)
		else
			v63 = accountUpgradeRequest(v9, {
				upgradeType = flowSpec.upgradeType,
				username = v61.username,
				password = v61.password,
				birthday = v61.birthday,
				email = v61.email,
				gender = v61.gender
			})
		end

		v63:andThen(function()
			if FFlagAccountUpgradeOAuthTelemetry and not v10 then
				AccountUpgradeAnalytics.reportSucceeded(flow, surface)
			end

			v59.submit()
			local onSignUpComplete = data.onSignUpComplete
			local v65 = if currentUsername ~= nil then value else nil
			local v66 = if currentUsername ~= nil and value ~= currentUsername then value else nil
			onSignUpComplete({ isSuccess = true, username = v65, displayName = v66 })
		end, function(p2)
			local v64

			if submit == nil then
				v64 = { errorCode = getAccountUpgradeErrorCode(p2) }
			else
				v64 = type(p2) ~= "table" and {} or p2
			end

			local errorCode = v64.errorCode
			setState7(false)
			setState11(v64)

			if data.onSignUpFailed then
				data.onSignUpFailed(errorCode)
			end

			if not v10 then
				local accountUpgrade = eventStreamConstants.Context.AccountUpgrade
				local v66 = if errorCode == nil then eventStreamConstants.State.Unknown else tostring(errorCode)
				authClientError(accountUpgrade, v66, nil, v8)

				if FFlagAccountUpgradeOAuthTelemetry and not ref.current then
					ref.current = true
					AccountUpgradeAnalytics.reportFirstFailure(flow, surface, errorCode)
				end
			end
		end)
	end, {
		state,
		currentUsername,
		value3,
		v8,
		flow,
		state4,
		v24,
		state7,
		v59.submit,
		v9,
		value2,
		data.onSignUpComplete,
		data.onSignUpFailed,
		submit,
		v10,
		v23,
		flowSpec,
		surface,
		value
	})

	local v61 = {}
	v61.titleText = v28.titleText
	v61.subtitleText = v28.subtitleText
	v61.birthdayLabel = v28.birthdayLabel
	v61.birthday = state
	v61.birthdayText = v30
	v61.birthdayPlaceholder = v28.birthdayPlaceholder
	v61.usernameTitleTextKey = "Authentication.Login.Label.Username"
	local blockingField = v37.blockingField
	v61.usernameSummaryErrorTextKey = blockingField == nil
		and "Authentication.SignUp.Label.ErrorsWithUsername"
		or assert(v7[blockingField], `Account upgrade field has no blocker error key: {blockingField}`)
	v61.isUsernamePrerequisiteMet = v37.isUnlocked
	v61.fieldStates = v36
	v61.usernameValidatorAdditionalProps = v39
	v61.usernamePlaceholder = v28.usernamePlaceholder
	v61.username = value
	v61.prefilledUsername = ref2.current
	v61.usernameSuggestions = v58

	v61.usernameSuggestionPrompt = `{v28.usernameSuggestionPrompt}:`

	local v62 = if FFlagAccountUpgradeOAuthTelemetry and flow == AccountUpgradeFlow.OAuth then eventStreamConstants.Context.AccountUpgrade else nil
	v61.usernameSuggestionEventContext = v62

	v61.onUsernameSuggestionSelected = v55
	v61.pillClicked = state10
	v61.updatePillClicked = v56
	v61.resetPillClicked = v57
	v61.onUsernameValidated = v41
	v61.passwordTitleTextKey = "CommonUI.Messages.Label.Password"
	local v63

	if v38 then
		local blockingField2 = v38.blockingField
		v63 = blockingField2 == nil and "Authentication.SignUp.Label.ErrorsWithPassword"
			or assert(
				v7[blockingField2],
				`Account upgrade field has no blocker error key: {blockingField2}`
			)
	else
		v63 = "Authentication.SignUp.Label.ErrorsWithPassword"
	end

	v61.passwordSummaryErrorTextKey = v63

	local v64 = if v38 then v38.isUnlocked else false
	v61.isPasswordPrerequisiteMet = v64
	v61.passwordValidatorAdditionalProps = v40
	v61.passwordPlaceholder = v28.passwordPlaceholder
	v61.onPasswordValidated = v42
	v61.hidePassword = state8
	v61.emailLabel = v28.emailLabel
	v61.emailPlaceholder = v28.emailPlaceholder
	v61.email = value3
	v61.emailError = v28.emailError
	v61.genderLabel = v28.genderLabel
	v61.femaleText = v28.femaleText
	v61.maleText = v28.maleText
	v61.gender = state4
	v61.saveText = v28.saveText
	v61.isSaveEnabled = v53
	v61.isSubmitting = state7
	v61.submitError = v28.submitError
	v61.legalText = legalText2 or v28.legalText
	v61.onLegalLinkActivated = v21
	v61.marketingConsentText = v59.text
	v61.isMarketingConsentChecked = v59.isChecked
	v61.isMarketingConsentDisabled = v59.isDisabled
	v61.onMarketingConsentToggled = v59.onToggled
	v61.boldFieldLabels = FFlagEnableDesktopSsoSignupDialog and flowSpec.boldFieldLabels == true
	v61.fitsDialogToContent = FFlagAccountUpgradeOAuthDialogFitsContent and flowSpec.fitsDialogToContent == true
	v61.auditContent = v29
	v61.isBirthdayPickerOpen = state5
	v61.hasBackdrop = data.hasBackdrop
	v61.onClose = v50
	v61.confirmsClose = v50 ~= nil and flowSpec.signsOutOnDismiss
	v61.isCloseConfirmationOpen = state6
	v61.onCloseConfirmationBack = v51
	v61.onSignOut = v52
	v61.onBirthdayActivated = v43
	v61.onBirthdayConfirmed = v46
	v61.onBirthdayPickerClosed = v44
	v61.onBirthdayPickerAllPicked = v45
	v61.onUsernameChanged = v14.onChanged
	v61.onPasswordChanged = v15.onChanged
	v61.onEmailChanged = v16.onChanged
	v61.onGenderChanged = v49 or setState4
	v61.onUsernameFocused = v47
	v61.onPasswordFocused = v48
	v61.onPasswordVisibilityToggle = v54
	v61.onSaveActivated = v60
	return v61
end

return useAccountUpgradeViewModel
