local config = require("@luauforge/bundled/gzX").LinkCandidate.Config
local copyKeys = config.copyKeys
local errorMessageKeys = config.errorMessageKeys

local v5 = {
	[copyKeys.linkTitle] = "You already have an account",
	[copyKeys.linkSingleAccountBody] = "We found a Roblox account that uses this email. Link it to {provider} to sign in faster, or create a new account.",
	[copyKeys.linkMultipleAccountsBody] = "We found multiple Roblox accounts that use this email. Choose one to link with {provider} so you can sign in faster, or create a new account.",
	[copyKeys.continueWithProvider] = "Continue with {provider}",
	[copyKeys.createNewAccount] = "Create new account",
	[copyKeys.stepUpEnterPassword] = "Enter the password for {username}.",
	[copyKeys.stepUpChooseMethod] = "Choose a way to sign in to {username}.",
	[copyKeys.leaveTitle] = "Leave account setup?",
	[copyKeys.leaveBody] = "If you leave now, your Roblox account won’t be set up.",
	[copyKeys.leaveContinueSetup] = "Continue setup",
	[copyKeys.leaveConfirm] = "Leave",
	[copyKeys.orDivider] = "OR",
	[copyKeys.emailCodeTitle] = "Enter One-Time Code",
	[copyKeys.emailCodeBody] = "Enter the code we just sent to: {email}",
	[copyKeys.linkedToast] = "You can now sign in with {provider}",
	[errorMessageKeys.tooManyAttempts] = "Too many attempts. Please wait a bit.",
	[errorMessageKeys.generic] = "Something went wrong. Please try again later.",
	[errorMessageKeys.invalidPassword] = "Incorrect username or password.",
	[errorMessageKeys.invalidCode] = "Your code is incorrect. Please double check and try again.",
	["Authentication.Login.Action.UsePasskey"] = "Use passkey",
	["Authentication.Login.Action.EmailACode"] = "Email a code",
	["Authentication.Login.Action.SignInSentenceCase"] = "Sign in",
	["Authentication.Login.Action.QrCode"] = "QR code"
}

local function substitute(value, p2)
	if p2 == nil then
		return value
	end

	return (string.gsub(value, "{(.-)}", function(p3)
		return p2[p3] or "{" .. p3 .. "}"
	end))
end

return {
	resolve = function(callback, p2, p3)
		local success, result = pcall(callback, p2, p3)

		if success and typeof(result) == "string" and result ~= "" then
			return result
		end

		local v6 = v5[p2] or p2

		if p3 == nil then
			return v6
		end

		return (string.gsub(v6, "{(.-)}", function(p4)
			return p3[p4] or "{" .. p4 .. "}"
		end))
	end,
	fromLocalization = function(object)
		return function(p2, p3)
			if object then
				return (object:Format(p2, p3))
			end

			return nil
		end
	end,
	ENGLISH = v5
}
