local RunService = game:GetService("RunService")

local HttpService = game:GetService("HttpService")

local sentryReporter = require("@luauforge/bundled/iyI").SentryReporter
local module = require("@luauforge/bundled/izp")
local module2 = require("@luauforge/bundled/B")
local module3 = require("@luauforge/bundled/izr")
local module4 = require("@luauforge/bundled/izs")
local module5 = require("@luauforge/bundled/izy")
local module6 = require("@luauforge/bundled/izA")

local isStudio = RunService:IsStudio()
local defineFastString = game:DefineFastString("LuaAppSentryDsn", "")
local defineFastFlag = game:DefineFastFlag("LuaAppSentryReporterIncludeInTags", false)
local defineFastFlag2 = game:DefineFastFlag("LuaAppRoRumSentryBreadcrumbs", false)
local defineFastFlag3 = game:DefineFastFlag("LuaAppSentryUserIdFromInstallationId", false)

local function attachRoRumBreadcrumbs(object)
	if not defineFastFlag2 or not module4 or type(object.addBreadcrumbs) ~= "function" then
		return
	end

	object:addBreadcrumbs(module5.fromSpans(module4:getLatestSpans()))
end

local v5 = nil

if defineFastString == "" then
	return v5
end

local coreScriptVersion = RunService:GetCoreScriptVersion()

if isStudio then
	print("[LuaAppSentryReporter] CoreScript Version:", coreScriptVersion)
end

local success, result = pcall(function()
	return sentryReporter.new({
		httpService = HttpService,
		processErrorReportMethod = function(p2)
			local v6 = v5

			if module6 then
				local before_legacy_reporter_init = p2.attributes.before_legacy_reporter_init

				if before_legacy_reporter_init ~= nil then
					p2.tags = {
						reporter_init_phase = before_legacy_reporter_init and "early" or "legacy"
					}
				end
			end

			if defineFastFlag and v6 then
				v6:setTag("country_code", (tostring(module.getCountryCode())))

				local appPolicyAttributes = module.getAppPolicyAttributes(module.APP_POLICY_METADATA_KEYS)

				for k, appPolicyAttribute in appPolicyAttributes do
					v6:setTag(tostring(k), (tostring(appPolicyAttribute)))
				end

				for k, v7 in module.getRolloutFlagAttributes() do
					v6:setTag(tostring(k), (tostring(v7)))
				end
			end

			local v7 = module.processReport(p2)

			if not (defineFastFlag2 and module4 and type(v7.addBreadcrumbs) == "function") then
				return v7
			end

			v7:addBreadcrumbs(module5.fromSpans(module4:getLatestSpans()))

			return v7
		end,
		generateLogMethod = function()
			return module2:generateAppLog()
		end,
		dsn = defineFastString,
		environment = isStudio and "development" or "production",
		release = coreScriptVersion or "unknown",
		errorQueuedCallback = module3.logErrorQueued,
		errorFlushedCallback = module3.logErrorFlushed,
		sentryClientSuccessCallback = function()
			module3.logErrorSentSuccess()
		end,
		sentryClientFailureCallback = function()
			module3.logErrorSentFailure()
		end,
		logAttachmentSuccessCallback = function()
			module3.logLogAttachmentSuccess()
		end,
		logAttachmentFailureCallback = function()
			module3.logLogAttachmentFailure()
		end
	})
end)

if success then
	v5 = result
	module3.logInitSuccess()

	if v5 then
		local robloxVersion = RunService:GetRobloxVersion()
		local robloxClientChannel = RunService:GetRobloxClientChannel()

		if robloxVersion then
			v5:setTag("app_version", robloxVersion)
		end

		if robloxClientChannel then
			v5:setTag("roblox_channel", robloxClientChannel)
		end

		local v7 = if defineFastFlag3 then module.getSentryUserId() else HttpService:GenerateGUID(false)
		v5:setUser({ id = v7 })
	end

	if isStudio then
		print("[LuaAppSentryReporter] Initialized successfully")
	end
else
	module3.logInitFailure()

	if isStudio then
		warn("[LuaAppSentryReporter] Failed to initialize:", result)
	end
end

return v5
