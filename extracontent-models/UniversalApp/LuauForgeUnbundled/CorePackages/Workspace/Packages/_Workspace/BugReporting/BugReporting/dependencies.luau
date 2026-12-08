local fFlagLuaAppDefaultHttpRetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SharedFlags").FFlagLuaAppDefaultHttpRetry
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

local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/LoggingProtocol")
local systemInfoProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SystemInfoProtocol").SystemInfoProtocol
local HttpRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/HttpRequest")
local makeBugReporterLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/analytics/makeBugReporterLogger")

local function getPlaceId()
	return game.PlaceId
end

local config = HttpRequest.config
local v5 = {
	requestFunction = HttpRequest.requestFunctions.RequestInternal,
	maxRetryCount = 0
}
local v6 = if fFlagLuaAppDefaultHttpRetry then game:DefineFastInt("BugReportingHttpRetryCount", 4) else nil
v5.maxRetryCount = v6
local v7 = config(v5)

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
	networking = v7,
	makeLogger = makeBugReporterLogger
}
