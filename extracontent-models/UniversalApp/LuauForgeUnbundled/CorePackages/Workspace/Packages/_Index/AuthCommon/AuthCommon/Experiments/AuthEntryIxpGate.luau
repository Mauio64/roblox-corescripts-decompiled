require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/LuauPolyfill")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Promise")
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/LoggingProtocol")
local telemetryConfigs = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/AuthAnalytics").TelemetryConfigs
local waitForBrowserTrackerIxp = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Experiments/waitForBrowserTrackerIxp")

local defineFastInt = game:DefineFastInt("WaitForBtidIxpBeforeAuthEntryTimeoutMs", 3000)

local defineFastInt2 = game:DefineFastInt("AuthEntryIxpUnheldWaitWindowMs", 10000)

return {
	wait = function(p2, object)
		local lastTime = os.clock()
		local v5 = object == nil
		local v6 = 0

		if object then
			local function recordConcurrentGate()
				v5 = true
				v6 = (os.clock() - lastTime) * 1000
			end
			object:andThen(recordConcurrentGate, recordConcurrentGate)
		end

		return Promise.new(function(callback)
			local function settle(data)
				callback({
					ready = data.ready,
					outcome = data.outcome,
					initialStatus = data.initialStatus,
					elapsedMs = data.elapsedMs,
					heldMs = not v5 and 0 or math.max(0, (math.floor(data.elapsedMs - v6)))
				})
			end

			local function settleAfterFailure()
				settle({
					ready = false,
					outcome = "waitFailed",
					initialStatus = "Unknown",
					elapsedMs = math.floor((os.clock() - lastTime) * 1000)
				})
			end

			local success, result = pcall(waitForBrowserTrackerIxp, p2, defineFastInt / 1000)

			if success then
				result:andThen(settle, settleAfterFailure)
			else
				settle({
					ready = false,
					outcome = "waitFailed",
					initialStatus = "Unknown",
					elapsedMs = math.floor((os.clock() - lastTime) * 1000)
				})
			end
		end)
	end,
	logNavigation = function(object, p2, data)
		pcall(function()
			local default = LoggingProtocol.default
			default:logRobloxTelemetryCounter(telemetryConfigs.AuthEntryIxpStatusConfig, 1, {
				surface = p2,
				status = object:GetBrowserTrackerLayerLoadingStatus().Name,
				waited = tostring(data ~= nil)
			})

			if data then
				default:logRobloxTelemetryStat(telemetryConfigs.AuthEntryIxpWaitStatConfig, data.heldMs, {
					surface = p2,
					outcome = data.outcome,
					mode = "held"
				})

				default:logRobloxTelemetryStat(
					telemetryConfigs.AuthEntryIxpWaitStatConfig,
					data.elapsedMs,
					{ surface = p2, outcome = data.outcome, mode = "heldElapsed" }
				)
			end
		end)
	end,
	measureUnheldWait = function(p2, p3)
		pcall(function()
			waitForBrowserTrackerIxp(p2, defineFastInt2 / 1000):andThen(function(p4)
				LoggingProtocol.default:logRobloxTelemetryStat(
					telemetryConfigs.AuthEntryIxpWaitStatConfig,
					p4.elapsedMs,
					{ surface = p3, outcome = p4.outcome, mode = "unheld" }
				)
			end)
		end)
	end
}
