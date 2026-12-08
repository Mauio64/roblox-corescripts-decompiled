local parent = script:FindFirstAncestor("BugReporting").Parent

local Dash = require(parent.Dash)
local React = require(parent.React)
local TnSScreenshot = require(parent.TnSScreenshot)
local ScreenshotManager = TnSScreenshot.ScreenshotManager
local AppCommonLib = require(parent.AppCommonLib)
local LogReporting = require(parent.LogReporting)
local reportDeviceLogs = LogReporting.reportDeviceLogs
local Loggers = require(parent.Loggers)
local mutedError = Loggers.mutedError
local BugReporterInExpBackdrop = require(script.Parent.BugReporterInExpBackdrop)
local BugReporterModalContainer = require(script.Parent.BugReporterModalContainer)
local BugReporterTypes = require(script.Parent.BugReporterTypes)
local BugReporterCounterName = BugReporterTypes.BugReporterCounterName
local postBugReportApi = require(script.Parent.api.postBugReportApi)
local SharedConstants = require(script.Parent.SharedConstants)

local dependencies = require(script.Parent.dependencies)

local guiService = dependencies.guiService
local runService = dependencies.runService
local userInputService = dependencies.userInputService

local function isVoiceEnabled(voiceChatService, userId: number) -- 1 equivalent call inferred from this helper
	local success, result = pcall(function()
		if userId then
			return voiceChatService:IsVoiceEnabledForUserIdAsync(userId)
		end

		return false
	end)

	return success and result
end

local function safeReportDeviceLogs(p, p2: number, p3: number, flag: boolean)
	local success, result = pcall(function()
		return reportDeviceLogs(p, p2, p3, flag).url
	end)

	if not success then
		mutedError(`Failed to report device logs: {result}`)
	end

	return success and result or ""
end

local function BugReporterInExpContainer(p)
	local state, setState = React.useState(nil)

	local onClose = p.onClose

	React.useEffect(function()
		local logger = dependencies.makeLogger(dependencies.loggingProtocol, "reportMenu")
		local signal = AppCommonLib.Signal.new()
		local flag = true

		logger.reportCounter(BugReporterCounterName.ReportInitiated)

		if not ScreenshotManager:TakeScreenshotWithCallback(function(screenshotRemoteId: string)
			logger.reportCounter(BugReporterCounterName.ScreenshotUploaded, {
				screenshotRemoteId = screenshotRemoteId
			})
			signal:fire(screenshotRemoteId)
		end, function(screenshotLocalId: string)
			logger.reportCounter(BugReporterCounterName.ScreenshotCaptured, {
				screenshotLocalId = screenshotLocalId
			})

			if flag then
				setState({
					logger = logger,
					screenshotLocalId = screenshotLocalId,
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

	local onReportComplete = p.onReportComplete
	local onSubmitBugReport = React.useCallback(function(data, p2)
		local localPlayer = dependencies.localPlayer
		local userId = localPlayer and localPlayer.UserId or 0
		local displayName = localPlayer and localPlayer.DisplayName or ""

		local logReporterService = dependencies.logReporterService

		local placeId = dependencies.getPlaceId()
		local voiceEnabled = isVoiceEnabled(dependencies.voiceChatService, userId) -- inferred equivalent call
		local success, result = pcall(function()
			return reportDeviceLogs(logReporterService, userId, placeId, voiceEnabled).url
		end)

		if not success then
			mutedError(`Failed to report device logs: {result}`)
		end

		data.reportCounter(BugReporterCounterName.ReportSubmitted)
		data.reportMilestone(BugReporterCounterName.ReportSubmitted, {
			screen = p2.additionalInfo.screen
		})

		postBugReportApi(dependencies.networking, Dash.join(p2, {
			userId = userId,
			userDisplayName = displayName,
			logUrl = success and result or ""
		})):andThen(function(p3)
			data.reportCounter(BugReporterCounterName.ReportSucceeded)
			data.reportMilestone(BugReporterCounterName.ReportSucceeded, { issueId = p3.issue.id })
			onReportComplete(true)
		end):catch(function(p3)
			data.reportError(p3.type, { screen = p2.additionalInfo.screen, message = p3.message })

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
			onSubmitBugReport = onSubmitBugReport,
			logger = state.logger,
			onDismiss = onClose,
			screen = "InExperienceReportMenu"
		})
	})
end

return BugReporterInExpContainer
