local UserInputService = game:GetService("UserInputService")

local telemetryService = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/MockableProxyServices").TelemetryService
local getCloudClientService = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/getCloudClientService")

local v5 = { 2026, 11, 13 }

local v6 = {
	WeakConnectionSnackbarShown = {
		eventName = "coreui_cloudplay_weak_connection_snackbar_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt(
			"CloudPlayWeakConnectionSnackbarShownThrottleHundredthsPercent",
			10000
		),
		lastUpdated = v5,
		description = "Weak connection snackbar shown during a Cloud Play or Restyle stream",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	DisconnectDialogShown = {
		eventName = "coreui_cloudplay_disconnect_dialog_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt(
			"CloudPlayDisconnectDialogShownThrottleHundredthsPercent",
			10000
		),
		lastUpdated = v5,
		description = "Dialog shown after a Cloud Play or Restyle stream ends unexpectedly or runs out of time",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	DisconnectDialogAction = {
		eventName = "coreui_cloudplay_disconnect_dialog_action",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt(
			"CloudPlayDisconnectDialogActionThrottleHundredthsPercent",
			10000
		),
		lastUpdated = v5,
		description = "Action taken on the Cloud Play or Restyle disconnect dialog, action can be play or leave",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	JoinWithoutCloudPlayActions = {
		eventName = "coreui_cloudplay_join_without_cloudplay_actions",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt(
			"CloudPlayJoinWithoutCloudPlayActionsThrottleHundredthsPercent",
			10000
		),
		lastUpdated = v5,
		description = "User chose whether to leave Cloud Play and join the experience locally",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	UnsuccessfulJoinSnackbarShown = {
		eventName = "coreui_cloudplay_unsuccessful_join_snackbar_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt(
			"CloudPlayUnsuccessfulJoinSnackbarShownThrottleHundredthsPercent",
			10000
		),
		lastUpdated = v5,
		description = "Snackbar shown in a locally launched experience after Cloud Play or Restyle failed to start",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	UnsupportedFeatureShown = {
		eventName = "coreui_cloudplay_unsupported_feature_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt(
			"CloudPlayUnsupportedFeatureShownThrottleHundredthsPercent",
			10000
		),
		lastUpdated = v5,
		description = "User reached a feature that is unavailable on the Cloud Client, feature can be gallery, capture, or self_view",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestyleChipShown = {
		eventName = "coreui_restyle_chip_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestyleChipShownThrottleHundredthsPercent", 10000),
		lastUpdated = v5,
		description = "Restyle TopBar chip shown for the first time in a Restyle session",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestylePopoverOpen = {
		eventName = "coreui_restyle_popover_open",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestylePopoverOpenThrottleHundredthsPercent", 10000),
		lastUpdated = v5,
		description = "Restyle TopBar popover opened",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestylePopoverClose = {
		eventName = "coreui_restyle_popover_close",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestylePopoverCloseThrottleHundredthsPercent", 10000),
		lastUpdated = v5,
		description = "Restyle TopBar popover closed, source can be chip, outside, or hidden",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestyleToggle = {
		eventName = "coreui_restyle_toggle",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestyleToggleThrottleHundredthsPercent", 10000),
		lastUpdated = v5,
		description = "Restyle filter toggled on or off from the TopBar popover",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestyleSessionSummary = {
		eventName = "coreui_restyle_session_summary",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestyleSessionSummaryThrottleHundredthsPercent", 10000),
		lastUpdated = v5,
		description = "Sent once per Restyle session when the timer reaches zero or the Restyle chip unmounts",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	}
}

local v7 = { "addPlaySessionId", "addSessionInfo" }

local function getCloudClientContext()
	local v8 = getCloudClientService()
	local v9 = not (v8 == nil) and v8.IsRobloxRealityEnvironment
	local cloudClientContext = {
		placeId = game.PlaceId,
		universeId = game.GameId,
		sessionType = v9 and "restyle" or "cloud",
		isRestyleActive = 0,
		sessionElapsedSeconds = 0
	}

	local v10 = if v8 and v9 then v8.RobloxRealityFilterEnabled else false
	cloudClientContext.isRestyleActive = v10
	local v11 = if v8 and v8.IsCloudClient then v8:GetSessionElapsedTime() else nil
	cloudClientContext.sessionElapsedSeconds = v11
	return cloudClientContext
end

local function getRestyleTimeFields()
	local v8 = getCloudClientService()

	if v8 and not (v8.SessionTimeLimit <= 0) then
		return {
			session_time_limit_seconds = math.floor(v8.SessionTimeLimit),
			time_remaining_seconds = math.max(
				0,
				(math.ceil(v8.SessionTimeLimit - v8:GetSessionElapsedTime()))
			)
		}
	end

	return {}
end

local function logEvent(p2, data, p3)
	local clone = table.clone(p3)

	if data then
		local v8 = if data.placeId then tonumber(data.placeId) else nil
		clone.place_id = v8
		local v9 = if data.universeId then tonumber(data.universeId) else nil
		clone.universe_id = v9
		clone.session_type = data.sessionType
		clone.is_restyle_active = data.isRestyleActive
		local v10 = if data.sessionElapsedSeconds then math.floor(data.sessionElapsedSeconds) else nil
		clone.session_elapsed_seconds = v10
	end

	telemetryService:LogEvent(p2, { standardizedFields = v7, customFields = clone })
end

local function logRestyleEvent(p2, items)
	local restyleTimeFields = getRestyleTimeFields()

	for k, item in items do
		restyleTimeFields[k] = item
	end

	logEvent(p2, getCloudClientContext(), restyleTimeFields)
end

return {
	["getCloudClientContext"] = getCloudClientContext,
	logWeakConnectionSnackbarShown = function(p2, p3, p4)
		logEvent(v6.WeakConnectionSnackbarShown, p2, {
			stage = p3,
			weak_duration_seconds = p4
		})
	end,
	logDisconnectDialogShown = function(p2, p3, p4)
		logEvent(v6.DisconnectDialogShown, p2, {
			dialog_type = p3,
			disconnect_reason = p4
		})
	end,
	logDisconnectDialogAction = function(p2, p3, p4)
		logEvent(v6.DisconnectDialogAction, p2, { dialog_type = p3, action = p4 })
	end,
	logJoinWithoutCloudPlayAction = function(p2, p3)
		logEvent(v6.JoinWithoutCloudPlayActions, p2, { action_type = p3 })
	end,
	logUnsuccessfulJoinSnackbarShown = function(p2, p3)
		local unsuccessfulJoinSnackbarShown = v6.UnsuccessfulJoinSnackbarShown
		local v9 = {
			placeId = game.PlaceId,
			universeId = game.GameId,
			sessionType = p2,
			isRestyleActive = 0
		}

		local v10 = if p2 == "cloud" then false else nil
		v9.isRestyleActive = v10
		logEvent(unsuccessfulJoinSnackbarShown, v9, { reason = p3 })
	end,
	logUnsupportedFeatureShown = function(p2)
		logEvent(v6.UnsupportedFeatureShown, getCloudClientContext(), { feature = p2 })
	end,
	logRestyleChipShown = function()
		local restyleChipShown = v6.RestyleChipShown
		local restyleTimeFields = getRestyleTimeFields()

		for k, v8 in {} do
			restyleTimeFields[k] = v8
		end

		logEvent(restyleChipShown, getCloudClientContext(), restyleTimeFields)
	end,
	logRestylePopoverOpened = function()
		local restylePopoverOpen = v6.RestylePopoverOpen
		local v8 = { input_type = UserInputService:GetLastInputType().Name }
		local restyleTimeFields = getRestyleTimeFields()

		for k, v9 in v8 do
			restyleTimeFields[k] = v9
		end

		logEvent(restylePopoverOpen, getCloudClientContext(), restyleTimeFields)
	end,
	logRestylePopoverClosed = function(p2, p3)
		local restylePopoverClose = v6.RestylePopoverClose
		local v8 = { source = p2, open_duration_ms = math.floor(p3) }
		local restyleTimeFields = getRestyleTimeFields()

		for k, v9 in v8 do
			restyleTimeFields[k] = v9
		end

		logEvent(restylePopoverClose, getCloudClientContext(), restyleTimeFields)
	end,
	logRestyleToggled = function(p2, p3)
		local restyleToggle = v6.RestyleToggle
		local restyleTimeFields = getRestyleTimeFields()

		for k, v8 in { enabled = p2, toggle_count_in_session = p3 } do
			restyleTimeFields[k] = v8
		end

		logEvent(restyleToggle, getCloudClientContext(), restyleTimeFields)
	end,
	logRestyleSessionSummary = function(data)
		local restyleSessionSummary = v6.RestyleSessionSummary
		local v8 = {
			end_reason = data.endReason,
			filter_enabled_at_end = data.filterEnabledAtEnd,
			seconds_with_filter_off = math.floor(data.secondsWithFilterOff),
			toggle_count = data.toggleCount,
			popover_open_count = data.popoverOpenCount
		}
		local restyleTimeFields = getRestyleTimeFields()

		for k, v9 in v8 do
			restyleTimeFields[k] = v9
		end

		logEvent(restyleSessionSummary, getCloudClientContext(), restyleTimeFields)
	end
}
