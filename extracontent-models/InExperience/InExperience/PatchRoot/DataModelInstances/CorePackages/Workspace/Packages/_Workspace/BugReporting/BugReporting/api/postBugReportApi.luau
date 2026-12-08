local parent = script:FindFirstAncestor("BugReporting").Parent

local Loggers = require(parent.Loggers)
local mutedError = Loggers.mutedError
local Promise = require(parent.Promise)
local t = require(parent.t)
local tutils = require(parent.tutils)
local Http = require(parent.Http)
local Url = Http.Url
local StatusCodes = Http.StatusCodes
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local isInAppFeedbackAbuseReportEnabled = require(script.Parent.Parent.isInAppFeedbackAbuseReportEnabled)
local formatBugReportContent = require(script.Parent.formatBugReportContent)
local SharedConstants = require(script.Parent.Parent.SharedConstants)
local BugReporterTypes = require(script.Parent.Parent.BugReporterTypes)
local BugReporterErrorType = BugReporterTypes.BugReporterErrorType

local defineFastInt = game:DefineFastInt("InAppBugReporterMaxTitleLength", 100)
local SharedFlags = require(parent.SharedFlags)
local FFlagInAppBugReporterReportMenuEntry = SharedFlags.FFlagInAppBugReporterReportMenuEntry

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

local v = urlBuilder.new({ base = Url.APIS_URL, path = "feedback/v1/issues" })

return function(callback, p)
	local v2, v3 = strictInterface2(p)

	if not (_G.__TEST_SUITE_PACKAGE__ or _G.__TESTEZ_RUNNING_TEST__ or v2) then
		mutedError(v3)
	end

	local v4 = formatBugReportContent(p, defineFastInt)
	local channel

	if FFlagInAppBugReporterReportMenuEntry and isInAppFeedbackAbuseReportEnabled() then
		channel = SharedConstants.WASM_ISSUE_CHANNEL
	else
		channel = SharedConstants.ISSUE_CHANNEL
	end

	local postBody = {
		channel = channel,
		title = v4.title,
		description = v4.description,
		attachmentUniformResourceNames = FFlagInAppBugReporterReportMenuEntry and p.screenshotId == "" and {} or { `{SharedConstants.SCREENSHOT_URN_PREFIX}:{p.screenshotId}` }
	}

	return callback(v(), "POST", { postBody = postBody }):andThen(function(p2)
		if p2.responseCode ~= StatusCodes.OK then
			return Promise.reject({
				type = BugReporterErrorType.UnexpectedResponseCode,
				message = `Unexpected response code: {p2.responseCode}`
			})
		end

		local v5, v6 = interface2(p2)

		if v5 then
			return Promise.resolve(p2.responseBody)
		end

		return Promise.reject({
			type = BugReporterErrorType.UnexpectedResponseBody,
			message = `Unexpected response body: {v6} \n{tutils.toString(p2.responseBody)}`
		})
	end, function(p2)
		return Promise.reject({
			type = BugReporterErrorType.FailedToUploadBugReport,
			message = `Request failure {p2.StatusCode} {p2.StatusMessage}`
		})
	end)
end
