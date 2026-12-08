local parent = script:FindFirstAncestor("SocialCards").Parent

local LoggingProtocol = require(parent.LoggingProtocol)
local Analytics = require(parent.Analytics)
local getPlatformTarget = Analytics.getPlatformTarget

local TelemetryService = game:GetService("TelemetryService")

local v = {
	eventName = "clickBtnFromInviteCardInChat",
	backends = { LoggingProtocol.TelemetryBackends.EventIngest },
	throttlingPercentage = 10000,
	lastUpdated = { 2026, 11, 20 },
	description = "Join pressed on a chat experience invite card (ctx touch)",
	links = "https://roblox.atlassian.net/browse/ROACTCHAT-3040"
}

local function getClickArgs(p)
	return {
		eventContext = "touch",
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = { conversationId = p.conversationId, placeId = p.placeId },
		legacyOverrideTargetForEventIngest = getPlatformTarget()
	}
end

return {
	CLICK_CONFIG = v,
	getClickArgs = getClickArgs,
	logJoinClick = function(p)
		TelemetryService:LogEvent(v, getClickArgs(p))
	end
}
