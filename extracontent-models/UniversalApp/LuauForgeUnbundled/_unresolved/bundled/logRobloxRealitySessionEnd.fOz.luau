require("@luauforge/bundled/fOs")

local v5 = {
	eventName = "robloxRealitySessionEnded",
	backends = { "EventIngest" },
	throttlingPercentage = 10000,
	lastUpdated = { 2026, 11, 12 },
	description = "Fired when a Roblox Reality cloud stream session ends, with the reason it ended and the experience it streamed",
	links = ""
}

local function logRobloxRealitySessionEnd(p2, p3, p4)
	local v6 = p4 or game:GetService("TelemetryService")
	pcall(function()
		v6:LogEvent(v5, {
			customFields = {
				endReason = p2,
				placeId = p3.placeId,
				universeId = p3.universeId
			}
		})
	end)
end

return logRobloxRealitySessionEnd
