local module = require("@luauforge/bundled/gwp")
local module2 = require("@luauforge/bundled/gAm")
local module3 = require("@luauforge/bundled/gBV")
local eventStreamConstants = require("@luauforge/bundled/gAj").EventStreamConstants
local useLocalization = require("@luauforge/bundled/gAk").Hooks.useLocalization

require("@luauforge/bundled/gOP")
local module4 = require("@luauforge/bundled/gAn")
local module5 = require("@luauforge/bundled/gwh")
local module6 = require("@luauforge/bundled/gOW")
require("@luauforge/bundled/gOV")

local iconName = module2.Enums.IconName

local function keepLanding() end

local function useCrossDeviceMagicSignInViewModel(data, callback)
	local v5 = module.useContext(module4)
	local state, setState = module.useState("")
	local state2, setState2 = module.useState("")
	local v6 = useLocalization({
		getStarted = "Authentication.Login.Heading.GetStarted",
		chooseHowToPlay = "Authentication.Login.Description.ChooseHowToPlay",
		usernameAndPassword = "Authentication.Login.Action.UsernameAndPassword",
		getCodeByEmail = "Authentication.Login.Action.GetCodeByEmail",
		createAccount = "Authentication.SignUp.Action.CreateAccountSentenceCase"
	})

	local v7 = useLocalization({ text = data.quickSignInErrorKey })

	local v8 = module.useMemo(function()
		return {
			setInProgress = function(p2)
				if not p2 then
					module3.setDisabled(false)
				end

				callback({ type = "SetInProgress", inProgress = p2 })
			end,
			setErrorKey = function(p2)
				callback({ type = "Failed", errorKey = p2 })
			end,
			navigation = {
				navigate = function(p2)
					if p2 == module5.LoginScreenV2 then
						callback({
							type = "Failed",
							errorKey = "Authentication.Login.Response.MoreThanOneUsername"
						})
						module3.setDisabled(false)

						callback({ type = "SetInProgress", inProgress = false })
					end
				end
			},
			isLoginByOtp = false,
			eventContext = eventStreamConstants.Context.LoginFormV2Auth,
			eventOrigin = v5.eventOrigin,
			onCaptchaRequired = function()
				callback({ type = "CaptchaRequired" })
			end,
			onCaptchaClosed = function(p2)
				callback({ type = "CaptchaClosed", success = p2 })
			end,
			onAccountSelectionRequired = function(p2)
				module3.setDisabled(false)
				callback({ type = "AccountSelectionRequired", accounts = p2 })
			end,
			forceLoginByUsername = nil,
			keepMultipleAccounts = true
		}
	end, { callback, v5.eventOrigin })

	local v9 = module.useMemo(function()
		return {
			setInProgress = v8.setInProgress,
			setErrorKey = function(p2)
				callback({ type = "QuickSignInFailed", errorKey = p2 })
			end,
			navigation = {},
			treatsCredentialsCollisionAsError = true,
			isLoginByOtp = v8.isLoginByOtp,
			eventContext = v8.eventContext,
			eventOrigin = v8.eventOrigin,
			onAccountSelectionRequired = v8.onAccountSelectionRequired,
			onCaptchaRequired = function()
				callback({ type = "CaptchaRequired" })
			end,
			onCaptchaClosed = function(p2)
				callback({ type = "CaptchaClosed", success = p2 })
			end
		}
	end, { v8, callback })

	local v10 = module.useMemo(function()
		local clone = table.clone(v8)
		clone.forceLoginByUsername = true
		return clone
	end, { v8 })

	local v11 = data.attempt == "idle"

	local function onQuickSignInApproved(p2, p3)
		if not v11 then
			return
		end

		callback({ type = "QuickSignInApproved" })
		v5.utils.handleLoginWithCode(p2, p3, nil, nil, v9)
	end

	local function clearError()
		callback({ type = "ClearError" })
	end

	local function onIdentifierChanged(p2)
		setState(p2)
		callback({ type = "ClearError" })
	end

	local function onPasswordChanged(p2)
		setState2(p2)
		callback({ type = "ClearError" })
	end

	local function onSubmit()
		if not v11 or state == "" or state2 == "" then
			return
		end

		callback({ type = "Submit" })
		v5.utils.handleLoginWithFormData(state, state2, nil, nil, nil, false, v8)
	end

	local function onSelect(p2)
		local v12 = nil

		for k, account in data.accounts do
			if account.id == p2 then
				v12 = account
				break
			end
		end

		if not v11 or v12 == nil then
			return
		end

		callback({ type = "Submit" })
		v5.utils.handleLoginWithFormData(v12.name, state2, nil, nil, v12.id, false, v10)
	end

	local v12

	if data.page == "credential" then
		v12 = {
			page = "credential",
			form = {
				identifier = state,
				password = state2,
				errorKey = data.errorKey,
				isSubmitting = not v11,
				onIdentifierChanged = onIdentifierChanged,
				onPasswordChanged = onPasswordChanged,
				onFieldFocused = clearError,
				onSubmit = onSubmit,
				onForgotCredentials = function()
					v5.utils.openAccountRecovery(state)
				end
			}
		}
	elseif data.page == "pick-account" then
		v12 = {
			page = "pick-account",
			accountList = { accounts = data.accounts, onSelect = onSelect }
		}
	else
		local v13 = {
			{
				key = "UsernameAndPassword",
				kind = "action",
				icon = iconName.LockClosed,
				text = v6.usernameAndPassword,
				isDisabled = not v11,
				onActivated = function()
					callback({ type = "Open", page = "credential" })
				end
			},
			{
				key = "GetCodeByEmail",
				kind = "action",
				icon = iconName.Envelope,
				text = v6.getCodeByEmail,
				isDisabled = not v11,
				onActivated = keepLanding
			},
			{ key = "CreateAccountDivider", kind = "divider" },
			{
				key = "CreateAccount",
				kind = "action",
				icon = iconName.CirclePerson,
				text = v6.createAccount,
				isDisabled = not v11,
				onActivated = keepLanding
			}
		}

		v12 = {
			page = "landing",
			title = v6.getStarted,
			body = v6.chooseHowToPlay,
			rows = v13
		}
	end

	return {
		card = v12,
		showsQr = module6.showsQr(data.page),
		onBack = data.page ~= "landing" and function()
			if v11 and data.page == "credential" then
				setState("")
				setState2("")
			end

			callback({ type = "Back" })
		end or nil,
		onQuickSignInApproved = onQuickSignInApproved,
		quickSignInErrorText = v7.text
	}
end

return useCrossDeviceMagicSignInViewModel
