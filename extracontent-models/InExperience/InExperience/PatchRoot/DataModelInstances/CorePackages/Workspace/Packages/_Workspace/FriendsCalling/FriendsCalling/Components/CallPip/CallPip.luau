local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

require(parent.FloatingWindow)
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local SignalsReact = require(parent.SignalsReact)

local FFlagFriendsCallingBugBashReport = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReport)
local FFlagFriendsCallingCallEndedSnackbar = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local BugBashReportContainer

if FFlagFriendsCallingBugBashReport then
	BugBashReportContainer = require(FriendsCalling.Components.BugBashReport.BugBashReportContainer)
else
	BugBashReportContainer = nil
end

local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local CallEndedSnackbarContainer = require(FriendsCalling.Components.CallEndedSnackbar.CallEndedSnackbarContainer)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local CallPipContainer = require(script.Parent.CallPipContainer)

local ColorMode = Foundation.Enums.ColorMode
local FoundationProvider = Foundation.FoundationProvider
local useSelectedTheme = RoactUtils.Hooks.useSelectedTheme
local useSignalState = SignalsReact.useSignalState

local function CallPip(p)
	local call = useSignalState(GetFriendsCallingStore(false).getCall)

	if FFlagFriendsCallingDebugTraceLua then
		local callId

		if call == nil then
			callId = nil
		else
			callId = call.callId
		end

		React.useEffect(function()
			if callId == nil then
				return
			end

			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.PipMounted,
				FriendsCallingTelemetryEventType.CheckPoint,
				callId
			)

			return function()
				logFriendsCallingTelemetry(
					FriendsCallingTelemetrySurface.CallPip,
					FriendsCallingTelemetryEvent.PipUnmounted,
					FriendsCallingTelemetryEventType.CheckPoint,
					callId
				)
			end
		end, { callId })
	end

	local v = useSelectedTheme()
	local colorMode

	if p.host.followsAppColorMode and v == "light" then
		colorMode = ColorMode.Light
	else
		colorMode = ColorMode.Dark
	end

	local bugBashReport

	if FFlagFriendsCallingBugBashReport and BugBashReportContainer then
		bugBashReport = React.createElement(BugBashReportContainer, {
			displayOrder = p.host.displayOrder + 1,
			isInExperience = p.host.isInExperience
		})
	end

	if FFlagFriendsCallingCallEndedSnackbar then
		local children = {}

		if call ~= nil then
			children[call.callId] = React.createElement(CallPipContainer, {
				call = call,
				host = p.host
			})
		end

		children.CallEndedSnackbar = React.createElement(CallEndedSnackbarContainer, {
			displayOrder = p.host.displayOrder + 1
		})

		if FFlagFriendsCallingBugBashReport then
			children.BugBashReport = bugBashReport
		end

		return React.createElement(FoundationProvider, { colorMode = colorMode }, children)
	else
		local createElement = React.createElement
		local v2

		if call == nil then
			v2 = FFlagFriendsCallingBugBashReport and bugBashReport and {
				BugBashReport = bugBashReport
			} or nil
		else
			v2 = {}
			v2[call.callId] = React.createElement(CallPipContainer, { call = call, host = p.host })

			v2.BugBashReport = bugBashReport
		end

		return createElement(FoundationProvider, { colorMode = colorMode }, v2)
	end
end

return CallPip
