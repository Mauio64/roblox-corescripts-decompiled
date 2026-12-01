local UserInputService = game:GetService("UserInputService")

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local parent = InExperienceCloudPlay.Parent
local MockableProxyServices = require(parent.MockableProxyServices)
local TelemetryService = MockableProxyServices.TelemetryService
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)

local lastUpdated = { 2026, 11, 13 }

local v = {
	WeakConnectionSnackbarShown = {
		eventName = "coreui_cloudplay_weak_connection_snackbar_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt(
			"CloudPlayWeakConnectionSnackbarShownThrottleHundredthsPercent",
			10000
		),
		lastUpdated = lastUpdated,
		description = "Weak connection snackbar shown during a Cloud Play or Restyle stream",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	DisconnectDialogShown = {
		eventName = "coreui_cloudplay_disconnect_dialog_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("CloudPlayDisconnectDialogShownThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
		description = "Dialog shown after a Cloud Play or Restyle stream ends unexpectedly or runs out of time",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	DisconnectDialogAction = {
		eventName = "coreui_cloudplay_disconnect_dialog_action",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("CloudPlayDisconnectDialogActionThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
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
		lastUpdated = lastUpdated,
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
		lastUpdated = lastUpdated,
		description = "Snackbar shown in a locally launched experience after Cloud Play or Restyle failed to start",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	UnsupportedFeatureShown = {
		eventName = "coreui_cloudplay_unsupported_feature_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("CloudPlayUnsupportedFeatureShownThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
		description = "User reached a feature that is unavailable on the Cloud Client, feature can be gallery, capture, or self_view",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestyleChipShown = {
		eventName = "coreui_restyle_chip_shown",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestyleChipShownThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
		description = "Restyle TopBar chip shown for the first time in a Restyle session",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestylePopoverOpen = {
		eventName = "coreui_restyle_popover_open",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestylePopoverOpenThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
		description = "Restyle TopBar popover opened",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestylePopoverClose = {
		eventName = "coreui_restyle_popover_close",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestylePopoverCloseThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
		description = "Restyle TopBar popover closed, source can be chip, outside, or hidden",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestyleToggle = {
		eventName = "coreui_restyle_toggle",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestyleToggleThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
		description = "Restyle filter toggled on or off from the TopBar popover",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	},
	RestyleSessionSummary = {
		eventName = "coreui_restyle_session_summary",
		backends = { "EventIngest" },
		throttlingPercentage = game:DefineFastInt("RestyleSessionSummaryThrottleHundredthsPercent", 10000),
		lastUpdated = lastUpdated,
		description = "Sent once per Restyle session when the timer reaches zero or the Restyle chip unmounts",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
	}
}

local standardizedFields = { "addPlaySessionId", "addSessionInfo" }

local function getCloudClientContext()
	local cloudClientService = getCloudClientService()
	local v2

	if cloudClientService == nil then
		v2 = false
	else
		v2 = cloudClientService.IsRobloxRealityEnvironment
	end

	local cloudClientContext = {
		placeId = game.PlaceId,
		universeId = game.GameId,
		sessionType = v2 and "restyle" or "cloud",
		isRestyleActive = 0,
		sessionElapsedSeconds = 0
	}
	local isRestyleActive

	if cloudClientService and v2 then
		isRestyleActive = cloudClientService.RobloxRealityFilterEnabled
	else
		isRestyleActive = false
	end

	cloudClientContext.isRestyleActive = isRestyleActive
	local sessionElapsedSeconds

	if cloudClientService and cloudClientService.IsCloudClient then
		sessionElapsedSeconds = cloudClientService:GetSessionElapsedTime()
	end

	cloudClientContext.sessionElapsedSeconds = sessionElapsedSeconds
	return cloudClientContext
end

local function getRestyleTimeFields()
	local cloudClientService = getCloudClientService()

	if cloudClientService and not (cloudClientService.SessionTimeLimit <= 0) then
		return {
			session_time_limit_seconds = math.floor(cloudClientService.SessionTimeLimit),
			time_remaining_seconds = math.max(
				0,
				(math.ceil(cloudClientService.SessionTimeLimit - cloudClientService:GetSessionElapsedTime()))
			)
		}
	end

	return {}
end

local function logEvent(p, data, p2)
	local clone = table.clone(p2)

	if data then
		local place_id

		if data.placeId then
			place_id = tonumber(data.placeId)
		end

		clone.place_id = place_id
		local universe_id

		if data.universeId then
			universe_id = tonumber(data.universeId)
		end

		clone.universe_id = universe_id
		clone.session_type = data.sessionType
		clone.is_restyle_active = data.isRestyleActive
		local session_elapsed_seconds

		if data.sessionElapsedSeconds then
			session_elapsed_seconds = math.floor(data.sessionElapsedSeconds)
		end

		clone.session_elapsed_seconds = session_elapsed_seconds
	end

	TelemetryService:LogEvent(p, { standardizedFields = standardizedFields, customFields = clone })
end

local function logRestyleEvent(p, items) -- 5 equivalent calls inferred from this helper
	local restyleTimeFields = getRestyleTimeFields()

	for k, item in items do
		restyleTimeFields[k] = item
	end

	logEvent(p, getCloudClientContext(), restyleTimeFields)
end

local CloudPlayTelemetry = {}
CloudPlayTelemetry.getCloudClientContext = getCloudClientContext

function CloudPlayTelemetry.logWeakConnectionSnackbarShown(p, stage: string, weak_duration_seconds: number)
	logEvent(v.WeakConnectionSnackbarShown, p, {
		stage = stage,
		weak_duration_seconds = weak_duration_seconds
	})
end

function CloudPlayTelemetry.logDisconnectDialogShown(p, dialog_type: string, disconnect_reason: string?)
	logEvent(v.DisconnectDialogShown, p, {
		dialog_type = dialog_type,
		disconnect_reason = disconnect_reason
	})
end

function CloudPlayTelemetry.logDisconnectDialogAction(p, dialog_type: string, action: string)
	logEvent(v.DisconnectDialogAction, p, { dialog_type = dialog_type, action = action })
end

function CloudPlayTelemetry.logJoinWithoutCloudPlayAction(p, action_type: string)
	logEvent(v.JoinWithoutCloudPlayActions, p, { action_type = action_type })
end

function CloudPlayTelemetry.logUnsuccessfulJoinSnackbarShown(sessionType: string?, reason: string)
	logEvent(v.UnsuccessfulJoinSnackbarShown, {
		placeId = game.PlaceId,
		universeId = game.GameId,
		sessionType = sessionType,
		isRestyleActive = sessionType ~= "cloud" and nil
	}, { reason = reason })
end

function CloudPlayTelemetry.logUnsupportedFeatureShown(feature: string)
	logEvent(v.UnsupportedFeatureShown, getCloudClientContext(), { feature = feature })
end

function CloudPlayTelemetry.logRestyleChipShown()
	logRestyleEvent(v.RestyleChipShown, {}) -- inferred equivalent call
end

function CloudPlayTelemetry.logRestylePopoverOpened()
	logRestyleEvent(v.RestylePopoverOpen, { input_type = UserInputService:GetLastInputType().Name }) -- inferred equivalent call
end

function CloudPlayTelemetry.logRestylePopoverClosed(source: string, p: number)
	logRestyleEvent(v.RestylePopoverClose, { source = source, open_duration_ms = math.floor(p) }) -- inferred equivalent call
end

function CloudPlayTelemetry.logRestyleToggled(enabled: boolean, toggle_count_in_session: number)
	logRestyleEvent(v.RestyleToggle, { -- inferred equivalent call
		enabled = enabled,
		toggle_count_in_session = toggle_count_in_session
	})
end

function CloudPlayTelemetry.logRestyleSessionSummary(data)
	logRestyleEvent(v.RestyleSessionSummary, { -- inferred equivalent call
		end_reason = data.endReason,
		filter_enabled_at_end = data.filterEnabledAtEnd,
		seconds_with_filter_off = math.floor(data.secondsWithFilterOff),
		toggle_count = data.toggleCount,
		popover_open_count = data.popoverOpenCount
	})
end

return CloudPlayTelemetry
