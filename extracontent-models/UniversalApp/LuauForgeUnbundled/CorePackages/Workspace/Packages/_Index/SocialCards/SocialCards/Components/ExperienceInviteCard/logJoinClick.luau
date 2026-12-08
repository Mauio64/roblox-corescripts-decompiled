local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/LoggingProtocol")
local getPlatformTarget = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Analytics").getPlatformTarget

local TelemetryService = game:GetService("TelemetryService")

local v5 = {
	eventName = "clickBtnFromInviteCardInChat",
	backends = { LoggingProtocol.TelemetryBackends.EventIngest },
	throttlingPercentage = 10000,
	lastUpdated = { 2026, 11, 20 },
	description = "Join pressed on a chat experience invite card (ctx touch)",
	links = "https://roblox.atlassian.net/browse/ROACTCHAT-3040"
}

local function getClickArgs(p2)
	return {
		eventContext = "touch",
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = { conversationId = p2.conversationId, placeId = p2.placeId },
		legacyOverrideTargetForEventIngest = getPlatformTarget()
	}
end

return {
	CLICK_CONFIG = v5,
	getClickArgs = getClickArgs,
	logJoinClick = function(p2)
		TelemetryService:LogEvent(v5, getClickArgs(p2))
	end
}
