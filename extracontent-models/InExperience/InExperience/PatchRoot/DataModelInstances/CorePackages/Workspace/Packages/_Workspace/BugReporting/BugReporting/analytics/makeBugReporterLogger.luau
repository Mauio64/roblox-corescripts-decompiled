local parent = script:FindFirstAncestor("BugReporting").Parent

local Dash = require(parent.Dash)
local Loggers = require(parent.Loggers)
local mutedError = Loggers.mutedError
local LoggingProtocol = require(parent.LoggingProtocol)
local tutils = require(parent.tutils)
require(script.Parent.Parent.BugReporterTypes)

local defineFastInt = game:DefineFastInt("BugReporterMilestoneHundredthsPercent", 0)
local defineFastInt2 = game:DefineFastInt("BugReporterErrorHundredthsPercent", 0)

local v = {
	eventName = "BugReporter_MilestoneDetails",
	backends = { LoggingProtocol.TelemetryBackends.Points, LoggingProtocol.TelemetryBackends.EventIngest },
	throttlingPercentage = defineFastInt,
	lastUpdated = { 25, 2, 18 },
	description = "Milestone events related to in-app bug reporting",
	links = ""
}

local v2 = {
	eventName = "BugReporter_ErrorDetails",
	backends = { LoggingProtocol.TelemetryBackends.Points, LoggingProtocol.TelemetryBackends.EventIngest },
	throttlingPercentage = defineFastInt2,
	lastUpdated = { 25, 2, 18 },
	description = "Error details related to in-app bug reporting",
	links = ""
}

local v3 = {
	eventName = "BugReporter_ErrorCounter",
	backends = { LoggingProtocol.TelemetryBackends.Counter },
	throttlingPercentage = 0,
	lastUpdated = { 25, 2, 18 },
	description = "Error related to in-app bug reporting"
}

local v4 = {
	ReportInitiated = {
		eventName = "BugReporter_Counter_ReportInitiated",
		backends = { LoggingProtocol.TelemetryBackends.Counter },
		throttlingPercentage = 0,
		lastUpdated = { 25, 2, 18 },
		description = "Counter tracking when the in-app bug reporting flow has be initiated"
	},
	ReportOpened = {
		eventName = "BugReporter_Counter_ReportOpened",
		backends = { LoggingProtocol.TelemetryBackends.Counter },
		throttlingPercentage = 0,
		lastUpdated = { 25, 2, 18 },
		description = "Counter tracking when the in-app bug reporting UI has opened"
	},
	ReportSubmitted = {
		eventName = "BugReporter_Counter_ReportSubmitted",
		backends = { LoggingProtocol.TelemetryBackends.Counter },
		throttlingPercentage = 0,
		lastUpdated = { 25, 2, 18 },
		description = "Counter tracking when a in-app bug report has been submitted"
	},
	ReportSucceeded = {
		eventName = "BugReporter_Counter_ReportSucceeded",
		backends = { LoggingProtocol.TelemetryBackends.Counter },
		throttlingPercentage = 0,
		lastUpdated = { 25, 2, 18 },
		description = "Counter tracking when a in-app bug report has been sent successfully"
	},
	ReportAbandoned = {
		eventName = "BugReporter_Counter_ReportAbandoned",
		backends = { LoggingProtocol.TelemetryBackends.Counter },
		throttlingPercentage = 0,
		lastUpdated = { 25, 2, 18 },
		description = "Counter tracking when the in-app bug report flow has been abandoned before completion"
	},
	ScreenshotCaptured = {
		eventName = "BugReporter_Counter_ScreenshotCaptured",
		backends = { LoggingProtocol.TelemetryBackends.Counter },
		throttlingPercentage = 0,
		lastUpdated = { 25, 2, 18 },
		description = "Counter tracking when a screenshot has been captured for an in-app bug report"
	},
	ScreenshotUploaded = {
		eventName = "BugReporter_Counter_ScreenshotUploaded",
		backends = { LoggingProtocol.TelemetryBackends.Counter },
		throttlingPercentage = 0,
		lastUpdated = { 25, 2, 18 },
		description = "Counter tracking when a screenshot has been uploaded for an in-app bug report"
	}
}

local function makeBugReporterLogger(object, trigger)
	assert(object, "loggingProtocol must exist")
	assert(trigger, "trigger must exist")

	return {
		reportError = function(errorType, options)
			object:logRobloxTelemetryCounter(v3, 1, { errorType = errorType, trigger = trigger })

			object:logRobloxTelemetryEvent(
				v2,
				{ "addOSInfo", "addSessionId", "addSessionInfo" },
				Dash.assign({ errorType = errorType, trigger = trigger }, options or {})
			)

			if not (_G.__TEST_SUITE_PACKAGE__ or _G.__TESTEZ_RUNNING_TEST__) then
				warn(`Bug reporter ui error: {trigger} {errorType}\n{tutils.toString(options)}`)
			end
		end,
		reportMilestone = function(milestone, options)
			object:logRobloxTelemetryEvent(
				v,
				{ "addOSInfo", "addSessionId", "addSessionInfo" },
				Dash.assign({ trigger = trigger, milestone = milestone }, options or {})
			)
		end,
		reportCounter = function(p, options)
			local v5 = v4[p]

			if v5 == nil then
				mutedError(`Bug reporter logging error: No counter config found for {p}`)
			else
				object:logRobloxTelemetryCounter(v5, 1, Dash.assign({ trigger = trigger }, options or {}))
			end
		end
	}
end

return makeBugReporterLogger
