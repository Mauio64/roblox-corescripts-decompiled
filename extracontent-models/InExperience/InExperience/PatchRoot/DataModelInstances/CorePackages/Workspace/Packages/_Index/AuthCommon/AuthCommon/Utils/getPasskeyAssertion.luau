local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local parent = AuthCommon.Parent

local Base64 = require(AuthCommon.Utils.Base64)
local CredentialsProtocol = require(parent.CredentialsProtocol)
require(parent.LuauPolyfill)
local Promise = require(parent.Promise)

local CredentialsProtocolErrorCodes = CredentialsProtocol.CredentialsProtocolErrorCodes

local CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT = CredentialsProtocol.Constants.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT

local function parseCredentialsResult(sessionId: string, json: string?)
	if json == nil then
		return { status = "noCredential" }
	end

	local jsonDecode = HttpService:JSONDecode(json)

	if jsonDecode == nil or next(jsonDecode) == nil then
		return { status = "noCredential" }
	end

	if jsonDecode.errorCode == nil then
		jsonDecode.id = Base64.ToUrlSafeBase64(jsonDecode.id)
		jsonDecode.rawId = Base64.ToUrlSafeBase64(jsonDecode.rawId)
		jsonDecode.response.signature = Base64.ToUrlSafeBase64(jsonDecode.response.signature)

		if jsonDecode.response.userHandle ~= nil then
			jsonDecode.response.userHandle = Base64.ToUrlSafeBase64(jsonDecode.response.userHandle)
		end

		jsonDecode.response.authenticatorData = Base64.ToUrlSafeBase64(jsonDecode.response.authenticatorData)
		jsonDecode.response.clientDataJSON = Base64.ToUrlSafeBase64(jsonDecode.response.clientDataJSON)

		return { status = "asserted", sessionId = sessionId, credential = jsonDecode }
	else
		local errorName = CredentialsProtocolErrorCodes.GetCredentialsErrorCodes[tonumber(jsonDecode.errorCode) or -1]
			or string.format(CredentialsProtocolErrorCodes.UNMAPPED_ERROR_CODE, (tostring(jsonDecode.errorCode)))
		local v = {
			status = "credentialError",
			errorCode = tostring(jsonDecode.errorCode),
			errorMsg = 0,
			errorName = 0,
			cancelled = 0
		}
		local errorMsg

		if type(jsonDecode.errorMsg) == "string" then
			errorMsg = jsonDecode.errorMsg
		end

		v.errorMsg = errorMsg
		v.errorName = errorName
		v.cancelled = errorName == "CANCELLATION_ERROR"
		return v
	end
end

return function(data)
	local credentialsProtocol = data.credentialsProtocol or CredentialsProtocol.CredentialsProtocol.default
	local platform = data.platform or UserInputService:GetPlatform()

	return Promise.new(function(callback)
		local function settle(p) -- 6 equivalent calls inferred from this helper
			callback(p)
		end

		local success, result, v = pcall(function()
			return data.startAuthentication():await()
		end)

		if not success then
			settle({ status = "startFailed" }) -- inferred equivalent call
		elseif result then
			local sessionId

			if typeof(v) == "table" then
				sessionId = v.sessionId
			else
				sessionId = nil
			end

			if typeof(sessionId) ~= "string" or sessionId == "" then
				settle({ status = "startFailed" }) -- inferred equivalent call
				return
			end

			local success2, result2 = pcall(function()
				local jsonDecode = HttpService:JSONDecode(v.authenticationOptions)
				local timeout = tonumber(jsonDecode.publicKey.timeout)
				local v2

				if timeout then
					v2 = timeout / 1000
				else
					v2 = CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT
				end

				jsonDecode.keyType = "platform"
				jsonDecode.deviceBoundOnly = data.deviceBoundOnly

				if platform ~= Enum.Platform.Android then
					local publicKey = jsonDecode.publicKey
					publicKey.challenge = Base64.FromUrlSafeBase64(publicKey.challenge)

					if publicKey.allowCredentials then
						for _, allowCredential in ipairs(publicKey.allowCredentials) do
							allowCredential.id = Base64.FromUrlSafeBase64(allowCredential.id)
						end
					end
				end

				local v3, err = credentialsProtocol:getCredentials(
					credentialsProtocol.CredentialsTypes.FIDO2,
					HttpService:JSONEncode(jsonDecode),
					v2
				):await()

				if not v3 then
					settle({ status = "failed", error = err }) -- inferred equivalent call

					return
				end

				settle(parseCredentialsResult(sessionId, err)) -- inferred equivalent call
			end)

			if not success2 then
				settle({ status = "failed", error = result2 }) -- inferred equivalent call
			end
		else
			local errorCode

			if typeof(v) == "table" then
				errorCode = v.errorCode
			end

			settle({ status = "startFailed", errorCode = errorCode }) -- inferred equivalent call
		end
	end)
end
