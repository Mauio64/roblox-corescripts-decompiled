local parent = script:FindFirstAncestor("BugReporting").Parent

local Dash = require(parent.Dash)
local React = require(parent.React)
require(parent.AppCommonLib)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Localization = require(parent.Localization)
local RobloxLocaleIdKey = Localization.RobloxLocaleIdKey
local Localization2 = require(parent.Localization)
local useLocalization = Localization2.Hooks.useLocalization
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local Navigation2 = require(parent.Navigation)
local getCurrentRouteState = Navigation2.getCurrentRouteState
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useCurrentCamera = RobloxAppHooks.useCurrentCamera
local GuiObjectUtils = require(parent.GuiObjectUtils)
local useProperty = GuiObjectUtils.useProperty
local SystemInfoProtocol = require(parent.SystemInfoProtocol)
local systemInfoProtocol = SystemInfoProtocol.SystemInfoProtocol
local InfoNames = systemInfoProtocol.InfoNames
local UIBlox = require(parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
require(script.Parent.BugReporterModal)
local BugReporterTypes = require(script.Parent.BugReporterTypes)
local BugReporterCounterName = BugReporterTypes.BugReporterCounterName
local SharedConstants = require(script.Parent.SharedConstants)

local SharedFlags = require(parent.SharedFlags)
local FFlagInAppBugReporterReportMenuEntry = SharedFlags.FFlagInAppBugReporterReportMenuEntry

local v = {
	[InfoNames.APP_VERSION] = "Feature.InAppBugReporting.Message.AppVersion",
	[InfoNames.DEVICE_NAME] = "Feature.InAppBugReporting.Message.DeviceName",
	[InfoNames.SYSTEM_VERSION] = "Feature.InAppBugReporting.Message.SystemVersion",
	[SharedConstants.SCREEN_SUMMARY_KEY] = "Feature.InAppBugReporting.Message.Screen"
}

local function validateCommentText(p, state: string, minCommentLength: number) -- 1 equivalent call inferred from this helper
	local v2 = false
	local commmentTooShortError = nil

	if type(state) ~= "string" or state == "" then
		return false, p.commentEmptyError
	end

	if #state < minCommentLength then
		commmentTooShortError = p.commmentTooShortError
	end

	return minCommentLength <= #state or v2, commmentTooShortError
end

local function makeDeviceLocalizationKeys(p, p2)
	return Dash.reduce(SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS, function(p3, p4)
		local v2 = p[p4] or p2[p4] or `Unknown ({p4})`
		p3[p4] = {
			v[p4],
			value = v2
		}
		return p3
	end, {})
end

local function formatDeviceSummaryString(p) -- 1 equivalent call inferred from this helper
	local mapped = Dash.map(SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS, function(p2)
		return p[p2]
	end)

	return table.concat(mapped, "\n")
end

local function round(value: number) -- 2 equivalent calls inferred from this helper
	return (math.floor(value or 0.5))
end

local function fn(p) -- 2 equivalent calls inferred from this helper
	local currentRouteState = getCurrentRouteState(p)
	return currentRouteState and currentRouteState.routeName or "Unknown"
end

local function useBugReporterModalProps(data)
	local v2 = useNavigation()
	local v3 = useDispatch()
	local tokens = useStyle().Tokens
	local v4 = useCurrentCamera()
	local screenSize = React.useMemo(function()
		return Vector2.new(round(v4.ViewportSize.X), round(v4.ViewportSize.Y)) -- inferred equivalent call
	end, { v4.ViewportSize.X, v4.ViewportSize.Y })

	local state, setState = React.useState("")
	local state2, setState2 = React.useState(true)
	local state3, setState3 = React.useState(0)

	local state4, setState4 = React.useState("")
	local state5, setState5 = React.useState(nil)
	local currentCount = #(state4 or "")

	local bottomInset = React.useMemo(function()
		local _, v5 = data.guiService:GetGuiInset()
		return v5.Y
	end, { data.guiService })
	local screen

	if FFlagInAppBugReporterReportMenuEntry then
		screen = React.useMemo(function()
			return data.screen or fn(v2) -- inferred equivalent call
		end, { v2, data.screen })
	else
		screen = React.useMemo(function()
			return fn(v2) -- inferred equivalent call
		end, { v2 })
	end

	local systemInfo = React.useMemo(function()
		return (data.systemInfoProtocol:getSystemInfo(systemInfoProtocol.ALL_INFO_NAMES))
	end, { data.systemInfoProtocol })

	local onScreenKeyboardSize = useProperty(data.userInputService, "OnScreenKeyboardSize")

	local v5 = React.useMemo(function()
		return makeDeviceLocalizationKeys(systemInfo, {
			[SharedConstants.SCREEN_SUMMARY_KEY] = screen
		})
	end, { systemInfo, screen })

	local localizedStrings = useLocalization(Dash.assign({
		title = "Feature.InAppBugReporting.Message.Title",
		commentLabel = "Feature.InAppBugReporting.Message.CommentLabel",
		commentPlaceholder = "Feature.InAppBugReporting.Message.CommentPlaceholder",
		commentCharacterCount = {
			"Feature.InAppBugReporting.Message.MinCharacterCount",
			currentCount = currentCount,
			minCount = data.minCommentLength
		},
		commentEmptyError = "Feature.InAppBugReporting.Message.CommentEmptyError",
		commentTooShortError = {
			"Feature.InAppBugReporting.Message.CommentTooShortError",
			minLength = data.minCommentLength
		},
		screenshotAnnotation = "Feature.InAppBugReporting.Message.ScreenshotAnnotation",
		submit = "CommonUI.Controls.Action.Submit"
	}, v5))
	local localizedDeviceSummary = formatDeviceSummaryString(localizedStrings) -- inferred equivalent call
	local locale = localizedStrings[RobloxLocaleIdKey]
	local additionalInfo = React.useMemo(function()
		return {
			[SharedConstants.SCREEN_SUMMARY_KEY] = screen,
			locale = locale,
			clientChannel = data.runService:GetRobloxClientChannel(),
			coreScriptVersion = data.runService:GetCoreScriptVersion()
		}
	end, { screen, locale, data.runService })

	local v6 = React.useMemo(function()
		return {
			commentEmptyError = localizedStrings.commentEmptyError,
			commmentTooShortError = localizedStrings.commmentTooShortError
		}
	end, { localizedStrings.commentEmptyError, localizedStrings.commmentTooShortError })

	local minCommentLength = data.minCommentLength
	local canSubmit = false

	if type(state4) == "string" and state4 ~= "" then
		if #state4 < minCommentLength then
			local _commmentTooShortError = v6.commmentTooShortError
		end

		canSubmit = minCommentLength <= #state4 or canSubmit
	else
		local _commentEmptyError = v6.commentEmptyError
	end

	local onLoad = React.useCallback(function()
		data.logger.reportCounter(BugReporterCounterName.ReportOpened)
		data.logger.reportMilestone(BugReporterCounterName.ReportOpened, { screen = screen })
	end, { data.logger, screen })

	local onSubmit = React.useCallback(function()
		local v7, v8 = validateCommentText(v6, state4, data.minCommentLength) -- inferred equivalent call

		if v7 then
			data.onSubmitBugReport(data.logger, {
				screenshotId = FFlagInAppBugReporterReportMenuEntry and not state2 and "" or state,
				description = state4,
				systemInfo = systemInfo,
				additionalInfo = additionalInfo
			})

			setState5(nil)

			if FFlagInAppBugReporterReportMenuEntry and data.onDismiss then
				data.onDismiss()
			elseif data.closeCentralOverlayThunk then
				v3(data.closeCentralOverlayThunk())
			end
		else
			setState5(v8)
		end
	end, {
		v3,
		v6,
		state,
		state2,
		state4,
		systemInfo,
		additionalInfo,
		data.minCommentLength,
		data.closeCentralOverlayThunk,
		data.onDismiss,
		data.onSubmitBugReport,
		data.logger
	})

	local onClose = React.useCallback(function()
		data.logger.reportCounter(BugReporterCounterName.ReportAbandoned)
		data.logger.reportMilestone(BugReporterCounterName.ReportAbandoned, { screen = screen })

		if FFlagInAppBugReporterReportMenuEntry and data.onDismiss then
			data.onDismiss()
		elseif data.closeCentralOverlayThunk then
			v3(data.closeCentralOverlayThunk())
		end
	end, { v3, data.closeCentralOverlayThunk, data.onDismiss, data.logger, screen })

	local onCommentTextChange = React.useCallback(function(p)
		setState4(p.Text)
	end, {})

	local onListLayoutSizeChange = React.useCallback(function(p)
		setState3(p.AbsoluteContentSize.Y)
	end, {})

	React.useEffect(function()
		local onScreenshotUploadedConnection = data.onScreenshotUploaded:connect(function(p)
			setState(p)
		end)

		return function()
			onScreenshotUploadedConnection:disconnect()
		end
	end, { data.onScreenshotUploaded })

	local v7 = React.useMemo(function()
		return {
			screenSize = screenSize,
			bottomInset = bottomInset,
			systemInfo = systemInfo,
			localizedDeviceSummary = localizedDeviceSummary,
			screenshotContentId = data.screenshotLocalId,
			isScreenshotIncluded = state2,
			onScreenshotIncludedChange = setState2,
			onScreenKeyboardSize = onScreenKeyboardSize,
			scrollContentHeight = state3,
			onListLayoutSizeChange = onListLayoutSizeChange,
			commentText = state4,
			commentErrorMessage = state5,
			onCommentTextChange = onCommentTextChange,
			canSubmit = canSubmit,
			onSubmit = onSubmit,
			onLoad = onLoad,
			onClose = onClose
		}
	end, {
		screenSize,
		bottomInset,
		systemInfo,
		localizedDeviceSummary,
		data.screenshotLocalId,
		state2,
		onScreenKeyboardSize,
		state3,
		onListLayoutSizeChange,
		state4,
		state5,
		onCommentTextChange,
		canSubmit,
		onSubmit,
		onLoad,
		onClose
	})

	return Dash.assign(v7, { designTokens = tokens, localizedStrings = localizedStrings })
end

return useBugReporterModalProps
