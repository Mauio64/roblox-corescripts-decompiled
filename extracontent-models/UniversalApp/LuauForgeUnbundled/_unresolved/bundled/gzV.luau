local module = require("@luauforge/bundled/gzW")
local module2 = require("@luauforge/bundled/gzX")

local events = module.Events
local eventStreamConstants = module.EventStreamConstants
local context = eventStreamConstants.Context
local button = eventStreamConstants.Button
local field = eventStreamConstants.Field
local state = eventStreamConstants.State
local actionType = eventStreamConstants.ActionType
local ssoAccountLinkErrorCode = eventStreamConstants.SsoAccountLinkErrorCode
local errorCodes = module2.LinkCandidate.ErrorCodes

local v5 = { google = button.GoogleSso, apple = button.AppleSso }

local v6 = { Password = "password", Passkey = "passkey", EmailOtp = "emailOtp" }

local v7 = {
	select = field.Select,
	password = field.Password,
	passkey = field.Passkey,
	emailOtp = field.EmailOtp,
	twoStep = field.TwoStep,
	createAccount = field.CreateAccount
}

local v8 = {
	renderInitiated = state.SsoLinkTwoStepRenderInitiated,
	completed = state.SsoLinkTwoStepCompleted,
	abandoned = state.SsoLinkTwoStepAbandoned,
	invalidated = state.SsoLinkTwoStepInvalidated
}

local v9 = {
	stepUp = context.SsoAccountLinkStepUp,
	emailOtp = context.SsoAccountLinkEmailOtp,
	twoStep = context.SsoAccountLinkTwoStep
}

local function send(callback, ...)
	pcall(callback, ...)
end

return {
	new = function(p2)
		local provider = p2.provider
		local entryContext = p2.entryContext

		local function pageload(p3, p4)
			send(events.authPageload, p3, p4, nil, provider)
		end

		local function buttonClick(p3, p4, p5)
			send(events.authButtonClick, p3, p4, p5, nil, nil, provider)
		end

		return {
			chooseAccountShown = function(p3)
				local ssoAccountLink = context.SsoAccountLink
				local v10 = tostring(p3)
				send(events.authPageload, ssoAccountLink, v10, nil, provider)
			end,
			accountSelected = function(p3)
				local ssoAccountLink = context.SsoAccountLink
				local selection = button.Select
				local v10 = string.format("%d", p3)
				send(events.authButtonClick, ssoAccountLink, selection, v10, nil, nil, provider)
			end,
			continueClicked = function(p3)
				local ssoAccountLink = context.SsoAccountLink
				local v10 = v5[p2.provider]
				local v11 = string.format("%d", p3)
				send(events.authButtonClick, ssoAccountLink, v10, v11, nil, nil, provider)
			end,
			createAccountClicked = function()
				local ssoAccountLink = context.SsoAccountLink
				local createAccount = button.CreateAccount
				send(events.authButtonClick, ssoAccountLink, createAccount, nil, nil, nil, provider)
			end,
			closeClicked = function(p3)
				local dismissCornerX = button.DismissCornerX
				send(events.authButtonClick, p3, dismissCornerX, nil, nil, nil, provider)
			end,
			leaveWarningShown = function(p3)
				send(
					events.authModalShown,
					context.SsoAccountLinkCloseWarning,
					actionType.Shown,
					p3,
					provider
				)
			end,
			leaveWarningContinueSetupClicked = function()
				local ssoAccountLinkCloseWarning = context.SsoAccountLinkCloseWarning
				local back = button.Back
				send(events.authButtonClick, ssoAccountLinkCloseWarning, back, nil, nil, nil, provider)
			end,
			leaveWarningLeaveClicked = function()
				local ssoAccountLinkCloseWarning = context.SsoAccountLinkCloseWarning
				local close = button.Close
				send(events.authButtonClick, ssoAccountLinkCloseWarning, close, nil, nil, nil, provider)
			end,
			stepUpShown = function(items)
				local v10 = {}

				for k, item in items do
					local v11 = v6[item]

					if v11 then
						table.insert(v10, v11)
					end
				end

				local ssoAccountLinkStepUp = context.SsoAccountLinkStepUp
				local joined = table.concat(v10, ",")
				send(events.authPageload, ssoAccountLinkStepUp, joined, nil, provider)
			end,
			passwordSubmitClicked = function()
				local ssoAccountLinkStepUp = context.SsoAccountLinkStepUp
				local password = button.Password
				send(events.authButtonClick, ssoAccountLinkStepUp, password, nil, nil, nil, provider)
			end,
			passkeyClicked = function()
				local ssoAccountLinkStepUp = context.SsoAccountLinkStepUp
				local passkey = button.Passkey
				send(events.authButtonClick, ssoAccountLinkStepUp, passkey, nil, nil, nil, provider)
			end,
			emailCodeClicked = function()
				local ssoAccountLinkStepUp = context.SsoAccountLinkStepUp
				local emailOtp = button.EmailOtp
				send(events.authButtonClick, ssoAccountLinkStepUp, emailOtp, nil, nil, nil, provider)
			end,
			quickLoginClicked = function()
				local ssoAccountLinkStepUp = context.SsoAccountLinkStepUp
				local quickLogin = button.QuickLogin
				send(events.authButtonClick, ssoAccountLinkStepUp, quickLogin, nil, nil, nil, provider)
			end,
			forgotPasswordClicked = function()
				local ssoAccountLinkStepUp = context.SsoAccountLinkStepUp
				local forgotPassword = button.ForgotPassword
				send(events.authButtonClick, ssoAccountLinkStepUp, forgotPassword, nil, nil, nil, provider)
			end,
			backClicked = function(p3)
				local back = button.Back
				send(events.authButtonClick, p3, back, nil, nil, nil, provider)
			end,
			emailOtpShown = function()
				local ssoAccountLinkEmailOtp = context.SsoAccountLinkEmailOtp
				local ssoLinkEmailCodeSent = state.SsoLinkEmailCodeSent
				send(events.authPageload, ssoAccountLinkEmailOtp, ssoLinkEmailCodeSent, nil, provider)
			end,
			resendCodeClicked = function()
				local ssoAccountLinkEmailOtp = context.SsoAccountLinkEmailOtp
				local resendCode = button.ResendCode
				send(events.authButtonClick, ssoAccountLinkEmailOtp, resendCode, nil, nil, nil, provider)
			end,
			otpSubmitClicked = function()
				local ssoAccountLinkEmailOtp = context.SsoAccountLinkEmailOtp
				local otpSubmit = button.OtpSubmit
				send(events.authButtonClick, ssoAccountLinkEmailOtp, otpSubmit, nil, nil, nil, provider)
			end,
			twoStepLifecycle = function(p3)
				local ssoAccountLinkTwoStep = context.SsoAccountLinkTwoStep
				local v10 = v8[p3]
				send(events.authPageload, ssoAccountLinkTwoStep, v10, nil, provider)
			end,
			confirmSucceeded = function(p3)
				local ssoAccountLink = context.SsoAccountLink
				local v10 = if p3 == "linked" then state.SsoLinkSuccess else state.SsoCreateSuccess
				send(events.authPageload, ssoAccountLink, v10, nil, provider)
			end,
			confirmFailureShown = function(p3, p4, p5)
				send(events.authMsgShown, p3, state.SsoLinkFailure, v7[p4], p5, nil, provider)
			end,
			unexpectedOutcome = function(p3, p4)
				local v10

				if p4.kind == "conflict" then
					v10 = `{p4.kind}.{p4.code}`
				elseif p4.kind == "unknown" then
					v10 = if p4.code == nil then p4.kind else `{p4.kind}.{p4.code}`
				elseif p4.kind == "notAvailable" then
					v10 = p4.kind
				end

				local v11 = v10 or p4.kind
				send(events.authClientError, p3, v11, nil, provider)
			end,
			linkedToastShown = function()
				send(
					events.authMsgShown,
					context.SsoAccountLink,
					state.SsoLinkSuccess,
					field.Toast,
					"",
					nil,
					provider
				)
			end,
			ssoAttemptEndedInLinkCandidate = function(p3)
				send(
					events.authOperationTiming,
					entryContext,
					p3,
					`externalIdentity.{p2.provider}.linkCandidate`
				)
			end,
			systemBackPressed = function(p3)
				local systemBack = button.SystemBack
				send(events.authButtonClick, p3, systemBack, nil, nil, nil, provider)
			end
		}
	end,
	getScreenContext = function(p2)
		return v9[p2] or context.SsoAccountLink
	end,
	getFailureErrorCode = function(data)
		if data.kind == "stepUpFailed" then
			return (tostring(errorCodes.StepUpFailed))
		end

		if data.kind == "tooManyAttempts" then
			return (tostring(data.code or data.status or errorCodes.TooManyAttempts))
		end

		if data.kind == "stepUpUnavailable" then
			return (tostring(data.code or errorCodes.StepUpUnavailable))
		end

		if data.kind == "expired" then
			return (tostring(errorCodes.InvalidOrExpiredLinkCandidate))
		end

		if data.kind == "conflict" then
			return (tostring(data.code))
		end

		if data.kind == "notAvailable" then
			return "501"
		end

		if data.kind ~= "unknown" then
			return nil
		end

		if data.code ~= nil then
			return (tostring(data.code))
		end

		if data.status == nil then
			return ssoAccountLinkErrorCode.Network
		end

		return (tostring(data.status))
	end,
	getUnexpectedOutcomeState = function(p2)
		if p2.kind == "conflict" then
			return `{p2.kind}.{p2.code}`
		end

		if p2.kind == "unknown" then
			if p2.code == nil then
				return p2.kind
			end

			return `{p2.kind}.{p2.code}`
		elseif p2.kind == "notAvailable" then
			return p2.kind
		else
			return nil
		end
	end
}
