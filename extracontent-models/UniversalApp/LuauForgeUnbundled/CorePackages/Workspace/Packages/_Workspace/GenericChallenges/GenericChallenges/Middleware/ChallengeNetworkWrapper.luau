local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/Promise")
require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/HttpClient")
local IsChallengeHttpResponse = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Middleware/IsChallengeHttpResponse")
local InterceptChallenge = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Middleware/InterceptChallenge")
local ChallengeError = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Middleware/ChallengeError")
local ErrorKind = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Types/ErrorKind")

local FFlagExternalIdentityAccessChallengeSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Middleware/Flags/FFlagExternalIdentityAccessChallengeSupport")

local function markChallengeNotCompleted(p2, p3)
	if not FFlagExternalIdentityAccessChallengeSupport then
		return p2
	end

	local v5 = if ChallengeError.match(p3) then p3.kind else ErrorKind.Unknown
	local clone = table.clone(p2)
	clone.challengeErrorKind = ErrorKind.toRawValue(v5)
	return clone
end

return function(p2, p3)
	local v5 = p3 or InterceptChallenge
	return {
		request = function(p4, callback)
			local flag = false
			local flag2 = false
			local v6 = nil

			local function settle(p5, p6)
				if flag or flag2 then
					return
				end

				flag2 = true
				callback(p5, p6)
			end

			local function retryWithChallengeHeaders(items)
				if flag then
					return Promise.reject()
				end

				return Promise.new(function(callback2)
					local v7 = not p4.headers and {} or table.clone(p4.headers)

					for k, item in items do
						v7[k] = item
					end

					local clone = table.clone(p4)
					clone.headers = v7
					v6 = p2.request(clone, function(p5, p6)
						callback2({ success = p5, response = p6 })
					end)
				end)
			end

			v6 = p2.request(p4, function(p5, state)
				v6 = nil

				if flag then
					return
				end

				if p5 then
					local headers = state.headers

					if headers and IsChallengeHttpResponse(state.statusCode, headers) then
						local success, result = pcall(v5, {
							rawResponseHeaders = headers,
							retryRequestCallback = retryWithChallengeHeaders
						})

						if success then
							local v7 = state
							result:andThen(function(p6)
								local success2 = p6.success
								local response = p6.response

								if not flag then
									if flag2 then
										return
									end

									flag2 = true
									callback(success2, response)
								end
							end):catch(function(p6)
								local v8 = p5
								local clone = v7

								if FFlagExternalIdentityAccessChallengeSupport then
									local v9 = if ChallengeError.match(p6) then p6.kind else ErrorKind.Unknown
									clone = table.clone(clone)
									clone.challengeErrorKind = ErrorKind.toRawValue(v9)
								end

								if not flag then
									if flag2 then
										return
									end

									flag2 = true
									callback(v8, clone)
								end
							end)
							return
						end

						if FFlagExternalIdentityAccessChallengeSupport then
							local v7 = if ChallengeError.match(nil) then (nil).kind else ErrorKind.Unknown
							state = table.clone(state)
							state.challengeErrorKind = ErrorKind.toRawValue(v7)
						end

						if flag or flag2 then
							return
						end

						flag2 = true
						callback(p5, state)

						return
					end
				end

				if not flag then
					if flag2 then
						return
					end

					flag2 = true
					callback(p5, state)
				end
			end)

			return function()
				flag = true

				if v6 ~= nil then
					v6()
					v6 = nil
				end
			end
		end
	}
end
