local ChallengeType = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Types/ChallengeType")
require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Types/TwoStepVerificationActionType")
local RenderChallenge = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericChallenges/GenericChallenges/Middleware/RenderChallenge")

return function(data)
	local callbacks = data.callbacks
	local onLoadFailed = callbacks.onLoadFailed or callbacks.onInvalidated
	local renderChallenge = data.renderChallenge or RenderChallenge

	local flag = false
	local function settleOnce(): boolean
		if flag then
			return false
		end

		flag = true
		return true
	end

	renderChallenge({
		title = data.title or "Authentication.Login.Label.TwoStepVerification",
		challengeType = ChallengeType.TwoStepVerification,
		challengeParameters = {
			actionType = data.actionType,
			challengeId = data.challengeId,
			userId = tostring(data.userId),
			allowRememberDevice = data.allowRememberDevice == true,
			clientSupports2svRecovery = data.clientSupports2svRecovery == true
		},
		callbacks = {
			OnChallengeCompleted = function(p2)
				local v5

				if flag then
					v5 = false
				else
					flag = true
					v5 = true
				end

				if not v5 then
					return
				end

				local data2 = if typeof(p2) == "table" then p2.data else nil
				local verificationToken = if typeof(data2) == "table" then data2.verificationToken else nil

				if typeof(verificationToken) == "string" and verificationToken ~= "" then
					callbacks.onVerified(verificationToken, data2.rememberDevice == true)
				else
					callbacks.onInvalidated()
				end
			end,
			OnChallengeAbandoned = function()
				local flag2

				if flag then
					flag2 = false
				else
					flag = true
					flag2 = true
				end

				if flag2 then
					callbacks.onAbandoned()
				end
			end,
			OnChallengeInvalidated = function(p2)
				local flag2

				if flag then
					flag2 = false
				else
					flag = true
					flag2 = true
				end

				if flag2 then
					callbacks.onInvalidated()
				end
			end,
			OnChallengeLoadFailed = function(p2)
				local flag2

				if flag then
					flag2 = false
				else
					flag = true
					flag2 = true
				end

				if flag2 then
					onLoadFailed()
				end
			end
		}
	})
end
