local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UniversalAppPolicy")

local FStringAppChatReactionsIxpLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FStringAppChatReactionsIxpLayer")

local function logReactionsIxpExposure(object, p2)
	if not (p2 or UniversalAppPolicy.getAppFeaturePolicies)().getPartyChatReactionsEligible() then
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
