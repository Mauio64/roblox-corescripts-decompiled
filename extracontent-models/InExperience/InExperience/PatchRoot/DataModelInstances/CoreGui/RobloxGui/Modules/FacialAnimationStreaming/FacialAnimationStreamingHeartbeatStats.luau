local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol)
local default = LoggingProtocol.default
local MockableProxyServices = require(CorePackages.Workspace.Packages.MockableProxyServices)

local FFlagFacialAnimationStreamingUseExtractedModules = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingUseExtractedModules)
local v

if FFlagFacialAnimationStreamingUseExtractedModules then
	v = MockableProxyServices.Players
else
	v = game:GetService("Players")
end

local v2

if FFlagFacialAnimationStreamingUseExtractedModules then
	v2 = MockableProxyServices.RbxAnalyticsService
else
	v2 = game:GetService("RbxAnalyticsService")
end

local v3

if FFlagFacialAnimationStreamingUseExtractedModules then
	v3 = MockableProxyServices.FaceAnimatorService
else
	v3 = game:GetService("FaceAnimatorService")
end

local GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec = require(RobloxGui.Modules.Flags.GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec)

local engineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")

local AvatarChatHeartbeatStats = require(script.Parent.RobloxTelemetryConfigs.AvatarChatHeartbeatStats)

local flag = false

local v4 = { None = 0, AudioOnly = 1, VideoOnly = 2, AudioVideo = 3 }

local trackingMode = v4.None
local v5 = {}
local v6 = nil

local v7 = {}

local _ = {
	VideoAnimationEnabled = "videoAnimationEnabled",
	AudioAnimationEnabled = "audioAnimationEnabled"
}

local function updateTrackingTimes() -- 2 equivalent calls inferred from this helper
	local now = os.clock()

	if v6 then
		local v8 = now - v6
		v5[trackingMode] += v8
	end

	v6 = now
end

local function reportHeartbeat()
	local v8 = {
		pid = tostring(game.PlaceId),
		sessionid = v2:GetSessionId(),
		userid = tostring(v.LocalPlayer.UserId),
		universeid = tostring(game.GameId)
	}

	if engineFeature then
		v8.playSessionId = v2:GetPlaySessionId()
	end

	v8.trackingMode = trackingMode
	updateTrackingTimes() -- inferred equivalent call

	for k, v9 in v5 do
		v8[tostring(k)] = v9
		v5[k] = 0
	end

	default:logRobloxTelemetryEvent(AvatarChatHeartbeatStats, nil, v8)
end

local function startHeartbeat() -- 1 equivalent call inferred from this helper
	local fIntFacialAnimationStreamingHeartbeatStatsIntervalSec = GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec()

	if fIntFacialAnimationStreamingHeartbeatStatsIntervalSec > 0 and not flag then
		flag = true
		task.spawn(function()
			while flag do
				reportHeartbeat()
				task.wait(fIntFacialAnimationStreamingHeartbeatStatsIntervalSec)
			end

			flag = false
		end)
	end
end

local function updateTrackingMode() -- 1 equivalent call inferred from this helper
	updateTrackingTimes() -- inferred equivalent call

	if v3.VideoAnimationEnabled and v3.AudioAnimationEnabled then
		trackingMode = v4.AudioVideo
	elseif v3.VideoAnimationEnabled then
		trackingMode = v4.VideoOnly
	elseif v3.AudioAnimationEnabled then
		trackingMode = v4.AudioOnly
	else
		trackingMode = v4.None
	end
end

local FacialAnimationStreamingHeartbeatStats = {}

function FacialAnimationStreamingHeartbeatStats.Initialize()
	if GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec() <= 0 then
		return
	end

	for _, v8 in v4 do
		v5[v8] = 0
	end

	v7.videoAnimationEnabled = v3:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(function()
		local now = os.clock()

		if v6 then
			local v8 = now - v6
			v5[trackingMode] += v8
		end

		v6 = now

		if v3.VideoAnimationEnabled and v3.AudioAnimationEnabled then
			trackingMode = v4.AudioVideo
		elseif v3.VideoAnimationEnabled then
			trackingMode = v4.VideoOnly
		elseif v3.AudioAnimationEnabled then
			trackingMode = v4.AudioOnly
		else
			trackingMode = v4.None
		end
	end)

	v7.audioAnimationEnabled = v3:GetPropertyChangedSignal("AudioAnimationEnabled"):Connect(function()
		local now = os.clock()

		if v6 then
			local v8 = now - v6
			v5[trackingMode] += v8
		end

		v6 = now

		if v3.VideoAnimationEnabled and v3.AudioAnimationEnabled then
			trackingMode = v4.AudioVideo
		elseif v3.VideoAnimationEnabled then
			trackingMode = v4.VideoOnly
		elseif v3.AudioAnimationEnabled then
			trackingMode = v4.AudioOnly
		else
			trackingMode = v4.None
		end
	end)
	updateTrackingMode() -- inferred equivalent call
	startHeartbeat() -- inferred equivalent call
end

function FacialAnimationStreamingHeartbeatStats.Cleanup()
	if GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec() <= 0 then
		return
	end

	for _, connection in pairs(v7) do
		if connection then
			connection:Disconnect()
		end
	end

	table.clear(v7)

	flag = false
end

return FacialAnimationStreamingHeartbeatStats
