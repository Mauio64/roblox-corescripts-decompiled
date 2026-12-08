local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Constants")

local v5 = {
	eventName = "RecommendationPreferenceEvent",
	backends = { "EventIngest" },
	throttlingPercentage = 10000,
	lastUpdated = { 26, 11, 23 },
	description = "Fires when a user updates a recommendation relationship preference"
}

local function emitRecommendationPreference(data)
	local TelemetryService = game:GetService("TelemetryService")

	TelemetryService:LogEvent(v5, {
		standardizedFields = { "addSessionInfo", "addSessionId", "addOSInfo" },
		customFields = {
			playsessionid = "",
			universeid = Constants.MOMENTS_UNIVERSE_ID,
			placeid = Constants.MOMENTS_PLACE_ID,
			client_event_timestamp_ms = DateTime.now().UnixTimestampMillis,
			target_type = tostring(data.targetType),
			target_id = data.targetId,
			preference_type = tostring(data.preferenceType),
			tracing_id = data.tracingId,
			item_id = data.itemId
		}
	})
end

return emitRecommendationPreference
