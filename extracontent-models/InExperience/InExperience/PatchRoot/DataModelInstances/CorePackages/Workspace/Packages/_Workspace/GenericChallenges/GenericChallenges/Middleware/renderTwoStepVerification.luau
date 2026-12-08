local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ChallengeType = require(GenericChallenges.Types.ChallengeType)
require(GenericChallenges.Types.TwoStepVerificationActionType)
local RenderChallenge = require(script.Parent.RenderChallenge)

return function(data)
	local callbacks = data.callbacks
	local onLoadFailed = callbacks.onLoadFailed or callbacks.onInvalidated
	local renderChallenge = data.renderChallenge or RenderChallenge

	local flag = false
	local function settleOnce(): boolean -- 4 equivalent calls inferred from this helper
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
			OnChallengeCompleted = function(p)
				if not settleOnce() then -- inferred equivalent call
					return
				end

				local data2

				if typeof(p) == "table" then
					data2 = p.data
				end

				local verificationToken

				if typeof(data2) == "table" then
					verificationToken = data2.verificationToken
				end

				if typeof(verificationToken) == "string" and verificationToken ~= "" then
					callbacks.onVerified(verificationToken, data2.rememberDevice == true)
				else
					callbacks.onInvalidated()
				end
			end,
			OnChallengeAbandoned = function()
				if settleOnce() then -- inferred equivalent call
					callbacks.onAbandoned()
				end
			end,
			OnChallengeInvalidated = function(_)
				if settleOnce() then -- inferred equivalent call
					callbacks.onInvalidated()
				end
			end,
			OnChallengeLoadFailed = function(_)
				if settleOnce() then -- inferred equivalent call
					onLoadFailed()
				end
			end
		}
	})
end
