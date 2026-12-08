local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local UniversalAppPolicy = require(parent.UniversalAppPolicy)

local FStringAppChatReactionsIxpLayer = require(AppChat.Flags.FStringAppChatReactionsIxpLayer)

local function logReactionsIxpExposure(object, callback)
	if not (callback or UniversalAppPolicy.getAppFeaturePolicies)().getPartyChatReactionsEligible() then
		return
	end

	if object == nil then
		if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
			return
		end

		object = game:GetService("IXPService")
	end

	pcall(function()
		object:LogFlagLinkedUserLayerExposure(FStringAppChatReactionsIxpLayer)
	end)
end

return logReactionsIxpExposure
