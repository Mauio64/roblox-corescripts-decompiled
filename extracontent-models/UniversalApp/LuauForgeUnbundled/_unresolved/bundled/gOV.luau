require("@luauforge/bundled/gOW")

local v5 = {
	landing = "landing",
	credential = "landing",
	["pick-account"] = "credential"
}

local function withAttempt(data, p2)
	return {
		page = data.page,
		attempt = p2,
		errorKey = data.errorKey,
		quickSignInErrorKey = data.quickSignInErrorKey,
		accounts = data.accounts
	}
end

return {
	initialState = {
		page = "landing",
		attempt = "idle",
		errorKey = nil,
		quickSignInErrorKey = nil,
		accounts = {}
	},
	reduce = function(data, data2)
		if data2.type == "Open" then
			return {
				page = data2.page,
				attempt = "idle",
				errorKey = nil,
				quickSignInErrorKey = data.quickSignInErrorKey,
				accounts = data.accounts
			}
		end

		if data2.type == "Back" then
			if data.attempt == "idle" then
				return {
					page = v5[data.page],
					attempt = "idle",
					errorKey = nil,
					quickSignInErrorKey = data.quickSignInErrorKey,
					accounts = data.accounts
				}
			end

			return data
		end

		if data2.type == "Submit" or data2.type == "QuickSignInApproved" then
			return {
				page = data.page,
				attempt = "submitting",
				errorKey = nil,
				quickSignInErrorKey = nil,
				accounts = data.accounts
			}
		end

		if data2.type == "SetInProgress" then
			if data.attempt == "captchaOpen" then
				return data
			end

			local v6 = data2.inProgress and "submitting" or "idle"
			return {
				page = data.page,
				attempt = v6,
				errorKey = data.errorKey,
				quickSignInErrorKey = data.quickSignInErrorKey,
				accounts = data.accounts
			}
		elseif data2.type == "ClearError" then
			if data.errorKey == nil then
				return data
			end

			return {
				page = data.page,
				attempt = data.attempt,
				errorKey = nil,
				quickSignInErrorKey = data.quickSignInErrorKey,
				accounts = data.accounts
			}
		elseif data2.type == "Failed" then
			if data.attempt == "captchaOpen" then
				return data
			end

			local v6 = {
				page = data.page == "pick-account" and data2.errorKey ~= "" and "credential" or data.page,
				attempt = data.attempt,
				errorKey = 0,
				quickSignInErrorKey = 0,
				accounts = 0
			}
			local v7 = if data2.errorKey ~= "" then data2.errorKey else nil
			v6.errorKey = v7
			v6.quickSignInErrorKey = data.quickSignInErrorKey
			v6.accounts = data.accounts
			return v6
		elseif data2.type == "QuickSignInFailed" then
			if data.attempt == "captchaOpen" then
				return data
			end

			local v6 = {
				page = data.page,
				attempt = data.attempt,
				errorKey = data.errorKey,
				quickSignInErrorKey = 0,
				accounts = 0
			}
			local v7 = if data2.errorKey ~= "" then data2.errorKey else nil
			v6.quickSignInErrorKey = v7
			v6.accounts = data.accounts
			return v6
		else
			if data2.type == "CaptchaRequired" then
				return {
					page = data.page,
					attempt = "captchaOpen",
					errorKey = data.errorKey,
					quickSignInErrorKey = data.quickSignInErrorKey,
					accounts = data.accounts
				}
			end

			if data2.type == "CaptchaClosed" then
				local v6 = data2.success and "submitting" or "idle"
				return {
					page = data.page,
					attempt = v6,
					errorKey = data.errorKey,
					quickSignInErrorKey = data.quickSignInErrorKey,
					accounts = data.accounts
				}
			end

			if data2.type == "AccountSelectionRequired" then
				return {
					page = "pick-account",
					attempt = "idle",
					errorKey = nil,
					quickSignInErrorKey = data.quickSignInErrorKey,
					accounts = data2.accounts
				}
			end

			return data
		end
	end
}
