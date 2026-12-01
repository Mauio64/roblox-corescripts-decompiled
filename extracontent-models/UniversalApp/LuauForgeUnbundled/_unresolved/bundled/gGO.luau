require("@luauforge/bundled/gGP")

local function withAttempt(p2, p3)
	return { page = p2.page, attempt = p3, errorKey = p2.errorKey }
end

return {
	initialState = { page = "landing", attempt = "idle", errorKey = nil },
	reduce = function(data, data2)
		if data2.type == "Open" then
			return { page = data2.page, attempt = "idle", errorKey = nil }
		end

		if data2.type == "Submit" or data2.type == "QuickSignInApproved" then
			return { page = data.page, attempt = "submitting", errorKey = nil }
		end

		if data2.type == "SetInProgress" then
			if data.attempt == "captchaOpen" then
				return data
			end

			local v5 = data2.inProgress and "submitting" or "idle"
			return { page = data.page, attempt = v5, errorKey = data.errorKey }
		elseif data2.type == "ClearError" then
			if data.errorKey == nil then
				return data
			end

			return { page = data.page, attempt = data.attempt, errorKey = nil }
		elseif data2.type == "Failed" then
			local v5 = { page = data.page, attempt = data.attempt, errorKey = 0 }
			local v6 = if data2.errorKey ~= "" then data2.errorKey else nil
			v5.errorKey = v6
			return v5
		else
			if data2.type == "CaptchaRequired" then
				return {
					page = data.page,
					attempt = "captchaOpen",
					errorKey = data.errorKey
				}
			end

			if data2.type ~= "CaptchaClosed" then
				return data
			end

			local v5 = data2.success and "submitting" or "idle"
			return { page = data.page, attempt = v5, errorKey = data.errorKey }
		end
	end
}
