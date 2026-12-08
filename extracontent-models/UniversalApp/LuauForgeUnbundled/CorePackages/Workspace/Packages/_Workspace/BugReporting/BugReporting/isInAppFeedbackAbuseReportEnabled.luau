local getAppFeaturePolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/UniversalAppPolicy").getAppFeaturePolicies

local function isInAppFeedbackAbuseReportEnabled()
	return getAppFeaturePolicies().getEnableInAppFeedbackAbuseReport()
end

return isInAppFeedbackAbuseReportEnabled
