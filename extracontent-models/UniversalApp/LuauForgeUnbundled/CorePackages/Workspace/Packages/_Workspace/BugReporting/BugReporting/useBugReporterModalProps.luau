local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Dash")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/AppCommonLib")
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/RoactUtils").Hooks.RoactRodux.useDispatch
local robloxLocaleIdKey = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Localization").RobloxLocaleIdKey
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Localization").Hooks.useLocalization
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Navigation").useNavigation
local getCurrentRouteState = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Navigation").getCurrentRouteState
local useCurrentCamera = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/RobloxAppHooks").useCurrentCamera
local useProperty = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/GuiObjectUtils").useProperty
local systemInfoProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SystemInfoProtocol").SystemInfoProtocol
local infoNames = systemInfoProtocol.InfoNames
local useStyle = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/UIBlox").Core.Style.useStyle
require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterModal")
local bugReporterCounterName = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterTypes").BugReporterCounterName
local SharedConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/SharedConstants")

local fFlagInAppBugReporterReportMenuEntry = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SharedFlags").FFlagInAppBugReporterReportMenuEntry

local v5 = {
	[infoNames.APP_VERSION] = "Feature.InAppBugReporting.Message.AppVersion",
	[infoNames.DEVICE_NAME] = "Feature.InAppBugReporting.Message.DeviceName",
	[infoNames.SYSTEM_VERSION] = "Feature.InAppBugReporting.Message.SystemVersion",
	[SharedConstants.SCREEN_SUMMARY_KEY] = "Feature.InAppBugReporting.Message.Screen"
}

local function validateCommentText(p2, value, p3)
	local v6 = false
	local commmentTooShortError = nil

	if type(value) ~= "string" or value == "" then
		return false, p2.commentEmptyError
	end

	if #value < p3 then
		commmentTooShortError = p2.commmentTooShortError
	end

	return p3 <= #value or v6, commmentTooShortError
end

local function makeDeviceLocalizationKeys(p2, p3)
	return Dash.reduce(SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS, function(p4, p5)
		local v6 = p2[p5] or p3[p5] or `Unknown ({p5})`
		p4[p5] = {
			v5[p5],
			value = v6
		}
		return p4
	end, {})
end

local function formatDeviceSummaryString(p2)
	local mapped = Dash.map(SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS, function(p3)
		return p2[p3]
	end)

	return table.concat(mapped, "\n")
end

local function round(value)
	return (math.floor(value or 0.5))
end

local function useBugReporterModalProps(data)
	local v6 = useNavigation()
	local v7 = useDispatch()
	local tokens = useStyle().Tokens
	local v8 = useCurrentCamera()
	local v9 = React.useMemo(function()
		return Vector2.new(math.floor(v8.ViewportSize.X or 0.5), (math.floor(v8.ViewportSize.Y or 0.5)))
	end, { v8.ViewportSize.X, v8.ViewportSize.Y })

	local state, setState = React.useState("")
	local state2, setState2 = React.useState(true)
	local state3, setState3 = React.useState(0)

	local state4, setState4 = React.useState("")
	local state5, setState5 = React.useState(nil)
	local v10 = #(state4 or "")

	local v11 = React.useMemo(function()
		local guiInset, v12 = data.guiService:GetGuiInset()
		return v12.Y
	end, { data.guiService })
	local v12

	if fFlagInAppBugReporterReportMenuEntry then
		v12 = React.useMemo(function()
			local v13 = data.screen

			if not v13 then
				local currentRouteState = getCurrentRouteState(v6)
				v13 = currentRouteState and currentRouteState.routeName or "Unknown"
			end

			return v13
		end, { v6, data.screen })
	else
		v12 = React.useMemo(function()
			local currentRouteState = getCurrentRouteState(v6)
			return currentRouteState and currentRouteState.routeName or "Unknown"
		end, { v6 })
	end

	local v13 = React.useMemo(function()
		return data.systemInfoProtocol:getSystemInfo(systemInfoProtocol.ALL_INFO_NAMES)
	end, { data.systemInfoProtocol })

	local v14 = useProperty(data.userInputService, "OnScreenKeyboardSize")

	local v15 = React.useMemo(function()
		return makeDeviceLocalizationKeys(v13, { [SharedConstants.SCREEN_SUMMARY_KEY] = v12 })
	end, { v13, v12 })

	local v16 = useLocalization(Dash.assign({
		title = "Feature.InAppBugReporting.Message.Title",
		commentLabel = "Feature.InAppBugReporting.Message.CommentLabel",
		commentPlaceholder = "Feature.InAppBugReporting.Message.CommentPlaceholder",
		commentCharacterCount = {
			"Feature.InAppBugReporting.Message.MinCharacterCount",
			currentCount = v10,
			minCount = data.minCommentLength
		},
		commentEmptyError = "Feature.InAppBugReporting.Message.CommentEmptyError",
		commentTooShortError = {
			"Feature.InAppBugReporting.Message.CommentTooShortError",
			minLength = data.minCommentLength
		},
		screenshotAnnotation = "Feature.InAppBugReporting.Message.ScreenshotAnnotation",
		submit = "CommonUI.Controls.Action.Submit"
	}, v15))
	local mapped = Dash.map(SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS, function(p2)
		return v16[p2]
	end)

	local joined = table.concat(mapped, "\n")

	local v17 = v16[robloxLocaleIdKey]
	local v18 = React.useMemo(function()
		return {
			[SharedConstants.SCREEN_SUMMARY_KEY] = v12,
			locale = v17,
			clientChannel = data.runService:GetRobloxClientChannel(),
			coreScriptVersion = data.runService:GetCoreScriptVersion()
		}
	end, { v12, v17, data.runService })

	local v19 = React.useMemo(function()
		return {
			commentEmptyError = v16.commentEmptyError,
			commmentTooShortError = v16.commmentTooShortError
		}
	end, { v16.commentEmptyError, v16.commmentTooShortError })

	local minCommentLength = data.minCommentLength
	local v20 = false

	if type(state4) == "string" and state4 ~= "" then
		if #state4 < minCommentLength then
			local commmentTooShortError = v19.commmentTooShortError
		end

		v20 = minCommentLength <= #state4 or v20
	else
		local commentEmptyError = v19.commentEmptyError
	end

	local v21 = React.useCallback(function()
		data.logger.reportCounter(bugReporterCounterName.ReportOpened)
		data.logger.reportMilestone(bugReporterCounterName.ReportOpened, {
			screen = v12
		})
	end, { data.logger, v12 })

	local v22 = React.useCallback(function()
		local v23 = v19
		local v24 = state4
		local minCommentLength2 = data.minCommentLength
		local v25 = false
		local v26 = nil

		if type(v24) == "string" and v24 ~= "" then
			if #v24 < minCommentLength2 then
				v26 = v23.commmentTooShortError
			end

			v25 = minCommentLength2 <= #v24 or false
		else
			v26 = v23.commentEmptyError
		end

		if v25 then
			data.onSubmitBugReport(data.logger, {
				screenshotId = fFlagInAppBugReporterReportMenuEntry and not state2 and "" or state,
				description = state4,
				systemInfo = v13,
				additionalInfo = v18
			})

			setState5(nil)

			if fFlagInAppBugReporterReportMenuEntry and data.onDismiss then
				data.onDismiss()
			elseif data.closeCentralOverlayThunk then
				v7(data.closeCentralOverlayThunk())
			end
		else
			setState5(v26)
		end
	end, {
		v7,
		v19,
		state,
		state2,
		state4,
		v13,
		v18,
		data.minCommentLength,
		data.closeCentralOverlayThunk,
		data.onDismiss,
		data.onSubmitBugReport,
		data.logger
	})

	local v23 = React.useCallback(function()
		data.logger.reportCounter(bugReporterCounterName.ReportAbandoned)
		data.logger.reportMilestone(bugReporterCounterName.ReportAbandoned, {
			screen = v12
		})

		if fFlagInAppBugReporterReportMenuEntry and data.onDismiss then
			data.onDismiss()
		elseif data.closeCentralOverlayThunk then
			v7(data.closeCentralOverlayThunk())
		end
	end, { v7, data.closeCentralOverlayThunk, data.onDismiss, data.logger, v12 })

	local v24 = React.useCallback(function(p2)
		setState4(p2.Text)
	end, {})

	local v25 = React.useCallback(function(p2)
		setState3(p2.AbsoluteContentSize.Y)
	end, {})

	React.useEffect(function()
		local onScreenshotUploadedConnection = data.onScreenshotUploaded:connect(function(p2)
			setState(p2)
		end)

		return function()
			onScreenshotUploadedConnection:disconnect()
		end
	end, { data.onScreenshotUploaded })

	local v26 = React.useMemo(function()
		return {
			screenSize = v9,
			bottomInset = v11,
			systemInfo = v13,
			localizedDeviceSummary = joined,
			screenshotContentId = data.screenshotLocalId,
			isScreenshotIncluded = state2,
			onScreenshotIncludedChange = setState2,
			onScreenKeyboardSize = v14,
			scrollContentHeight = state3,
			onListLayoutSizeChange = v25,
			commentText = state4,
			commentErrorMessage = state5,
			onCommentTextChange = v24,
			canSubmit = v20,
			onSubmit = v22,
			onLoad = v21,
			onClose = v23
		}
	end, {
		v9,
		v11,
		v13,
		joined,
		data.screenshotLocalId,
		state2,
		v14,
		state3,
		v25,
		state4,
		state5,
		v24,
		v20,
		v22,
		v21,
		v23
	})

	return Dash.assign(v26, { designTokens = tokens, localizedStrings = v16 })
end

return useBugReporterModalProps
