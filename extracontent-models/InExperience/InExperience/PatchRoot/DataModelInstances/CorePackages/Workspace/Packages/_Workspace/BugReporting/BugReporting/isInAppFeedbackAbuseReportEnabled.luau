local parent = script:FindFirstAncestor("BugReporting").Parent

local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies

local function isInAppFeedbackAbuseReportEnabled()
	return getAppFeaturePolicies().getEnableInAppFeedbackAbuseReport()
end

return isInAppFeedbackAbuseReportEnabled
