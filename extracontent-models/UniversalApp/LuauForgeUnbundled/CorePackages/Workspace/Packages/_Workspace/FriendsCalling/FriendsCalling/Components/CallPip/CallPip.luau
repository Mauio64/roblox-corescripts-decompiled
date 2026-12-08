require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FloatingWindow")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/RoactUtils")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/SignalsReact")

local FFlagFriendsCallingBugBashReport = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingBugBashReport")
local FFlagFriendsCallingCallEndedSnackbar = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingCallEndedSnackbar")
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingDebugTraceLua")

local v5 = if FFlagFriendsCallingBugBashReport then require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/BugBashReport/BugBashReportContainer") else nil

local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local CallEndedSnackbarContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallEndedSnackbar/CallEndedSnackbarContainer")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Telemetry/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetrySurface")
local CallPipContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallPip/CallPipContainer")

local colorMode = Foundation.Enums.ColorMode
local foundationProvider = Foundation.FoundationProvider
local useSelectedTheme = RoactUtils.Hooks.useSelectedTheme
local useSignalState = SignalsReact.useSignalState

local function CallPip(p2)
	local v6 = useSignalState(GetFriendsCallingStore(false).getCall)

	if FFlagFriendsCallingDebugTraceLua then
		local callId = if v6 ~= nil then v6.callId else nil
		React.useEffect(function()
			if callId == nil then
				return
			end

			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipMounted, FriendsCallingTelemetryEventType.CheckPoint, callId)

			return function()
				logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipUnmounted, FriendsCallingTelemetryEventType.CheckPoint, callId)
			end
		end, { callId })
	end

	local v7 = useSelectedTheme()
	local v8 = if p2.host.followsAppColorMode and v7 == "light" then colorMode.Light else colorMode.Dark
	local v9

	if FFlagFriendsCallingBugBashReport and v5 then
		v9 = React.createElement(v5, {
			displayOrder = p2.host.displayOrder + 1,
			isInExperience = p2.host.isInExperience
		})
	end

	if FFlagFriendsCallingCallEndedSnackbar then
		local children = {}

		if v6 ~= nil then
			children[v6.callId] = React.createElement(CallPipContainer, {
				call = v6,
				host = p2.host
			})
		end

		children.CallEndedSnackbar = React.createElement(CallEndedSnackbarContainer, {
			displayOrder = p2.host.displayOrder + 1
		})

		if FFlagFriendsCallingBugBashReport then
			children.BugBashReport = v9
		end

		return React.createElement(foundationProvider, { colorMode = v8 }, children)
	else
		local createElement = React.createElement
		local v12

		if v6 == nil then
			v12 = FFlagFriendsCallingBugBashReport and v9 and { BugBashReport = v9 } or nil
		else
			v12 = {}
			v12[v6.callId] = React.createElement(CallPipContainer, {
				call = v6,
				host = p2.host
			})

			v12.BugBashReport = v9
		end

		return createElement(foundationProvider, { colorMode = v8 }, v12)
	end
end

return CallPip
