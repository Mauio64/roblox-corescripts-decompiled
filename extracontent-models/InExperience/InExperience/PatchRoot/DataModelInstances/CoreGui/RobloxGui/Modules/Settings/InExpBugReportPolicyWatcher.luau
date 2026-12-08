local CorePackages = game:GetService("CorePackages")

local Signals = require(CorePackages.Packages.Signals)
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local GetAppPolicyStore = UniversalAppPolicy.GetAppPolicyStore

return {
	disposer = Signals.createEffect(function(p)
		if GetAppPolicyStore(false).getAppPolicy(p).getEnableInAppFeedbackAbuseReport() then
			local success, inExpBugReport = pcall(require, script.Parent.InExpBugReport)

			if not success then
				warn("Failure to Start CoreScript module InExpBugReport.\n" .. inExpBugReport)
			end
		end
	end)
}
