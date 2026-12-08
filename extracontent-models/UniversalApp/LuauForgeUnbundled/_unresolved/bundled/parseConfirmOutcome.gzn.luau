require("@luauforge/bundled/gzk")
local module = require("@luauforge/bundled/gzl")
local module2 = require("@luauforge/bundled/gzm")

local v5 = { password = "Password", passkey = "Passkey", emailotp = "EmailOtp" }

local set = {
	[module.IdentityAlreadyLinked] = true,
	[module.AccountAlreadyHasProvider] = true,
	[module.AccountHasOtherSsoProvider] = true
}

local function nonEmptyString(value)
	if typeof(value) == "string" and value ~= "" then
		return value
	end

	return nil
end

local function filterStepUpTypes(allowedTypes)
	if typeof(allowedTypes) ~= "table" then
		return nil
	end

	local set2 = {}
	local result = {}

	for k, item in allowedTypes do
		local v6 = if typeof(item) == "string" then v5[string.lower(item)] else nil

		if v6 == nil or set2[v6] then
			continue
		end

		set2[v6] = true
		table.insert(result, v6)
	end

	return result
end

local function parseError(p2)
	local err, v6 = module2.getError(p2)
	local v7 = { kind = "unknown", status = p2.statusCode, code = err }

	if err == module.InvalidOrExpiredLinkCandidate then
		return { kind = "expired" }
	end

	if err == module.StepUpRequired then
		local v8 = filterStepUpTypes(v6 and v6.allowedTypes)

		if v8 == nil then
			return v7
		end

		if #v8 == 0 then
			return { kind = "stepUpUnavailable", code = err }
		end

		return { kind = "stepUpRequired", allowedTypes = v8 }
	end

	if err == module.StepUpFailed then
		return { kind = "stepUpFailed" }
	end

	if err == module.TwoStepVerificationRequired then
		local challengeId = v6 and v6.challengeId

		if typeof(challengeId) ~= "string" or challengeId == "" then
			challengeId = nil
		end

		local stepUpTicket = v6 and v6.stepUpTicket

		if typeof(stepUpTicket) ~= "string" or stepUpTicket == "" then
			stepUpTicket = nil
		end

		if challengeId == nil or stepUpTicket == nil then
			return v7
		end

		return {
			kind = "twoStepRequired",
			challengeId = challengeId,
			stepUpTicket = stepUpTicket
		}
	end

	if err ~= nil and set[err] then
		return { kind = "conflict", code = err }
	end

	if err == module.TooManyAttempts then
		return { kind = "tooManyAttempts", code = err }
	end

	if err == module.StepUpUnavailable then
		return { kind = "stepUpUnavailable", code = err }
	end

	if err == module.EmailOtpSent then
		local stepUpTicket = v6 and v6.stepUpTicket

		if typeof(stepUpTicket) ~= "string" or stepUpTicket == "" then
			stepUpTicket = nil
		end

		if stepUpTicket == nil then
			return v7
		end

		return { kind = "emailOtpSent", stepUpTicket = stepUpTicket }
	else
		local v8 = not (err == nil) and err ~= module.Unknown

		if not v8 and p2.statusCode == 501 then
			return { kind = "notAvailable" }
		end

		if v8 or p2.statusCode ~= 429 then
			return v7
		end

		return { kind = "tooManyAttempts", status = p2.statusCode }
	end
end

local function parseConfirmOutcome(p2, p3)
	if module2.isSuccess(p2) then
		local header = module2.getHeader(p2, "rbx-authentication-ticket")

		if header == nil then
			return { kind = "unknown", status = p2.statusCode }
		end

		if p3 then
			return { kind = "created", ticket = header }
		end

		return { kind = "linked", ticket = header }
	elseif module2.isChallenge(p2) then
		return { kind = "challengeAbandoned" }
	else
		return parseError(p2)
	end
end

return parseConfirmOutcome
