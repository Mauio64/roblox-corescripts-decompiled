local module = require("@luauforge/bundled/gyV")

local module2 = require("@luauforge/bundled/gyW")

local module3 = require("@luauforge/bundled/gyX")
local module4 = require("@luauforge/bundled/gyY")
local module5 = require("@luauforge/bundled/gyZ")
local module6 = require("@luauforge/bundled/gzb")

local module7 = require("@luauforge/bundled/gzc")
local pendingCaptureToastAction = require("@game/CorePackages/Workspace/Packages/_Workspace/CapturesInExperience/CapturesInExperience/Utils/pendingCaptureToastAction")
local module9 = require("@luauforge/bundled/gzd")

local v5 = { cancelled = true, unavailable = true, failed = true, busy = true }

local v6 = {
	cancelled = true,
	GetCredentialCancellationException = true,
	["androidx.credentials.exceptions.GetCredentialCancellationException"] = true
}

local v7 = {}

local function sanitizeNativeErrorClass(value)
	if typeof(value) == "string" and not (#value > 64) and string.match(value, "^%a[%w_%.]*$") ~= nil then
		return value
	end

	return nil
end

local function findEngineService()
	local success, service = pcall(game.GetService, game, "ExternalIdentityService")

	if success then
		return service
	end

	return nil
end

return {
	create = function(data)
		local service = data.service

		if not service then
			local success
			success, service = pcall(game.GetService, game, "ExternalIdentityService")

			if not success then
				service = nil
			end
		end

		local requests = data.requests or module9.default
		local flag = false

		local function completeSession()
			if module4 then
				pendingCaptureToastAction.mark()
			end

			return module.try(data.completeSession):andThen(function(p2)
				if module4 and p2 == nil then
					pendingCaptureToastAction.clear()
				end

				if p2 == nil then
					return (module.reject({ errorClass = "session" }))
				end

				return nil
			end, function()
				if module4 then
					pendingCaptureToastAction.clear()
				end

				return module.reject({ errorClass = "session" })
			end)
		end

		local function redeemAndComplete(p2)
			return module.try(data.redeemTicket, p2):andThen(completeSession, function()
				return module.reject({ errorClass = "ticket" })
			end)
		end

		return {
			getCapabilitiesAsync = function()
				local success, result = pcall(function()
					return service:GetCapabilitiesAsync()
				end)

				local v8 = success and typeof(result) == "table"
				return {
					google = v8 and result.google == true,
					apple = v8 and result.apple == true
				}
			end,
			authenticate = function(p2, p3)
				if flag then
					return {
						promise = module.resolve({ provider = p2, status = "busy" }),
						cancel = function() end
					}
				end

				flag = true

				local flag2 = false
				local flag3 = false
				local v8 = false
				local v9 = false
				local fn = nil
				local v10 = nil
				local v11 = module.new(function(p4)
					v10 = p4
				end)

				local function finish(p4, p5, p6)
					if flag2 then
						return
					end

					flag2 = true
					flag = false
					v10({
						provider = p2,
						status = p4,
						errorClass = p5,
						linkCandidateTokenId = p6
					})
				end

				local function track(object, p4)
					fn = function()
						object:cancel()
					end
					return object:andThen(function(p5)
						fn = nil

						if flag3 then
							return (module.reject(v7))
						end

						return p5
					end, function(p5)
						fn = nil

						if
							module7
							and not flag3
							and p4 == "access"
							and typeof(p5) == "table"
							and p5.responseCode == module9.ACCESS_CHALLENGE_NOT_COMPLETED_ERROR_CODE
						then
							return module.reject({ status = "cancelled" })
						end

						if
							module7
							and not flag3
							and p4 == "access"
							and typeof(p5) == "table"
							and p5.responseCode == module9.ACCESS_CHALLENGE_FAILED_ERROR_CODE
						then
							return module.reject({
								errorClass = "accessChallengeFailed"
							})
						end

						if
							module6
							and not flag3
							and p4 == "access"
							and typeof(p5) == "table"
							and p5.responseCode == module9.EPP_PASSKEY_REQUIRED_ERROR_CODE
						then
							return module.reject({ errorClass = "eppPasskeyRequired" })
						end

						return module.reject(if flag3 then v7 else { errorClass = p4 })
					end)
				end

				local function redeemTicket(p4)
					v8 = true

					if module5 then
						return redeemAndComplete(p4)
					end

					return module.try(data.redeemTicket, p4):andThen(completeSession, function()
						return module.reject({ errorClass = "ticket" })
					end)
				end

				local function acquireProof(p4, p5)
					fn = function()
						pcall(function()
							service:CancelActiveOperation()
						end)
					end
					v9 = true
					local success, result, v12 = pcall(function()
						if p5 then
							return service:AcquireProofAsync(p2, nil, p5)
						end

						return service:AcquireProofAsync(p2, p4)
					end)

					v9 = false
					fn = nil

					if success then
						success = typeof(result) == "table" and result.provider == p2
					end

					if
						success
						and result.status == "success"
						and result.proofType == "sessionEstablished"
					then
						v8 = true
						return completeSession()
					end

					if flag3 then
						return module.reject(v7)
					end

					if success and v5[result.status] then
						if module2 and result.status == "failed" and v6[result.errorClass] then
							return module.reject({ status = "cancelled" })
						end

						if not module3 or result.status ~= "failed" then
							return module.reject({ status = result.status })
						end

						local reject = module.reject
						local v13 = { status = result.status, errorClass = 0 }
						local errorClass = result.errorClass

						if
							typeof(errorClass) ~= "string"
							or #errorClass > 64
							or string.match(errorClass, "^%a[%w_%.]*$") == nil
						then
							errorClass = nil
						end

						v13.errorClass = errorClass
						return reject(v13)
					else
						if
							not success
							or result.status ~= "success"
							or result.proofType ~= "idToken"
							or not v12
						then
							return module.reject({ errorClass = "proof" })
						end

						local v13 = module5

						if v13 then
							v13 = not (p3 == nil) and p3.supportsLinkCandidate == true
						end

						if v13 then
							return track(
								requests.exchangeIdToken(v12, {
									supportsLinkCandidate = true
								}),
								"access"
							):andThen(function(p6)
								if typeof(p6) ~= "table" then
									return redeemTicket(p6)
								end

								local linkCandidateTokenId = p6.linkCandidateTokenId

								if
									typeof(linkCandidateTokenId) == "string"
									and linkCandidateTokenId ~= ""
								then
									return p6
								end

								return module.reject({ errorClass = "access" })
							end)
						end

						return track(requests.exchangeIdToken(v12), "access"):andThen(redeemTicket)
					end
				end

				local v12 = if requests.browserStartUrl then requests.browserStartUrl(p2) else nil
				module.try(function()
					if v12 then
						return module.defer(function(callback)
							callback(nil)
						end):andThen(function()
							if flag3 then
								return (module.reject(v7))
							end

							return (acquireProof(nil, v12))
						end)
					end

					return track(requests.requestNonce(p2), "nonce"):andThen(acquireProof)
				end):andThen(function(p4)
					if module5 and typeof(p4) == "table" and p4.linkCandidateTokenId then
						local linkCandidateTokenId = p4.linkCandidateTokenId

						if flag2 then
							return
						end

						flag2 = true
						flag = false
						v10({
							provider = p2,
							status = "linkCandidate",
							errorClass = nil,
							linkCandidateTokenId = linkCandidateTokenId
						})
					else
						if flag2 then
							return
						end

						flag2 = true
						flag = false
						v10({
							provider = p2,
							status = "success",
							errorClass = nil,
							linkCandidateTokenId = nil
						})
					end
				end, function(p4)
					if p4 == v7 then
						if flag2 then
							return
						end

						flag2 = true
						flag = false
						v10({
							provider = p2,
							status = "cancelled",
							errorClass = nil,
							linkCandidateTokenId = nil
						})
					elseif typeof(p4) == "table" and p4.status then
						local status = p4.status
						local errorClass = p4.errorClass

						if flag2 then
							return
						end

						flag2 = true
						flag = false
						v10({
							provider = p2,
							status = status,
							errorClass = errorClass,
							linkCandidateTokenId = nil
						})
					else
						local v13 = typeof(p4) ~= "table" and "unknown" or p4.errorClass

						if flag2 then
							return
						end

						flag2 = true
						flag = false
						v10({
							provider = p2,
							status = "failed",
							errorClass = v13,
							linkCandidateTokenId = nil
						})
					end
				end)

				return {
					promise = v11,
					cancel = function()
						if flag2 or v8 then
							return
						end

						flag3 = true

						if fn then
							fn()
						end

						if not v9 then
							if flag2 then
								return
							end

							flag2 = true
							flag = false
							v10({
								provider = p2,
								status = "cancelled",
								errorClass = nil,
								linkCandidateTokenId = nil
							})
						end
					end
				}
			end,
			completeWithTicket = function(p2)
				if flag then
					return module.reject({ errorClass = "busy" })
				end

				flag = true
				return module.try(data.redeemTicket, p2):andThen(completeSession, function()
					return module.reject({ errorClass = "ticket" })
				end):andThen(function()
					flag = false
				end, function(p3)
					flag = false
					return module.reject(p3)
				end)
			end
		}
	end
}
