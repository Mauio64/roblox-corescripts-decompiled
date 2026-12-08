require("@luauforge/bundled/gzk")

local v5 = {
	CLOSE_REQUESTED = true,
	LEAVE_CANCELLED = true,
	LEAVE_CONFIRMED = true,
	CONFIRM_RESULT = true
}

local function isTerminal(p2): boolean
	return p2.name == "done" or p2.name == "exit"
end

local function isStepUpAllowed(p2, p3): boolean
	return p2.name == "stepUp" and table.find(p2.allowedTypes, p3) ~= nil
end

local function hasAccount(p2, p3): boolean
	for k, account in p2.accounts do
		if account.userId == p3 then
			return true
		end
	end

	return false
end

local function stepUpScreenOrChooseAccount(p2)
	if p2.lastStepUp then
		return { name = "stepUp", allowedTypes = p2.lastStepUp.allowedTypes }
	end

	return { name = "chooseAccount" }
end

local function currentOrTwoStepReturn(p2)
	local screen = p2.screen

	if screen.name ~= "twoStep" then
		return screen
	end

	if screen.returnTo ~= "stepUp" then
		return { name = "chooseAccount" }
	end

	if p2.lastStepUp then
		return { name = "stepUp", allowedTypes = p2.lastStepUp.allowedTypes }
	end

	return { name = "chooseAccount" }
end

local function sendRequest(p2, request)
	local clone = table.clone(p2)
	clone.pending = true
	clone.request = request
	clone.error = nil
	return clone
end

local function exitWith(p2, p3)
	local clone = table.clone(p2)
	clone.screen = { name = "exit", reason = p3 }
	clone.pending = false
	clone.request = nil
	clone.leaveWarningOpen = false
	return clone
end

local function withScreen(p2, screen, err)
	local clone = table.clone(p2)
	clone.screen = screen
	clone.error = err
	return clone
end

local function withChooseAccount(p2, err)
	local clone = table.clone(p2)
	clone.screen = { name = "chooseAccount" }
	clone.error = err

	clone.lastStepUp = nil
	return clone
end

local function reduceConfirmResult(data, outcome)
	local clone = table.clone(data)
	clone.pending = false
	clone.request = nil

	if outcome.kind == "linked" or outcome.kind == "created" then
		clone.leaveWarningOpen = false
		local v6 = { name = "done", result = outcome.kind, ticket = outcome.ticket }
		local clone2 = table.clone(clone)
		clone2.screen = v6
		clone2.error = nil
		return clone2
	elseif outcome.kind == "stepUpRequired" then
		clone.lastStepUp = { allowedTypes = outcome.allowedTypes }
		local v6 = { name = "stepUp", allowedTypes = outcome.allowedTypes }
		local clone2 = table.clone(clone)
		clone2.screen = v6
		clone2.error = nil
		return clone2
	elseif outcome.kind == "emailOtpSent" then
		local v6 = { name = "emailOtp", stepUpTicket = outcome.stepUpTicket }
		local clone2 = table.clone(clone)
		clone2.screen = v6
		clone2.error = nil
		return clone2
	elseif outcome.kind == "twoStepRequired" then
		local screen = data.screen
		local v6

		if screen.name == "twoStep" then
			v6 = screen.returnTo
		else
			v6 = screen.name == "chooseAccount" and "chooseAccount" or "stepUp"
		end

		clone.leaveWarningOpen = false
		local v7 = {
			name = "twoStep",
			challengeId = outcome.challengeId,
			stepUpTicket = outcome.stepUpTicket,
			returnTo = v6
		}
		local clone2 = table.clone(clone)
		clone2.screen = v7
		clone2.error = nil
		return clone2
	elseif outcome.kind == "stepUpFailed" then
		local screen = data.screen
		local v6 = screen.name == "twoStep"
			and (screen.returnTo == "stepUp" and data.lastStepUp and {
				name = "stepUp",
				allowedTypes = data.lastStepUp.allowedTypes
			} or { name = "chooseAccount" })
			or screen

		local clone2 = table.clone(clone)
		clone2.screen = v6
		clone2.error = "invalidCredentials"
		return clone2
	elseif outcome.kind == "tooManyAttempts" then
		local screen = data.screen
		local v6 = screen.name == "twoStep"
			and (screen.returnTo == "stepUp" and data.lastStepUp and {
				name = "stepUp",
				allowedTypes = data.lastStepUp.allowedTypes
			} or { name = "chooseAccount" })
			or screen

		local clone2 = table.clone(clone)
		clone2.screen = v6
		clone2.error = "tooManyAttempts"
		return clone2
	elseif outcome.kind == "stepUpUnavailable" then
		local clone2 = table.clone(clone)
		clone2.screen = { name = "chooseAccount" }
		clone2.error = "accountUnavailable"

		clone2.lastStepUp = nil
		return clone2
	elseif outcome.kind == "expired" then
		local clone2 = table.clone(clone)
		clone2.screen = { name = "exit", reason = "expired" }
		clone2.pending = false
		clone2.request = nil
		clone2.leaveWarningOpen = false
		return clone2
	elseif outcome.kind == "conflict" then
		local clone2 = table.clone(clone)
		clone2.screen = { name = "exit", reason = "conflict" }
		clone2.pending = false
		clone2.request = nil
		clone2.leaveWarningOpen = false
		return clone2
	elseif outcome.kind == "notAvailable" then
		local clone2 = table.clone(clone)
		clone2.screen = { name = "exit", reason = "notAvailable" }
		clone2.pending = false
		clone2.request = nil
		clone2.leaveWarningOpen = false
		return clone2
	elseif outcome.kind == "challengeAbandoned" then
		local screen = data.screen
		local v6 = screen.name == "twoStep"
			and (screen.returnTo == "stepUp" and data.lastStepUp and {
				name = "stepUp",
				allowedTypes = data.lastStepUp.allowedTypes
			} or { name = "chooseAccount" })
			or screen

		local clone2 = table.clone(clone)
		clone2.screen = v6
		clone2.error = nil
		return clone2
	else
		local screen = data.screen
		local v6 = screen.name == "twoStep"
			and (screen.returnTo == "stepUp" and data.lastStepUp and {
				name = "stepUp",
				allowedTypes = data.lastStepUp.allowedTypes
			} or { name = "chooseAccount" })
			or screen

		local clone2 = table.clone(clone)
		clone2.screen = v6
		clone2.error = "generic"
		return clone2
	end
end

return {
	createInitialState = function(p2)
		return {
			provider = p2,
			accounts = {},
			email = nil,
			selectedUserId = nil,
			screen = { name = "loading" },
			pending = false,
			request = nil,
			error = nil,
			leaveWarningOpen = false,
			lastStepUp = nil
		}
	end,
	reduce = function(data, data2)
		local screen = data.screen

		if screen.name == "done" or screen.name == "exit" or data.pending and not v5[data2.type] then
			return data
		end

		if data2.type == "LOADED" then
			if screen.name ~= "loading" then
				return data
			end

			local clone = table.clone(data)
			clone.screen = { name = "chooseAccount" }
			clone.error = nil

			clone.accounts = data2.accounts
			clone.email = data2.email
			local v6 = if #data2.accounts == 1 then data2.accounts[1].userId else nil
			clone.selectedUserId = v6
			return clone
		elseif data2.type == "LOAD_FAILED" then
			if screen.name ~= "loading" then
				return data
			end

			local v6 = data2.expired and "expired" or "loadFailed"
			local clone = table.clone(data)
			clone.screen = { name = "exit", reason = v6 }
			clone.pending = false
			clone.request = nil
			clone.leaveWarningOpen = false
			return clone
		elseif data2.type == "SELECT" then
			if screen.name ~= "chooseAccount" or #data.accounts < 2 then
				return data
			end

			local userId = data2.userId
			local flag = true
			local flag2

			for k, account in data.accounts do
				if account.userId == userId then
					flag2 = true
					flag = false
					break
				end
			end

			if flag then
				flag2 = false
			end

			if not flag2 then
				return data
			end

			local clone = table.clone(data)
			clone.selectedUserId = data2.userId
			clone.error = nil
			return clone
		elseif data2.type == "CONTINUE" then
			if screen.name ~= "chooseAccount" or data.selectedUserId == nil then
				return data
			end

			local v6 = { method = "select", userId = data.selectedUserId }
			local clone = table.clone(data)
			clone.pending = true
			clone.request = v6
			clone.error = nil
			return clone
		elseif data2.type == "CREATE_NEW" then
			if screen.name ~= "chooseAccount" then
				return data
			end

			local clone = table.clone(data)
			clone.pending = true
			clone.request = { method = "createAccount", createNew = true }
			clone.error = nil
			return clone
		elseif data2.type == "SUBMIT_PASSWORD" then
			local v6 = screen.name == "stepUp" and table.find(screen.allowedTypes, "Password") ~= nil

			if not v6 or data2.password == "" then
				return data
			end

			local v7 = {
				method = "password",
				userId = data.selectedUserId,
				stepUp = { type = "Password", code = data2.password }
			}
			local clone = table.clone(data)
			clone.pending = true
			clone.request = v7
			clone.error = nil
			return clone
		elseif data2.type == "PASSKEY_ASSERTED" then
			local v6 = screen.name == "stepUp" and table.find(screen.allowedTypes, "Passkey") ~= nil

			if not v6 then
				return data
			end

			local v7 = {
				method = "passkey",
				userId = data.selectedUserId,
				stepUp = {
					type = "Passkey",
					sessionToken = data2.sessionToken,
					code = data2.credential
				}
			}
			local clone = table.clone(data)
			clone.pending = true
			clone.request = v7
			clone.error = nil
			return clone
		elseif data2.type == "PASSKEY_FAILED" then
			local v6 = screen.name == "stepUp" and table.find(screen.allowedTypes, "Passkey") ~= nil

			if not v6 then
				return data
			end

			local v7 = not data2.cancelled and "generic" or nil
			local clone = table.clone(data)
			clone.screen = screen
			clone.error = v7
			return clone
		elseif data2.type == "REQUEST_EMAIL_CODE" then
			local v6 = screen.name == "stepUp" and table.find(screen.allowedTypes, "EmailOtp") ~= nil

			if not v6 and screen.name ~= "emailOtp" then
				return data
			end

			local v7 = {
				method = "emailOtp",
				userId = data.selectedUserId,
				stepUp = { type = "EmailOtp" }
			}
			local clone = table.clone(data)
			clone.pending = true
			clone.request = v7
			clone.error = nil
			return clone
		elseif data2.type == "SUBMIT_EMAIL_CODE" then
			if screen.name ~= "emailOtp" or data2.code == "" then
				return data
			end

			local v6 = {
				method = "emailOtp",
				userId = data.selectedUserId,
				stepUp = {
					type = "EmailOtp",
					sessionToken = screen.stepUpTicket,
					code = data2.code
				}
			}
			local clone = table.clone(data)
			clone.pending = true
			clone.request = v6
			clone.error = nil
			return clone
		elseif data2.type == "TWO_STEP_DONE" then
			if screen.name ~= "twoStep" or data2.verificationToken == "" then
				return data
			end

			local v6 = {
				method = "twoStep",
				userId = data.selectedUserId,
				stepUp = {
					type = "TwoStepVerification",
					sessionToken = screen.stepUpTicket,
					code = data2.verificationToken
				}
			}
			local clone = table.clone(data)
			clone.pending = true
			clone.request = v6
			clone.error = nil
			return clone
		elseif data2.type == "TWO_STEP_ABANDONED" then
			if screen.name ~= "twoStep" then
				return data
			end

			local screen2 = data.screen
			local v6 = screen2.name == "twoStep"
				and (screen2.returnTo == "stepUp" and data.lastStepUp and {
					name = "stepUp",
					allowedTypes = data.lastStepUp.allowedTypes
				} or { name = "chooseAccount" })
				or screen2

			local err = data.error
			local clone = table.clone(data)
			clone.screen = v6
			clone.error = err
			return clone
		elseif data2.type == "BACK" then
			if screen.name == "stepUp" then
				local clone = table.clone(data)
				clone.screen = { name = "chooseAccount" }
				clone.error = nil

				clone.lastStepUp = nil
				return clone
			else
				if screen.name ~= "emailOtp" then
					return data
				end

				local v6 = data.lastStepUp
					and { name = "stepUp", allowedTypes = data.lastStepUp.allowedTypes }
					or { name = "chooseAccount" }

				local clone = table.clone(data)
				clone.screen = v6
				clone.error = nil
				return clone
			end
		elseif data2.type == "CLOSE_REQUESTED" then
			if screen.name == "twoStep" then
				return data
			end

			local clone = table.clone(data)
			clone.leaveWarningOpen = true
			return clone
		elseif data2.type == "LEAVE_CANCELLED" then
			local clone = table.clone(data)
			clone.leaveWarningOpen = false
			return clone
		elseif data2.type == "LEAVE_CONFIRMED" then
			local clone = table.clone(data)
			clone.screen = { name = "exit", reason = "left" }
			clone.pending = false
			clone.request = nil
			clone.leaveWarningOpen = false
			return clone
		else
			if data2.type ~= "CONFIRM_RESULT" then
				return data
			end

			if data.pending then
				return reduceConfirmResult(data, data2.outcome)
			end

			return data
		end
	end
}
