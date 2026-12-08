local TelemetryService = game:GetService("TelemetryService")

local function createWebTaskCounters(callback)
	return {
		track = function(p, source, page, reason)
			local customFields = { source = source, page = page }

			if reason then
				customFields.reason = reason
			end

			pcall(callback, {
				eventName = `QuestWebTask_{p}`,
				backends = { "RobloxTelemetryCounter" },
				lastUpdated = { 26, 11, 13 },
				description = "Quest Web Task launches with an auth ticket handoff"
			}, {
				standardizedFields = { "addOSInfo", "addSessionInfo", "addSessionId" },
				customFields = customFields
			})
		end
	}
end

local function fn(p, p2)
	TelemetryService:LogCounter(p, p2, 1)
end

return {
	create = createWebTaskCounters,
	default = {
		track = function(p, source, page, reason)
			local customFields = { source = source, page = page }

			if reason then
				customFields.reason = reason
			end

			pcall(fn, {
				eventName = `QuestWebTask_{p}`,
				backends = { "RobloxTelemetryCounter" },
				lastUpdated = { 26, 11, 13 },
				description = "Quest Web Task launches with an auth ticket handoff"
			}, {
				standardizedFields = { "addOSInfo", "addSessionInfo", "addSessionId" },
				customFields = customFields
			})
		end
	}
}
