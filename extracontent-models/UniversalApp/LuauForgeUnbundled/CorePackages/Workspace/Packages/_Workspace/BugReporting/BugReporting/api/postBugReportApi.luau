local mutedError = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Loggers").mutedError
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Promise")
local t = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/t")
local tutils = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/tutils")
local Http = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Http")
local url = Http.Url
local statusCodes = Http.StatusCodes
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/UrlBuilder").UrlBuilder
local isInAppFeedbackAbuseReportEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/isInAppFeedbackAbuseReportEnabled")
local formatBugReportContent = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/api/formatBugReportContent")
local SharedConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/SharedConstants")
local bugReporterErrorType = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterTypes").BugReporterErrorType

local defineFastInt = game:DefineFastInt("InAppBugReporterMaxTitleLength", 100)
local fFlagInAppBugReporterReportMenuEntry = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SharedFlags").FFlagInAppBugReporterReportMenuEntry

local interface = t.interface({
	manufacturer = t.string,
	deviceName = t.string,
	baseOs = t.string,
	systemVersion = t.string,
	appVersion = t.string,
	networkType = t.string
})

local strictInterface = t.strictInterface({
	screen = t.string,
	locale = t.string,
	clientChannel = t.string,
	coreScriptVersion = t.string
})

local strictInterface2 = t.strictInterface({
	userId = t.number,
	userDisplayName = t.string,
	screenshotId = t.string,
	description = t.string,
	logUrl = t.string,
	systemInfo = interface,
	additionalInfo = strictInterface
})

local interface2 = t.interface({
	responseBody = t.strictInterface({
		issue = t.interface({ id = t.string })
	}),
	responseCode = t.number
})

local v5 = urlBuilder.new({ base = url.APIS_URL, path = "feedback/v1/issues" })

return function(callback, p2)
	local v6, v7 = strictInterface2(p2)

	if not (_G.__TEST_SUITE_PACKAGE__ or _G.__TESTEZ_RUNNING_TEST__ or v6) then
		mutedError(v7)
	end

	local v9 = formatBugReportContent(p2, defineFastInt)

	local v11 = if fFlagInAppBugReporterReportMenuEntry and isInAppFeedbackAbuseReportEnabled() then SharedConstants.WASM_ISSUE_CHANNEL else SharedConstants.ISSUE_CHANNEL
	local v10 = {
		channel = v11,
		title = v9.title,
		description = v9.description,
		attachmentUniformResourceNames = fFlagInAppBugReporterReportMenuEntry and p2.screenshotId == "" and {} or { `{module7.SCREENSHOT_URN_PREFIX}:{p2.screenshotId}` }
	}

	return callback(v5(), "POST", { postBody = v10 }):andThen(function(p3)
		if p3.responseCode ~= statusCodes.OK then
			return Promise.reject({
				type = bugReporterErrorType.UnexpectedResponseCode,
				message = `Unexpected response code: {p3.responseCode}`
			})
		end

		local v12, v13 = interface2(p3)

		if v12 then
			return Promise.resolve(p3.responseBody)
		end

		return Promise.reject({
			type = bugReporterErrorType.UnexpectedResponseBody,
			message = `Unexpected response body: {v13} \n{module3.toString(p3.responseBody)}`
		})
	end, function(p3)
		return Promise.reject({
			type = bugReporterErrorType.FailedToUploadBugReport,
			message = `Request failure {p3.StatusCode} {p3.StatusMessage}`
		})
	end)
end
