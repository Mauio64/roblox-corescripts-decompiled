local HttpService = game:GetService("HttpService")

local module = require("@luauforge/bundled/gzZ")
require("@luauforge/bundled/gHL")
local module2 = require("@luauforge/bundled/gzW")
require("@luauforge/bundled/gAa")
local module3 = require("@luauforge/bundled/gzX")
local module4 = require("@luauforge/bundled/gDR")

local module5 = require("@luauforge/bundled/gzV")
local module6 = require("@luauforge/bundled/gDP")

local flowReducer = module3.LinkCandidate.FlowReducer
local config = module3.LinkCandidate.Config
local copyKeys = config.copyKeys
local errorMessageKeys = config.errorMessageKeys
local context = module2.EventStreamConstants.Context
local ssoAccountLinkErrorCode = module2.EventStreamConstants.SsoAccountLinkErrorCode
local iconName = module4.Enums.IconName
local resolve = module6.resolve

local v5 = { Passkey = iconName.Key, EmailOtp = iconName.Envelope }

local function findAccount(items, p2)
	for k, item in items do
		if item.userId == p2 then
			return item
		end
	end

	return nil
end

local function accountName(p2, p3)
	if p2 and p2.username then
		return p2.username
	end

	if p2 and p2.displayName then
		return p2.displayName
	end

	if p3 then
		return (tostring(p3))
	end

	return ""
end

local function accountHandle(p2, p3)
	if p2 and p2.username then
		return `@{p2.username}`
	end

	if p2 and p2.username then
		return p2.username
	end

	if p2 and p2.displayName then
		return p2.displayName
	end

	if p3 then
		return (tostring(p3))
	end

	return ""
end

local function errorTextKey(p2)
	if p2 == nil then
		return nil
	elseif p2 == "tooManyAttempts" then
		return errorMessageKeys.tooManyAttempts
	end

	return errorMessageKeys.generic
end

local function useLatest(current)
	local ref = module.useRef(current)
	ref.current = current
	return ref
end

local function useLinkAccountViewModel(current)
	local provider = current.provider
	local v6 = { provider = config.getProvider(provider).displayName }

	local v7, v8 = module.useReducer(flowReducer.reduce, nil, function()
		return flowReducer.createInitialState(provider)
	end)

	local state, setState = module.useState("")
	local state2, setState2 = module.useState(false)
	local state3, setState3 = module.useState(false)
	local ref = module.useRef(v7)
	ref.current = v7
	local ref2 = module.useRef(current)
	ref2.current = current

	local ref3 = module.useRef(true)

	local ref4 = module.useRef(nil)
	local ref5 = module.useRef(nil)

	local ref6 = module.useRef(nil)

	local v9 = module.useCallback(function(p2)
		if ref3.current then
			v8(p2)
		end
	end, {})

	local function deps()
		return ref2.current.dependencies
	end

	local function screenContext()
		return module5.getScreenContext(ref.current.screen.name)
	end

	local function isBusy()
		return ref.current.pending or ref6.current ~= nil
	end

	local function isActive()
		return ref3.current and ref.current.screen.name ~= "exit"
	end

	module.useEffect(function()
		return function()
			ref3.current = false
		end
	end, {})

	module.useEffect(function()
		local dependencies = ref2.current.dependencies

		local function onLoadThrew()
			if ref3.current and ref.current.screen.name ~= "exit" then
				v9({ type = "LOAD_FAILED", expired = false })
			end
		end

		dependencies.getLinkCandidate(ref2.current.linkCandidateTokenId):andThen(function(data)
			if not ref3.current or ref.current.screen.name == "exit" then
				return
			end

			if not data.ok then
				v9({ type = "LOAD_FAILED", expired = data.expired })
				return
			end

			local email = data.email

			dependencies.fetchAccountSummaries(data.userIds):andThen(function(p2)
				if #p2.accounts == 0 then
					v9({ type = "LOAD_FAILED", expired = true })
				else
					v9({ type = "LOADED", accounts = p2.accounts, email = email })
				end
			end):catch(onLoadThrew)
		end):catch(onLoadThrew)
	end, {})

	module.useEffect(function()
		local request = v7.request

		if request == nil then
			return
		end

		local screenContext2 = module5.getScreenContext(ref.current.screen.name)

		local function onOutcome(p2)
			if not ref3.current or ref.current.screen.name == "exit" then
				return
			end

			local analytics = ref2.current.dependencies.analytics

			if p2.kind == "linked" or p2.kind == "created" then
				analytics.confirmSucceeded(p2.kind)
			else
				local failureErrorCode = module5.getFailureErrorCode(p2)

				if failureErrorCode then
					analytics.confirmFailureShown(screenContext2, request.method, failureErrorCode)
				end

				if module5.getUnexpectedOutcomeState(p2) then
					analytics.unexpectedOutcome(screenContext2, p2)
				end
			end

			ref4.current = request.method
			v9({ type = "CONFIRM_RESULT", outcome = p2 })
		end

		local function onRequestFailed()
			onOutcome({ kind = "unknown" })
		end

		local success, result = pcall(ref2.current.dependencies.confirmLinkCandidate, {
			linkCandidateTokenId = ref2.current.linkCandidateTokenId,
			userId = request.userId,
			createNew = request.createNew,
			stepUp = request.stepUp
		})

		if success then
			result:andThen(onOutcome, onRequestFailed)
		else
			onOutcome({ kind = "unknown" })
		end
	end, { v7.request })

	module.useEffect(function()
		local current2 = ref.current
		local screen = current2.screen
		local analytics = ref2.current.dependencies.analytics
		local host = ref2.current.host
		local current3 = ref5.current
		ref5.current = screen.name

		if screen.name == "chooseAccount" then
			if current3 ~= "chooseAccount" then
				analytics.chooseAccountShown(#current2.accounts)
			end
		elseif screen.name == "stepUp" then
			setState("")
			analytics.stepUpShown(screen.allowedTypes)
		elseif screen.name == "emailOtp" then
			if current3 ~= "emailOtp" then
				analytics.emailOtpShown()
			end
		elseif screen.name == "twoStep" then
			local selectedUserId = current2.selectedUserId

			if selectedUserId == nil then
				v9({ type = "TWO_STEP_ABANDONED" })
				return
			end

			analytics.twoStepLifecycle("renderInitiated")

			local v10 = false
			local function settle(p2, p3)
				if v10 or not ref3.current then
					return
				end

				v10 = true
				ref2.current.dependencies.analytics.twoStepLifecycle(p2)
				v9(p3)
			end

			ref2.current.dependencies.renderTwoStepVerification(screen.challengeId, selectedUserId, {
				onVerified = function(p2)
					local v11 = { type = "TWO_STEP_DONE", verificationToken = p2 }

					if not v10 then
						if not ref3.current then
							return
						end

						v10 = true
						ref2.current.dependencies.analytics.twoStepLifecycle("completed")
						v9(v11)
					end
				end,
				onAbandoned = function()
					local v11 = { type = "TWO_STEP_ABANDONED" }

					if not v10 then
						if not ref3.current then
							return
						end

						v10 = true
						ref2.current.dependencies.analytics.twoStepLifecycle("abandoned")
						v9(v11)
					end
				end,
				onInvalidated = function()
					local v11 = { type = "TWO_STEP_ABANDONED" }

					if not v10 then
						if not ref3.current then
							return
						end

						v10 = true
						ref2.current.dependencies.analytics.twoStepLifecycle("invalidated")
						v9(v11)
					end
				end
			})
		elseif screen.name == "done" then
			local v10 = { ticket = screen.ticket }

			if screen.result == "linked" then
				host.completeLinked(v10)
			else
				host.completeCreated(v10)
			end
		elseif screen.name == "exit" then
			host.leave(screen.reason)
		end

		return nil
	end, { v7.screen })

	module.useEffect(function()
		if v7.leaveWarningOpen then
			ref2.current.dependencies.analytics.leaveWarningShown(screenContext())
		end
	end, { v7.leaveWarningOpen })

	local v10 = module.useCallback(function()
		v9({ type = "CLOSE_REQUESTED" })
	end, {})

	local v11 = module.useCallback(function()
		local current2 = ref.current
		local name = current2.screen.name

		if
			name == "done"
			or name == "exit"
			or name == "twoStep"
			or not ref2.current.dependencies.isPageFocused()
		then
			return
		end

		local analytics = ref2.current.dependencies.analytics

		if current2.leaveWarningOpen then
			analytics.systemBackPressed(context.SsoAccountLinkCloseWarning)
			v9({ type = "LEAVE_CANCELLED" })
		else
			analytics.systemBackPressed(screenContext())
			v10()
		end
	end, {})

	module.useEffect(function()
		local v12 = ref2.current.dependencies.subscribeToSystemBack(v11)
		return function()
			v12()
		end
	end, {})

	local v12 = module.useCallback(function()
		ref2.current.dependencies.analytics.closeClicked(screenContext())
		v10()
	end, {})

	local v13 = module.useCallback(function()
		if ref.current.pending or ref6.current ~= nil then
			return
		end

		ref2.current.dependencies.analytics.backClicked(screenContext())
		v9({ type = "BACK" })
	end, {})

	local function sendRequestEvent(p2)
		setState2(false)
		v9(p2)
	end

	local screen = v7.screen
	local pending = v7.pending
	local method = if v7.request then v7.request.method else nil
	local err = if not state2 then v7.error else nil
	local format = current.dependencies.format
	local accounts = v7.accounts
	local selectedUserId = v7.selectedUserId
	local v14 = nil

	for k, account in accounts do
		if account.userId == selectedUserId then
			v14 = account
			break
		end
	end

	local v16

	if screen.name == "chooseAccount" then
		local v17 = #v7.accounts > 1
		local v18 = {}

		for k, account in v7.accounts do
			local v19 = {
				userId = account.userId,
				primaryText = 0,
				secondaryText = 0,
				isSelected = 0
			}
			local userId = account.userId
			local v20

			if account and account.username then
				v20 = account.username
			elseif account and account.displayName then
				v20 = account.displayName
			else
				v20 = not userId and "" or tostring(userId)
			end

			v19.primaryText = v20

			v19.secondaryText = v7.email or account.email
			v19.isSelected = account.userId == v7.selectedUserId
			table.insert(v18, v19)
		end

		local v19

		if err ~= nil then
			if err == "tooManyAttempts" then
				v19 = errorMessageKeys.tooManyAttempts
			else
				v19 = errorMessageKeys.generic
			end
		end

		v16 = {
			title = resolve(format, copyKeys.linkTitle),
			body = 0,
			accounts = 0,
			isMultiple = 0,
			continueText = 0,
			createText = 0,
			isContinueDisabled = 0,
			isContinueLoading = 0,
			isCreateLoading = 0,
			errorText = 0,
			onSelect = 0,
			onContinue = 0,
			onCreateNew = 0
		}

		local v21 = if v17 then copyKeys.linkMultipleAccountsBody else copyKeys.linkSingleAccountBody
		v16.body = resolve(format, v21, v6)

		v16.accounts = v18
		v16.isMultiple = v17
		v16.continueText = resolve(format, copyKeys.continueWithProvider, v6)
		v16.createText = resolve(format, copyKeys.createNewAccount)
		v16.isContinueDisabled = v7.selectedUserId == nil
		v16.isContinueLoading = pending and method == "select"
		v16.isCreateLoading = pending and method == "createAccount"
		local v22 = if v19 then resolve(format, v19) else nil
		v16.errorText = v22
		function v16.onSelect(p2)
			if not v17 or pending then
				return
			end

			ref2.current.dependencies.analytics.accountSelected(p2)
			setState2(true)
			v9({ type = "SELECT", userId = p2 })
		end
		function v16.onContinue()
			local selectedUserId2 = ref.current.selectedUserId

			if selectedUserId2 == nil or ref.current.pending then
				return
			end

			ref2.current.dependencies.analytics.continueClicked(selectedUserId2)
			setState2(false)
			v9({ type = "CONTINUE" })
		end
		function v16.onCreateNew()
			if ref.current.pending then
				return
			end

			ref2.current.dependencies.analytics.createAccountClicked()
			setState2(false)
			v9({ type = "CREATE_NEW" })
		end
	end

	local v17

	if screen.name == "stepUp" then
		local stepUpOptions = config.getStepUpOptions(screen.allowedTypes)
		local v18 = table.find(screen.allowedTypes, "Password") ~= nil
		local selectedUserId2 = v7.selectedUserId
		local v20

		if v14 and v14.username then
			v20 = `@{v14.username}`
		elseif v14 and v14.username then
			v20 = v14.username
		elseif v14 and v14.displayName then
			v20 = v14.displayName
		else
			v20 = not selectedUserId2 and "" or tostring(selectedUserId2)
		end

		local formatted = `<b>{v20}</b>`

		local v21 = err == "invalidCredentials" and ref4.current == "password"

		local function onPasskey()
			if ref.current.pending or ref6.current ~= nil then
				return
			end

			local screen2 = ref.current.screen
			ref6.current = screen2
			ref2.current.dependencies.analytics.passkeyClicked()
			setState3(true)

			local function reportFailure()
				ref2.current.dependencies.analytics.confirmFailureShown(
					context.SsoAccountLinkStepUp,
					"passkey",
					ssoAccountLinkErrorCode.PasskeyFailed
				)
				ref4.current = "passkey"
				setState2(false)
				v9({ type = "PASSKEY_FAILED", cancelled = false })
			end

			local function settlePrompt(): boolean
				if not ref3.current then
					return false
				end

				ref6.current = nil
				setState3(false)
				return ref.current.screen == screen2
			end

			local function onPromptFailed()
				local v22

				if ref3.current then
					ref6.current = nil
					setState3(false)
					v22 = ref.current.screen == screen2
				else
					v22 = false
				end

				if v22 then
					ref2.current.dependencies.analytics.confirmFailureShown(
						context.SsoAccountLinkStepUp,
						"passkey",
						ssoAccountLinkErrorCode.PasskeyFailed
					)
					ref4.current = "passkey"
					setState2(false)
					v9({ type = "PASSKEY_FAILED", cancelled = false })
				end
			end

			local success, result = pcall(ref2.current.dependencies.getPasskeyAssertion)

			if success then
				result:andThen(function(data)
					local v22

					if ref3.current then
						ref6.current = nil
						setState3(false)
						v22 = ref.current.screen == screen2
					else
						v22 = false
					end

					if not v22 then
						return
					end

					if data.status == "asserted" then
						local v23 = {
							type = "PASSKEY_ASSERTED",
							sessionToken = data.sessionId,
							credential = HttpService:JSONEncode(data.credential)
						}
						setState2(false)
						v9(v23)
					else
						if data.status == "credentialError" and data.cancelled then
							v9({ type = "PASSKEY_FAILED", cancelled = true })
							return
						end

						ref2.current.dependencies.analytics.confirmFailureShown(
							context.SsoAccountLinkStepUp,
							"passkey",
							ssoAccountLinkErrorCode.PasskeyFailed
						)
						ref4.current = "passkey"
						setState2(false)
						v9({ type = "PASSKEY_FAILED", cancelled = false })
					end
				end, onPromptFailed)
				return
			end

			local v22

			if ref3.current then
				ref6.current = nil
				setState3(false)
				v22 = ref.current.screen == screen2
			else
				v22 = false
			end

			if v22 then
				ref2.current.dependencies.analytics.confirmFailureShown(
					context.SsoAccountLinkStepUp,
					"passkey",
					ssoAccountLinkErrorCode.PasskeyFailed
				)
				ref4.current = "passkey"
				setState2(false)
				v9({ type = "PASSKEY_FAILED", cancelled = false })
			end
		end

		local function onEmailCode()
			if ref.current.pending or ref6.current ~= nil then
				return
			end

			ref2.current.dependencies.analytics.emailCodeClicked()
			setState2(false)
			v9({ type = "REQUEST_EMAIL_CODE" })
		end

		local v22 = {}

		for k, stepUpOption in stepUpOptions do
			if stepUpOption.type == "Passkey" then
				table.insert(v22, {
					type = "Passkey",
					text = resolve(format, stepUpOption.labelKey),
					icon = v5.Passkey,
					isLoading = state3 or pending and method == "passkey",
					onActivated = onPasskey
				})
			elseif stepUpOption.type == "EmailOtp" then
				table.insert(v22, {
					type = "EmailOtp",
					text = resolve(format, stepUpOption.labelKey),
					icon = v5.EmailOtp,
					isLoading = pending and method == "emailOtp",
					onActivated = onEmailCode
				})
			end
		end

		local v23 = if not (v18 or not (#v22 > 0)) then table.remove(v22, 1) else nil
		local v24

		if not (v21 or err == nil) then
			if err == "tooManyAttempts" then
				v24 = errorMessageKeys.tooManyAttempts
			else
				v24 = errorMessageKeys.generic
			end
		end

		v17 = {
			title = resolve(format, copyKeys.continueWithProvider, v6),
			body = 0,
			password = 0,
			primaryOption = 0,
			otherOptions = 0,
			orText = 0,
			errorText = 0,
			analyticsContext = 0,
			analyticsOrigin = 0
		}

		local v26 = if v18 then copyKeys.stepUpEnterPassword else copyKeys.stepUpChooseMethod
		v17.body = resolve(format, v26, { username = formatted })
		local v27

		if v18 then
			v27 = {
				value = state,
				errorKey = 0,
				forgotPasswordKey = 0,
				onChanged = 0,
				onSubmit = 0,
				onForgotPasswordActivated = 0,
				openAccountRecovery = 0,
				openWebView = 0
			}

			local v28 = if v21 then errorMessageKeys.invalidPassword else nil
			v27.errorKey = v28
			v27.forgotPasswordKey = copyKeys.forgotPassword
			function v27.onChanged(p2)
				setState(p2)
				setState2(true)
			end
			function v27.onSubmit(p2)
				local v29 = p2 or state

				if v29 == "" or ref.current.pending or ref6.current ~= nil then
					return
				end

				ref2.current.dependencies.analytics.passwordSubmitClicked()
				setState2(false)
				v9({ type = "SUBMIT_PASSWORD", password = v29 })
			end
			function v27.onForgotPasswordActivated()
				ref2.current.dependencies.analytics.forgotPasswordClicked()
			end
			function v27.openAccountRecovery(p2)
				ref2.current.dependencies.openAccountRecovery(p2)
			end
			function v27.openWebView(p2)
				ref2.current.dependencies.openWebView(p2)
			end
		end

		v17.password = v27

		v17.primaryOption = v23
		v17.otherOptions = v22
		v17.orText = resolve(format, copyKeys.orDivider)
		local v28 = if v24 then resolve(format, v24) else nil
		v17.errorText = v28
		v17.analyticsContext = context.SsoAccountLinkStepUp
		v17.analyticsOrigin = provider
	end

	local v18

	if screen.name == "emailOtp" then
		local v19

		if err == "invalidCredentials" then
			v19 = errorMessageKeys.invalidCode
		elseif err ~= nil then
			if err == "tooManyAttempts" then
				v19 = errorMessageKeys.tooManyAttempts
			else
				v19 = errorMessageKeys.generic
			end
		end

		local email = v7.email or v14 and v14.email or ""
		v18 = {
			title = resolve(format, copyKeys.emailCodeTitle),
			description = resolve(format, copyKeys.emailCodeBody, { email = email }),
			email = email,
			errorText = not v19 and "" or resolve(format, v19),
			analyticsOrigin = context.SsoAccountLinkEmailOtp,
			onSubmitCode = function(p2)
				if ref.current.pending then
					return
				end

				ref2.current.dependencies.analytics.otpSubmitClicked()
				setState2(false)
				v9({ type = "SUBMIT_EMAIL_CODE", code = p2 })
			end,
			onResendCode = function()
				if ref.current.pending then
					return
				end

				ref2.current.dependencies.analytics.resendCodeClicked()
				setState2(false)
				v9({ type = "REQUEST_EMAIL_CODE" })
			end,
			onChangeEmail = v13,
			onHelp = function()
				ref2.current.dependencies.openEmailCodeHelp()
			end,
			onClearError = function()
				setState2(true)
			end
		}
	end

	local v19 = v7.leaveWarningOpen and {
		title = resolve(format, copyKeys.leaveTitle),
		body = resolve(format, copyKeys.leaveBody),
		continueSetupText = resolve(format, copyKeys.leaveContinueSetup),
		leaveText = resolve(format, copyKeys.leaveConfirm),
		onContinueSetup = function()
			ref2.current.dependencies.analytics.leaveWarningContinueSetupClicked()
			v9({ type = "LEAVE_CANCELLED" })
		end,
		onLeave = function()
			ref2.current.dependencies.analytics.leaveWarningLeaveClicked()
			v9({ type = "LEAVE_CONFIRMED" })
		end
	} or nil

	return {
		screen = screen.name,
		isPending = pending,
		onClose = v12,
		onBack = v13,
		onSystemBack = v11,
		chooseAccount = v16,
		stepUp = v17,
		emailOtp = v18,
		leaveWarning = v19
	}
end

return useLinkAccountViewModel
