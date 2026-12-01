local module = require("@luauforge/bundled/gpo")
local module2 = require("@luauforge/bundled/gsK")
local module3 = require("@luauforge/bundled/gus")
local eventStreamConstants = require("@luauforge/bundled/gsH").EventStreamConstants
local useLocalization = require("@luauforge/bundled/gsI").Hooks.useLocalization

require("@luauforge/bundled/gGI")
local module4 = require("@luauforge/bundled/gsL")
local module5 = require("@luauforge/bundled/gph")
local module6 = require("@luauforge/bundled/gGP")
require("@luauforge/bundled/gGO")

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

	local v7 = module.useMemo(function()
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
			eventOrigin = v5.eventOrigin
		}
	end, { callback, v5.eventOrigin })

	local v8 = module.useMemo(function()
		return {
			setInProgress = v7.setInProgress,
			setErrorKey = function(p2) end,
			navigation = {
				navigate = function(p2)
					if p2 == module5.LoginScreenV2 then
						v7.setInProgress(false)
					end
				end
			},
			isLoginByOtp = v7.isLoginByOtp,
			eventContext = v7.eventContext,
			eventOrigin = v7.eventOrigin,
			onCaptchaRequired = function()
				callback({ type = "CaptchaRequired" })
			end,
			onCaptchaClosed = function(p2)
				callback({ type = "CaptchaClosed", success = p2 })
			end
		}
	end, { v7, callback })

	local v9 = data.attempt == "idle"

	local function onQuickSignInApproved(p2, p3)
		if not v9 then
			return
		end

		callback({ type = "QuickSignInApproved" })
		v5.utils.handleLoginWithCode(p2, p3, nil, nil, v8)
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
		if not v9 or state == "" or state2 == "" then
			return
		end

		callback({ type = "Submit" })
		v5.utils.handleLoginWithFormData(state, state2, nil, nil, nil, false, v7)
	end

	local v10

	if data.page == "credential" then
		v10 = {
			page = "credential",
			form = {
				identifier = state,
				password = state2,
				errorKey = data.errorKey,
				isSubmitting = not v9,
				onIdentifierChanged = onIdentifierChanged,
				onPasswordChanged = onPasswordChanged,
				onFieldFocused = clearError,
				onSubmit = onSubmit,
				onForgotCredentials = function()
					v5.utils.openAccountRecovery(state)
				end
			}
		}
	else
		local v11 = {
			{
				key = "UsernameAndPassword",
				kind = "action",
				icon = iconName.LockClosed,
				text = v6.usernameAndPassword,
				isDisabled = not v9,
				onActivated = function()
					callback({ type = "Open", page = "credential" })
				end
			},
			{
				key = "GetCodeByEmail",
				kind = "action",
				icon = iconName.Envelope,
				text = v6.getCodeByEmail,
				isDisabled = not v9,
				onActivated = keepLanding
			},
			{ key = "CreateAccountDivider", kind = "divider" },
			{
				key = "CreateAccount",
				kind = "action",
				icon = iconName.CirclePerson,
				text = v6.createAccount,
				isDisabled = not v9,
				onActivated = keepLanding
			}
		}

		v10 = {
			page = "landing",
			title = v6.getStarted,
			body = v6.chooseHowToPlay,
			rows = v11
		}
	end

	return {
		card = v10,
		showsQr = module6.showsQr(data.page),
		onQuickSignInApproved = onQuickSignInApproved
	}
end

return useCrossDeviceMagicSignInViewModel
