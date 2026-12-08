local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ScriptContext = game:GetService("ScriptContext")

local defineFastFlag = game:DefineFastFlag("CoreScriptErrorCounterIgnoreReporterSampling", false)
local defineFastFlag2 = game:DefineFastFlag("CoreScriptErrorReporterStartTracking", false)

local RobloxGui = CoreGui.RobloxGui
local RateLimiter = require(RobloxGui.Modules.ErrorReporting.RateLimiter)
local PiiFilter = require(RobloxGui.Modules.ErrorReporting.PiiFilter)
local LuaCoreScriptsErrorV2CounterConfig = require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsErrorV2CounterConfig)
local createCoreScriptErrorHandler = require(RobloxGui.Modules.ErrorReporting.createCoreScriptErrorHandler)
local createCoreScriptReportProcessor = require(RobloxGui.Modules.ErrorReporting.createCoreScriptReportProcessor)
local createCoreScriptSentryReporter = require(RobloxGui.Modules.ErrorReporting.createCoreScriptSentryReporter)

local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol)
local default = LoggingProtocol.default

local AppObservability = require(CorePackages.Workspace.Packages.AppObservability)
local SessionWithErrorReporter = AppObservability.SessionWithErrorReporter

local LuaCoreScriptsSessionWithErrorConfig = require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsSessionWithErrorConfig)

game:DefineFastInt("CoreScriptBacktracePIIFilterEraseTimeoutSeconds", 300)

game:DefineFastFlag("CoreScriptBacktraceRepeatedErrorRateLimiting", true)
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitCount", 5)
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitPeriod", 60)

game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths", 10)

local defineFastString = game:DefineFastString("CoreScriptSentryDsn", "")
local defineFastInt = game:DefineFastInt("CoreScriptSentryRolloutPercentage", 0)

local function CanReportCoreScriptSentry(): boolean -- 1 equivalent call inferred from this helper
	return math.random(1, 100) <= math.clamp(defineFastInt, 0, 100)
end

local v

if defineFastString == "" then
	v = false
else
	v = CanReportCoreScriptSentry() -- inferred equivalent call
end

if v or defineFastFlag then
	local coreScriptReportProcessor, v2 = createCoreScriptReportProcessor()

	local piiFilter = PiiFilter.new({
		eraseTimeout = game:GetFastInt("CoreScriptBacktracePIIFilterEraseTimeoutSeconds")
	})

	if defineFastFlag2 then
		piiFilter:startTracking()
	end

	local rateLimiter

	if game:GetFastFlag("CoreScriptBacktraceRepeatedErrorRateLimiting") then
		rateLimiter = RateLimiter.new({
			period = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitPeriod"),
			threshold = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitCount"),
			processInterval = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths") / 10
		})
	end

	if defineFastFlag2 and rateLimiter ~= nil then
		rateLimiter:startDecrementClock()
	end

	local v3 = SessionWithErrorReporter.new(LuaCoreScriptsSessionWithErrorConfig, 300, nil)

	local coreScriptSentryReporters = {}

	if v then
		local coreScriptSentryReporter = createCoreScriptSentryReporter({
			dsn = defineFastString,
			processErrorReportMethod = coreScriptReportProcessor
		})

		if coreScriptSentryReporter ~= nil then
			table.insert(coreScriptSentryReporters, coreScriptSentryReporter)
		end
	end

	local coreScriptErrorHandler = createCoreScriptErrorHandler({
		piiFilter = piiFilter,
		rateLimiter = rateLimiter,
		reporters = coreScriptSentryReporters,
		onErrorReported = function()
			default:logRobloxTelemetryCounter(LuaCoreScriptsErrorV2CounterConfig, 1)

			if #coreScriptSentryReporters > 0 then
				v3:reportEvent(1, nil, "ERROR")
			end
		end
	})

	if #coreScriptSentryReporters > 0 or defineFastFlag then
		ScriptContext.ErrorDetailed:Connect(function(...)
			local success, result = pcall(coreScriptErrorHandler, ...)

			if not success then
				warn(("CoreScript error reporter failed to handle an error:\n%s"):format(result))
			end
		end)
	end

	if v then
		v2.ServerVersion = RobloxReplicatedStorage:WaitForChild("GetServerVersion", 1e999):InvokeServer()
	end
end
