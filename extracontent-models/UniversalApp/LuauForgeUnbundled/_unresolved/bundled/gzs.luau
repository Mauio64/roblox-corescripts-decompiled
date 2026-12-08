require("@luauforge/bundled/gzk")

local v5 = {
	google = {
		displayName = "Google",
		texture = "rbxasset://textures/ui/ExternalIdentity/google.png"
	},
	apple = { displayName = "Apple" }
}

local v6 = {
	{
		type = "Password",
		labelKey = "Authentication.Login.Action.SignInSentenceCase",
		enabled = true
	},
	{
		type = "Passkey",
		labelKey = "Authentication.Login.Action.UsePasskey",
		enabled = true
	},
	{
		type = "EmailOtp",
		labelKey = "Authentication.Login.Action.EmailACode",
		enabled = true
	},
	{
		type = "QuickLogin",
		labelKey = "Authentication.Login.Action.QrCode",
		enabled = false
	}
}

return {
	copyKeys = table.freeze({
		linkTitle = "Authentication.Login.Header.YouAlreadyHaveAnAccount",
		linkSingleAccountBody = "Authentication.Login.Description.SsoLinkSingle",
		linkMultipleAccountsBody = "Authentication.Login.Description.SsoLinkMultiple",
		continueWithProvider = "Authentication.Login.Action.ContinueWithProvider",
		createNewAccount = "Authentication.Login.Action.CreateANewAccount",
		stepUpEnterPassword = "Authentication.Login.Description.EnterPassword",
		stepUpChooseMethod = "Authentication.Login.Description.ChooseSignInMethod",
		passwordLabel = "Authentication.Login.Label.Password",
		forgotPassword = "Authentication.Login.Label.ForgotPassword",
		leaveTitle = "Authentication.Login.Header.LeaveAccountSetup",
		leaveBody = "Authentication.Login.Description.LeaveAccountSetup",
		leaveContinueSetup = "Authentication.Login.Action.ContinueSetup",
		leaveConfirm = "Authentication.Login.Action.Leave",
		linkedToast = "Authentication.Login.Message.SsoProviderLinked",
		orDivider = "Authentication.SignUp.Description.Or",
		emailCodeTitle = "Authentication.Login.Label.EnterOneTimeCode",
		emailCodeBody = "Authentication.Login.Description.EnterOneTimeCodeHelpV2"
	}),
	errorMessageKeys = table.freeze({
		tooManyAttempts = "Authentication.Login.Response.TooManyAttemptsPleaseWait",
		generic = "Authentication.Login.Response.SomethingWentWrong",
		invalidPassword = "Authentication.Login.Response.IncorrectUsernamePassword",
		invalidCode = "Authentication.Login.Response.IncorrectOtpCode"
	}),
	getProvider = function(p2)
		return v5[p2]
	end,
	getStepUpOptions = function(items)
		local v7 = {}

		for k, v8 in v6 do
			v7[v8.type] = v8
		end

		local set = {}
		local stepUpOptions = {}

		for k, item in items do
			local v8 = v7[item]

			if not v8 or not v8.enabled or set[item] then
				continue
			end

			set[item] = true
			table.insert(stepUpOptions, v8)
		end

		return stepUpOptions
	end
}
