local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")

local Base64 = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Utils/Base64")
local CredentialsProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/CredentialsProtocol")
require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/LuauPolyfill")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Promise")

local credentialsProtocolErrorCodes = CredentialsProtocol.CredentialsProtocolErrorCodes

local CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT = CredentialsProtocol.Constants.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT

local function parseCredentialsResult(sessionId, json)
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
		local v5 = credentialsProtocolErrorCodes.GetCredentialsErrorCodes[tonumber(jsonDecode.errorCode) or -1]
			or string.format(
				credentialsProtocolErrorCodes.UNMAPPED_ERROR_CODE,
				(tostring(jsonDecode.errorCode))
			)
		local v6 = {
			status = "credentialError",
			errorCode = tostring(jsonDecode.errorCode),
			errorMsg = 0,
			errorName = 0,
			cancelled = 0
		}
		local v7 = if type(jsonDecode.errorMsg) == "string" then jsonDecode.errorMsg else nil
		v6.errorMsg = v7
		v6.errorName = v5
		v6.cancelled = v5 == "CANCELLATION_ERROR"
		return v6
	end
end

return function(data)
	local credentialsProtocol = data.credentialsProtocol or CredentialsProtocol.CredentialsProtocol.default
	local platform = data.platform or UserInputService:GetPlatform()

	return Promise.new(function(callback)
		local function settle(p2)
			callback(p2)
		end

		local success, result, v5 = pcall(function()
			return data.startAuthentication():await()
		end)

		if not success then
			callback({ status = "startFailed" })
		elseif result then
			local sessionId = if typeof(v5) == "table" then v5.sessionId else nil

			if typeof(sessionId) ~= "string" or sessionId == "" then
				callback({ status = "startFailed" })
				return
			end

			local success2, result2 = pcall(function()
				local jsonDecode = HttpService:JSONDecode(v5.authenticationOptions)
				local timeout = tonumber(jsonDecode.publicKey.timeout)
				local v6 = if timeout then timeout / 1000 else CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT
				jsonDecode.keyType = "platform"
				jsonDecode.deviceBoundOnly = data.deviceBoundOnly

				if platform ~= Enum.Platform.Android then
					local publicKey = jsonDecode.publicKey
					publicKey.challenge = Base64.FromUrlSafeBase64(publicKey.challenge)

					if publicKey.allowCredentials then
						for i, allowCredential in ipairs(publicKey.allowCredentials) do
							allowCredential.id = Base64.FromUrlSafeBase64(allowCredential.id)
						end
					end
				end

				local v7, v8 = credentialsProtocol:getCredentials(
					credentialsProtocol.CredentialsTypes.FIDO2,
					HttpService:JSONEncode(jsonDecode),
					v6
				):await()

				if not v7 then
					callback({ status = "failed", error = v8 })

					return
				end

				callback(parseCredentialsResult(sessionId, v8))
			end)

			if not success2 then
				callback({ status = "failed", error = result2 })
			end
		else
			local v6 = if typeof(v5) == "table" then v5.errorCode else nil
			callback({ status = "startFailed", errorCode = v6 })
		end
	end)
end
