local parent = script:FindFirstAncestor("BugReporting").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppDefaultHttpRetry = SharedFlags.FFlagLuaAppDefaultHttpRetry
local BugReporterService

if game:GetEngineFeature("BugReporterProtocol") then
	BugReporterService = game:GetService("BugReporterService")
end

local GuiService = game:GetService("GuiService")
local LogReporterService = game:GetService("LogReporterService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SafetyService = game:GetService("SafetyService")
local UserInputService = game:GetService("UserInputService")
local VoiceChatService = game:GetService("VoiceChatService")

local LoggingProtocol = require(parent.LoggingProtocol)
local SystemInfoProtocol = require(parent.SystemInfoProtocol)
local systemInfoProtocol = SystemInfoProtocol.SystemInfoProtocol
local HttpRequest = require(parent.HttpRequest)
local makeBugReporterLogger = require(script.Parent.analytics.makeBugReporterLogger)

local function getPlaceId()
	return game.PlaceId
end

local config = HttpRequest.config
local v = { requestFunction = HttpRequest.requestFunctions.RequestInternal, maxRetryCount = 0 }
local maxRetryCount

if FFlagLuaAppDefaultHttpRetry then
	maxRetryCount = game:DefineFastInt("BugReportingHttpRetryCount", 4)
end

v.maxRetryCount = maxRetryCount
local networking = config(v)

return {
	bugReporterService = BugReporterService,
	guiService = GuiService,
	loggingProtocol = LoggingProtocol.default,
	logReporterService = LogReporterService,
	runService = RunService,
	safetyService = SafetyService,
	userInputService = UserInputService,
	voiceChatService = VoiceChatService,
	systemInfoProtocol = systemInfoProtocol.default,
	localPlayer = Players.LocalPlayer,
	getPlaceId = getPlaceId,
	networking = networking,
	makeLogger = makeBugReporterLogger
}
