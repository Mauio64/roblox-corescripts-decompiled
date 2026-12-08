local BugReporterEventReceiver = require(script.BugReporterEventReceiver)
local BugReporterModalContainer = require(script.BugReporterModalContainer)
require(script.BugReporterTypes)

local SharedFlags = require(script.Parent.SharedFlags)
local FFlagInAppBugReporterReportMenuEntry = SharedFlags.FFlagInAppBugReporterReportMenuEntry
local bugReporterInExpApp

if FFlagInAppBugReporterReportMenuEntry then
	bugReporterInExpApp = require(script.BugReporterInExpApp)
end

local getInExpBugReportStore

if FFlagInAppBugReporterReportMenuEntry then
	getInExpBugReportStore = require(script.Stores.GetInExpBugReportStore)
end

return {
	BugReporterEventReceiver = BugReporterEventReceiver,
	BugReporterInExpApp = bugReporterInExpApp,
	GetInExpBugReportStore = getInExpBugReportStore,
	isInAppFeedbackAbuseReportEnabled = require(script.isInAppFeedbackAbuseReportEnabled),
	BugReporterModalContainer = BugReporterModalContainer,
	["jest.config"] = script["jest.config"]
}
