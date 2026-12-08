local TelemetryService = game:GetService("TelemetryService")

local module = require("@luauforge/bundled/fXC")

game:DefineFastInt("FriendsWidgetTapOutcomeThrottleHundredPercent", 10000)

local v5 = {
	eventName = "friendsWidgetTapOutcome",
	backends = { "EventIngest" },
	throttlingPercentage = game:GetFastInt("FriendsWidgetTapOutcomeThrottleHundredPercent"),
	lastUpdated = { 26, 11, 17 },
	description = "Live presence and destination for a Friends widget tap, joined to the widget's tap event on tapId.",
	links = "https://roblox.atlassian.net/wiki/spaces/MOBILE/pages/5437915371/Tech+Spec+Android+Friends+Widget"
}

local function logFriendsWidgetTapOutcome(p2)
	TelemetryService:LogEvent(v5, {
		customFields = module(p2),
		standardizedFields = { "addSessionInfo" }
	})
end

return logFriendsWidgetTapOutcome
