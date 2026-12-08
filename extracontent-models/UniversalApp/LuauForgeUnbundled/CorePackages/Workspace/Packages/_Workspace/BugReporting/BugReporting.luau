local module = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterEventReceiver")
local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterModalContainer")
require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterTypes")

local fFlagInAppBugReporterReportMenuEntry = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SharedFlags").FFlagInAppBugReporterReportMenuEntry

local v6 = if fFlagInAppBugReporterReportMenuEntry then require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterInExpApp") else nil

local v7 = if fFlagInAppBugReporterReportMenuEntry then require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/Stores/GetInExpBugReportStore") else nil
return {
	BugReporterEventReceiver = module,
	BugReporterInExpApp = v6,
	GetInExpBugReportStore = v7,
	isInAppFeedbackAbuseReportEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/isInAppFeedbackAbuseReportEnabled"),
	BugReporterModalContainer = module2
}
