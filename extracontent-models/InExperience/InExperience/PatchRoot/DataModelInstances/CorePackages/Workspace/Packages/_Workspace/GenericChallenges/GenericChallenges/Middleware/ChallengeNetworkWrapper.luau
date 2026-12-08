local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local parent = GenericChallenges.Parent

local Promise = require(parent.Promise)
require(parent.HttpClient)
local IsChallengeHttpResponse = require(script.Parent.IsChallengeHttpResponse)
local InterceptChallenge = require(script.Parent.InterceptChallenge)
local ChallengeError = require(script.Parent.ChallengeError)
local ErrorKind = require(GenericChallenges.Types.ErrorKind)

local FFlagExternalIdentityAccessChallengeSupport = require(script.Parent.Flags.FFlagExternalIdentityAccessChallengeSupport)

local function markChallengeNotCompleted(p, p2)
	if not FFlagExternalIdentityAccessChallengeSupport then
		return p
	end

	local v

	if ChallengeError.match(p2) then
		v = p2.kind
	else
		v = ErrorKind.Unknown
	end

	local clone = table.clone(p)
	clone.challengeErrorKind = ErrorKind.toRawValue(v)
	return clone
end

return function(p, p2)
	local v = p2 or InterceptChallenge
	return {
		request = function(p3, callback)
			local flag = false
			local flag2 = false
			local v2 = nil

			local function settle(flag3: boolean, p4)
				if flag or flag2 then
					return
				end

				flag2 = true
				callback(flag3, p4)
			end

			local function retryWithChallengeHeaders(items)
				if flag then
					return Promise.reject()
				end

				return Promise.new(function(callback2)
					local headers = not p3.headers and {} or table.clone(p3.headers)

					for k, item in items do
						headers[k] = item
					end

					local clone = table.clone(p3)
					clone.headers = headers
					v2 = p.request(clone, function(success, response)
						callback2({ success = success, response = response })
					end)
				end)
			end

			v2 = p.request(p3, function(p4, state)
				v2 = nil

				if flag then
					return
				end

				if p4 then
					local headers = state.headers

					if headers and IsChallengeHttpResponse(state.statusCode, headers) then
						local success, result = pcall(v, {
							rawResponseHeaders = headers,
							retryRequestCallback = retryWithChallengeHeaders
						})

						if success then
							local v3 = state
							result:andThen(function(p5)
								local success2 = p5.success
								local response = p5.response

								if not flag then
									if flag2 then
										return
									end

									flag2 = true
									callback(success2, response)
								end
							end):catch(function(p5)
								local clone = v3

								if FFlagExternalIdentityAccessChallengeSupport then
									local v4

									if ChallengeError.match(p5) then
										v4 = p5.kind
									else
										v4 = ErrorKind.Unknown
									end

									clone = table.clone(clone)
									clone.challengeErrorKind = ErrorKind.toRawValue(v4)
								end

								if not flag then
									if flag2 then
										return
									end

									flag2 = true
									callback(p4, clone)
								end
							end)
							return
						end

						if FFlagExternalIdentityAccessChallengeSupport then
							local v3

							if ChallengeError.match(nil) then
								v3 = (nil).kind
							else
								v3 = ErrorKind.Unknown
							end

							state = table.clone(state)
							state.challengeErrorKind = ErrorKind.toRawValue(v3)
						end

						if flag or flag2 then
							return
						end

						flag2 = true
						callback(p4, state)

						return
					end
				end

				if not flag then
					if flag2 then
						return
					end

					flag2 = true
					callback(p4, state)
				end
			end)

			return function()
				flag = true

				if v2 ~= nil then
					v2()
					v2 = nil
				end
			end
		end
	}
end
