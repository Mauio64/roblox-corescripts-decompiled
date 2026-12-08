local TelemetryService = game:GetService("TelemetryService")

local function createWebTaskCounters(callback)
	return {
		track = function(p2, p3, p4, reason)
			local v5 = { source = p3, page = p4 }

			if reason then
				v5.reason = reason
			end

			pcall(callback, {
				eventName = `QuestWebTask_{p2}`,
				backends = { "RobloxTelemetryCounter" },
				lastUpdated = { 26, 11, 13 },
				description = "Quest Web Task launches with an auth ticket handoff"
			}, {
				standardizedFields = { "addOSInfo", "addSessionInfo", "addSessionId" },
				customFields = v5
			})
		end
	}
end

local function fn(p2, p3)
	TelemetryService:LogCounter(p2, p3, 1)
end

return {
	create = createWebTaskCounters,
	default = {
		track = function(p2, p3, p4, reason)
			local v6 = { source = p3, page = p4 }

			if reason then
				v6.reason = reason
			end

			pcall(fn, {
				eventName = `QuestWebTask_{p2}`,
				backends = { "RobloxTelemetryCounter" },
				lastUpdated = { 26, 11, 13 },
				description = "Quest Web Task launches with an auth ticket handoff"
			}, {
				standardizedFields = { "addOSInfo", "addSessionInfo", "addSessionId" },
				customFields = v6
			})
		end
	}
}
