local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")

local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/LoggingProtocol")

local engineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")

local v5 = {
	eventName = "sidesheet_closed",
	backends = { LoggingProtocol.TelemetryBackends.EventIngest },
	throttlingPercentage = game:DefineFastInt("SidesheetClosedEventThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 4, 8 },
	description = "Fires when the sidesheet is closed"
}

function LUAUFORGE_MODULE_GLOBALS_doB__logEventWithStandardizedFields(p2, options)
	local v6 = {
		"addPlaceId",
		"addUniverseId",
		"addSessionInfo",
		"addOSInfo",
		"addMemoryInfo"
	}
	local v7 = options or {}

	if engineFeature then
		table.insert(v6, "addPlaySessionId")
	else
		v7.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end

	TelemetryService:LogEvent(p2, { standardizedFields = v6, customFields = v7 })
end

function LUAUFORGE_MODULE_GLOBALS_doB_logSidesheetClosed(p2)
	LUAUFORGE_MODULE_GLOBALS_doB__logEventWithStandardizedFields(v5, { source = p2 })
end

return { logSidesheetClosed = LUAUFORGE_MODULE_GLOBALS_doB_logSidesheetClosed }
