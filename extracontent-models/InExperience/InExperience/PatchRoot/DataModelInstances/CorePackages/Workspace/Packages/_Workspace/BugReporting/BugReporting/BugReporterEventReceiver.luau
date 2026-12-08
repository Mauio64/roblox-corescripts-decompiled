local parent = script:FindFirstAncestor("BugReporting").Parent

local Dash = require(parent.Dash)
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RoactAppExperiment = require(parent.RoactAppExperiment)
local useUserExperiment = RoactAppExperiment.useUserExperiment
local ExperimentLayers = require(parent.ExperimentLayers)
local AppUserLayers = ExperimentLayers.AppUserLayers
local RobloxAppEnums = require(parent.RobloxAppEnums)
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local CentralOverlay = require(parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local TnSScreenshot = require(parent.TnSScreenshot)
local ScreenshotManager = TnSScreenshot.ScreenshotManager
local AppCommonLib = require(parent.AppCommonLib)
local Signal = AppCommonLib.Signal
require(parent.SystemInfoProtocol)
local ToastRodux = require(parent.ToastRodux)
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local LogReporting = require(parent.LogReporting)
local reportDeviceLogs = LogReporting.reportDeviceLogs
local Loggers = require(parent.Loggers)
local mutedError = Loggers.mutedError
local BugReporterTypes = require(script.Parent.BugReporterTypes)
local BugReporterCounterName = BugReporterTypes.BugReporterCounterName
local postBugReportApi = require(script.Parent.api.postBugReportApi)
local SharedConstants = require(script.Parent.SharedConstants)

local dependencies = require(script.Parent.dependencies)
local bugReporterService = dependencies.bugReporterService
local guiService = dependencies.guiService
local loggingProtocol = dependencies.loggingProtocol
local logReporterService = dependencies.logReporterService
local runService = dependencies.runService
local userInputService = dependencies.userInputService
local voiceChatService = dependencies.voiceChatService
local systemInfoProtocol = dependencies.systemInfoProtocol
local localPlayer = dependencies.localPlayer
local getPlaceId = dependencies.getPlaceId
local makeLogger = dependencies.makeLogger
local networking = dependencies.networking

local defineFastFlag = game:DefineFastFlag("InAppBugReporterIxpEnabled", false)
local defineFastFlag2 = game:DefineFastFlag("InAppBugReporterIxpBypass", false)

local function isVoiceEnabled(voiceChatService2, userId: number) -- 1 equivalent call inferred from this helper
	local success, result = pcall(function()
		if userId then
			return voiceChatService2:IsVoiceEnabledForUserIdAsync(userId)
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

local function BugReporterEventReceiver()
	local v = useDispatch()
	local placeId = getPlaceId()
	local v2 = nil

	if defineFastFlag2 then
		v2 = true
	elseif defineFastFlag then
		v2 = useUserExperiment({ AppUserLayers.ConsumerPlatformsBugReporting }, function(p)
			return (p[AppUserLayers.ConsumerPlatformsBugReporting] or {}).inAppBugReportingEnabled or nil
		end)
	end

	local v3 = v2 and bugReporterService and bugReporterService:IsAvailable()

	local onSubmitBugReport = React.useCallback(function(data, p)
		local userId = localPlayer and localPlayer.UserId or 0
		local displayName = localPlayer and localPlayer.DisplayName or ""
		local voiceEnabled = isVoiceEnabled(voiceChatService, userId) -- inferred equivalent call
		local v4 = logReporterService
		local v5 = placeId
		local success, result = pcall(function()
			return reportDeviceLogs(v4, userId, v5, voiceEnabled).url
		end)

		if not success then
			mutedError(`Failed to report device logs: {result}`)
		end

		data.reportCounter(BugReporterCounterName.ReportSubmitted)
		data.reportMilestone(BugReporterCounterName.ReportSubmitted, {
			screen = p.additionalInfo.screen
		})

		postBugReportApi(networking, Dash.join(p, {
			userId = userId,
			userDisplayName = displayName,
			logUrl = success and result or ""
		})):andThen(function(p2)
			data.reportCounter(BugReporterCounterName.ReportSucceeded)
			data.reportMilestone(BugReporterCounterName.ReportSucceeded, { issueId = p2.issue.id })

			v(SetCurrentToastMessage({
				toastMessage = "Feature.InAppBugReporting.Message.ToastSuccess"
			}))
		end):catch(function(p2)
			data.reportError(p2.type, { screen = p.additionalInfo.screen, message = p2.message })

			v(SetCurrentToastMessage({
				toastMessage = "Feature.InAppBugReporting.Message.ToastFailure"
			}))
		end)
	end, { v, placeId })

	React.useEffect(function()
		local bugReportRequestedConnection

		if v3 and bugReporterService then
			bugReportRequestedConnection = bugReporterService.BugReportRequested:Connect(function(p: string)
				local logger = makeLogger(loggingProtocol, p)
				local onScreenshotUploaded = Signal.new()

				logger.reportCounter(BugReporterCounterName.ReportInitiated)

				ScreenshotManager:TakeScreenshotWithCallback(function(screenshotRemoteId: string)
					logger.reportCounter(BugReporterCounterName.ScreenshotUploaded, {
						screenshotRemoteId = screenshotRemoteId
					})
					onScreenshotUploaded:fire(screenshotRemoteId)
				end, function(screenshotLocalId: string)
					logger.reportCounter(BugReporterCounterName.ScreenshotCaptured, {
						screenshotLocalId = screenshotLocalId
					})
					v(SetCentralOverlay(CentralOverlayType.BugReporter, {
						guiService = guiService,
						runService = runService,
						userInputService = userInputService,
						systemInfoProtocol = systemInfoProtocol,
						screenshotLocalId = screenshotLocalId,
						onScreenshotUploaded = onScreenshotUploaded,
						onSubmitBugReport = onSubmitBugReport,
						logger = logger
					}))
				end, SharedConstants.SCREENSHOT_BUCKET)
			end)
		else
			bugReportRequestedConnection = nil
		end

		return function()
			if bugReportRequestedConnection then
				bugReportRequestedConnection:Disconnect()
			end
		end
	end, { v, v3, onSubmitBugReport })
end

return React.memo(BugReporterEventReceiver)
