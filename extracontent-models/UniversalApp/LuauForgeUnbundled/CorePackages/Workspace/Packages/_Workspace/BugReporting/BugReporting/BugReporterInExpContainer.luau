local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Dash")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/React")
local screenshotManager = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/TnSScreenshot").ScreenshotManager
local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/AppCommonLib")
local reportDeviceLogs = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/LogReporting").reportDeviceLogs
local mutedError = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Loggers").mutedError
local BugReporterInExpBackdrop = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterInExpBackdrop")
local BugReporterModalContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterModalContainer")
local bugReporterCounterName = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterTypes").BugReporterCounterName
local postBugReportApi = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/api/postBugReportApi")
local SharedConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/SharedConstants")

local dependencies = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/dependencies")

local guiService = dependencies.guiService
local runService = dependencies.runService
local userInputService = dependencies.userInputService

local function isVoiceEnabled(object, p2)
	local success, result = pcall(function()
		if p2 then
			return object:IsVoiceEnabledForUserIdAsync(p2)
		end

		return false
	end)

	return success and result
end

local function safeReportDeviceLogs(p2, p3, p4, p5)
	local success, result = pcall(function()
		return reportDeviceLogs(p2, p3, p4, p5).url
	end)

	if not success then
		mutedError(`Failed to report device logs: {result}`)
	end

	return success and result or ""
end

local function BugReporterInExpContainer(p2)
	local state, setState = React.useState(nil)

	local onClose = p2.onClose

	React.useEffect(function()
		local logger = dependencies.makeLogger(dependencies.loggingProtocol, "reportMenu")
		local signal = AppCommonLib.Signal.new()
		local flag = true

		logger.reportCounter(bugReporterCounterName.ReportInitiated)

		if not screenshotManager:TakeScreenshotWithCallback(function(p3)
			logger.reportCounter(bugReporterCounterName.ScreenshotUploaded, {
				screenshotRemoteId = p3
			})
			signal:fire(p3)
		end, function(p3)
			logger.reportCounter(bugReporterCounterName.ScreenshotCaptured, {
				screenshotLocalId = p3
			})

			if flag then
				setState({
					logger = logger,
					screenshotLocalId = p3,
					onScreenshotUploaded = signal
				})
			end
		end, SharedConstants.SCREENSHOT_BUCKET) then
			onClose()
		end

		return function()
			flag = false
		end
	end, {})

	local onReportComplete = p2.onReportComplete
	local v5 = React.useCallback(function(data, p3)
		local localPlayer = dependencies.localPlayer
		local userId = localPlayer and localPlayer.UserId or 0
		local displayName = localPlayer and localPlayer.DisplayName or ""

		local logReporterService = dependencies.logReporterService

		local placeId = dependencies.getPlaceId()
		local voiceChatService = dependencies.voiceChatService
		local success, result = pcall(function()
			if userId then
				return voiceChatService:IsVoiceEnabledForUserIdAsync(userId)
			end

			return false
		end)

		local v6 = success and result

		local success2, result2 = pcall(function()
			return reportDeviceLogs(logReporterService, userId, placeId, v6).url
		end)

		if not success2 then
			mutedError(`Failed to report device logs: {result2}`)
		end

		data.reportCounter(bugReporterCounterName.ReportSubmitted)
		data.reportMilestone(bugReporterCounterName.ReportSubmitted, {
			screen = p3.additionalInfo.screen
		})

		postBugReportApi(dependencies.networking, Dash.join(p3, {
			userId = userId,
			userDisplayName = displayName,
			logUrl = success2 and result2 or ""
		})):andThen(function(p4)
			data.reportCounter(bugReporterCounterName.ReportSucceeded)
			data.reportMilestone(bugReporterCounterName.ReportSucceeded, {
				issueId = p4.issue.id
			})
			onReportComplete(true)
		end):catch(function(p4)
			data.reportError(p4.type, {
				screen = p3.additionalInfo.screen,
				message = p4.message
			})

			onReportComplete(false)
		end)
	end, { onReportComplete })

	if state == nil then
		return nil
	end

	return React.createElement(BugReporterInExpBackdrop, nil, {
		Modal = React.createElement(BugReporterModalContainer, {
			guiService = guiService,
			runService = runService,
			userInputService = userInputService,
			systemInfoProtocol = dependencies.systemInfoProtocol,
			screenshotLocalId = state.screenshotLocalId,
			onScreenshotUploaded = state.onScreenshotUploaded,
			onSubmitBugReport = v5,
			logger = state.logger,
			onDismiss = onClose,
			screen = "InExperienceReportMenu"
		})
	})
end

return BugReporterInExpContainer
