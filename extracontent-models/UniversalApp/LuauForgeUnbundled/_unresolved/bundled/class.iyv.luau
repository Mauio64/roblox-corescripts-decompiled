local ScriptContext = game:GetService("ScriptContext")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local module = require("@luauforge/bundled/iyw")
local v5 = require("@luauforge/bundled/ciV").new()
local sessionInfo = require("@luauforge/bundled/iyx").SessionInfo
local sessionType = require("@luauforge/bundled/fMT").SessionType

local default = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default

local module2 = require("@luauforge/bundled/iyE")
local module3 = require("@luauforge/bundled/iyF")

local module4 = require("@luauforge/bundled/iyG")

local module5 = require("@luauforge/bundled/iyH")

local fFlagLuaAppEnableBacktraceSessionInfo = require("@luauforge/bundled/iyI").FFlagLuaAppEnableBacktraceSessionInfo

local module6 = require("@luauforge/bundled/izi")
local tokenBucketRateLimiter = require("@luauforge/bundled/iyI").TokenBucketRateLimiter

local module7 = require("@luauforge/bundled/izj")
local sessionWithErrorReporter = require("@luauforge/bundled/izk").SessionWithErrorReporter

local module8 = require("@luauforge/bundled/izn")

local fVariable = settings():GetFVariable("LuaAppsDiagErrorCounter")
local defineFastString = game:DefineFastString("LuaErrorByPlatformCounter", "LuaErrorPlatformOther")

local fVariable2 = tonumber(settings():GetFVariable("LuaAppErrorReporterRateLimitThreshold"))

local fVariable3 = tonumber(settings():GetFVariable("LuaAppErrorReporterRateLimitIntervalInSec"))

local fVariable4 = settings():GetFVariable("LuaAppsDiagRateLimitedErrorsCounter")
local v6 = fVariable2 * 2

local v7 = { [module8.DEBUG] = "debug", [module8.ERROR] = "error" }

local v8 = {
	maxTokens = 3,
	refillRate = 3,
	refillIntervalSeconds = 600,
	initialTokens = 3
}

local function createProductName(p2)
	local robloxVersion = RunService:GetRobloxVersion()
	return string.format("%s-%s", p2, robloxVersion)
end

local function convertNewlinesToPipes(value)
	local flag = true
	local v9 = ""

	for k in value:gmatch("[^\r\n]+") do
		if flag then
			v9 = k
			flag = false
		else
			v9 ..= " | " .. k
		end
	end

	return v9
end

local function removePlayerPersonalData(p2)
	return module(p2)
end

local function printError(list, list2, list3, instance)
	local v9 = {
		"---- Unhandled Error Handler -----",
		string.format("Current App<%s, %d> : \n%s\n", type(list), #list, list),
		string.format("Message<%s,%d> :\n%s\n", type(list2), #list2, list2),
		string.format("Stack<%s,%d> :\n%s", type(list3), #list3, list3),
		string.format("Script<%s> :\n%s", type(instance), instance:GetFullName()),
		"----------------------------------"
	}

	print(table.concat(v9, "\n"))
end

local function reportErrorToDiag()
	v5.Diag:reportCounter(fVariable, 1)
end

local function reportErrorToDiagByPlatform()
	v5.Diag:reportCounter(defineFastString, 1)
end

local function reportErrorRateLimitingToDiag()
	v5.Diag:reportCounter(fVariable4, 1)
end

local class = {}
class.__index = class

function class:getSessionInformation()
	local sessionInformation = {}

	for i, v9 in ipairs({
		sessionType.StructuralIdentifier.Level0,
		sessionType.StructuralIdentifier.Level1,
		sessionType.StructuralIdentifier.Level2a,
		sessionType.StructuralIdentifier.Level2b
	}) do
		local sessionByLevel = sessionInfo.getSessionByLevel(v9)

		if not sessionByLevel then
			continue
		end

		sessionInformation[v9] = sessionByLevel.level
		sessionInformation[v9 .. "_sessionId"] = sessionByLevel.sessionId
		sessionInformation[v9 .. "_tagName"] = sessionByLevel.tagName
	end

	return sessionInformation
end

function class.new(p2, p3, p4, p5, p6)
	local v9 = p2 or ScriptContext.Error
	local v10 = p3 or fVariable3
	local v11 = {
		_isInstance = true,
		_verbose = false,
		_signalConnectionToken = nil,
		_shouldReportDiag = true,
		_shouldReportInflux = true,
		_currentApp = "Unknown",
		_backtraceReporter = p4,
		_sentryReporter = p6,
		_rateLimitingThreshold = fVariable2,
		_rateLimitingIntervalSec = v10,
		_rateLimitCounts = {},
		_rateLimitNextTick = tick() + v10,
		_loggingProtocol = default,
		_severity = p5,
		_sessionWithErrorReporter = sessionWithErrorReporter.new(module7, 300, nil),
		_tokenBucketRateLimiter = 0
	}

	local v12 = if module6 then tokenBucketRateLimiter.new(v8) else nil
	v11._tokenBucketRateLimiter = v12

	setmetatable(v11, class)

	v11._signalConnectionToken = v9:connect(function(p7, p8, p9, p10)
		local success, result = pcall(function()
			if module5 then
				module4.logObservedErrorSignal()
			end

			local unstable_parseReactError, v13 = React.unstable_parseReactError(p7)

			p7 = unstable_parseReactError.message

			p8 = unstable_parseReactError.stack or p8

			p10 = p10 or v13

			local severity = v11._severity

			v11:handleError(p7, p8, p9, p10, severity)
		end)

		if not success then
			warn(string.format("An error occurred while reporting an error : %s", result))
		end
	end)

	if not (RunService:IsStudio() or _G.__TESTEZ_RUNNING_TEST__) then
		game:BindToClose(function()
			v11:delete()
		end)
	end

	v11._rateLimitHeartbeatConnectionToken = RunService.Heartbeat:connect(function()
		local now = tick()

		if v11._rateLimitNextTick < now then
			v11:_processRateLimitingTick()
			v11._rateLimitNextTick = now + v11._rateLimitingIntervalSec
		end
	end)

	return v11
end

function class:_processRateLimitingTick()
	local count = 0

	for k, rateLimitCount in pairs(self._rateLimitCounts) do
		if self._rateLimitingThreshold <= rateLimitCount then
			count += 1
		end

		local v9 = rateLimitCount - self._rateLimitingThreshold

		if v6 < v9 then
			self._rateLimitCounts[k] = v6
		elseif v9 <= 0 then
			self._rateLimitCounts[k] = nil
		else
			self._rateLimitCounts[k] = v9
		end
	end

	if count > 0 then
		v5.Diag:reportCounter(fVariable4, 1)
	end
end

function class:_processErrorForRateLimiting(p3, p4): boolean
	local v9 = p3 .. p4
	local v10 = self._rateLimitCounts[v9] or 0
	self._rateLimitCounts[v9] = v10 + 1

	return self._rateLimitingThreshold <= v10
end

function class:delete()
	if self._rateLimitHeartbeatConnectionToken ~= nil then
		self._rateLimitHeartbeatConnectionToken:disconnect()
	end

	self._signalConnectionToken:disconnect()

	if self._backtraceReporter ~= nil then
		self._backtraceReporter:stop()
	end

	if self._sentryReporter ~= nil then
		self._sentryReporter:stop()
	end
end

function class:setCurrentApp(currentApp)
	if type(currentApp) ~= "string" then
		error("appName must be a string")
	end

	self._currentApp = currentApp
end

function class:reportRobloxTelemetryEvent(p3, p4, p5, instance)
	local v9 = { app = p3, err = p4, stack = p5, script = instance:GetFullName() }

	self._loggingProtocol:logRobloxTelemetryEvent(module2, nil, v9)
end

function class:reportRobloxTelemetryCounter(p3)
	if p3 == nil then
		self._loggingProtocol:logRobloxTelemetryCounter(module3, 1)
	else
		self._loggingProtocol:logRobloxTelemetryCounter(module3, 1, {
			tag_severity = p3
		})
	end
end

function class:reportSessionWithError(p3, p4, p5)
	self._sessionWithErrorReporter:reportEvent(p3, p4, p5)
end

function class:handleError(p2, p3, p4, p5, p6)
	local currentApp = self._currentApp
	local robloxVersion = RunService:GetRobloxVersion()
	local v9 = string.format("%s-%s", currentApp, robloxVersion)

	if self._verbose then
		printError(v9, p2, p3, p4)
	end

	local v10 = module(p2)
	local v11 = module(p3)
	local flag = true
	local v12 = ""

	for k in v11:gmatch("[^\r\n]+") do
		if flag then
			v12 = k
			flag = false
		else
			v12 ..= " | " .. k
		end
	end

	if p5 ~= nil then
		p5 = module(p5)
	end

	if module6 then
		if not self._tokenBucketRateLimiter:consume(1) then
			return
		end
	elseif self:_processErrorForRateLimiting(v10, v12) then
		return
	end

	local v13 = if fFlagLuaAppEnableBacktraceSessionInfo then self:getSessionInformation() else nil

	if self._sentryReporter ~= nil then
		local v14 = v7[p6]
		self._sentryReporter:reportErrorDeferred(v10, v11, p5, nil, v14)
	end

	if self._backtraceReporter ~= nil then
		if fFlagLuaAppEnableBacktraceSessionInfo then
			self._backtraceReporter:reportErrorDeferred(v10, v11, p5, v13)
		else
			self._backtraceReporter:reportErrorDeferred(v10, v11, p5)
		end
	end

	if self._shouldReportInflux then
		self:reportRobloxTelemetryEvent(v9, v10, v12, p4)
	end

	if self._shouldReportDiag then
		self:reportRobloxTelemetryCounter(p6)

		self:reportSessionWithError(1, nil, p6)
		v5.Diag:reportCounter(fVariable, 1)

		v5.Diag:reportCounter(defineFastString, 1)
	end
end

return class
