local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/AppCommonLib")
local ArgCheck = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/ArgCheck")
local signal = AppCommonLib.Signal

require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/Analytics/VideoAnalyticsTypes")
local videoEndReason = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/Analytics/Enums").VideoEndReason
local getIsInstanceVisible = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/getIsInstanceVisible")

local fFlagLuaAppEdpMediaGalleryFullScreen = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppEdpMediaGalleryFullScreen
local fFlagLuaAppOneByTwoHoverIdleAutoplay = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppOneByTwoHoverIdleAutoplay

local fFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local fFlagPromptsVideoSheetSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagPromptsVideoSheetSupport

local class = {}
class.__index = class

class.preferredFramerateThrottling = false
class.isSettingFramerateThrottleAllowedByPolicy = false

local v5 = 0

local v6 = {}
local count = 0
local v7 = {}
local default = nil

local v8 = if fFlagPromptsVideoSheetSupport then signal.new() else nil
class.exclusiveHoldChanged = v8

function class.new()
	local v9 = {
		changed = signal.new(),
		playingVideoKey = nil,
		currentPlaybackSessionId = nil,
		currentplaybackSessionStartTime = nil,
		videoAnalytics = nil,
		playingVideoItemIndex = nil,
		videoDwellTaskHandles = {}
	}

	setmetatable(v9, class)

	return v9
end

function class:__setRunServiceThrottleFramerateEnabled(p3)
	if not class.isSettingFramerateThrottleAllowedByPolicy then
		return
	end

	RunService:setThrottleFramerateEnabled(p3)
end

function class:isPlaybackAllowed(p3, p4): boolean
	if fFlagLuaAppEdpMediaGalleryFullScreen and p4 or not p3 then
		return false
	end

	return true
end

function class:isPlaybackCandidate(p2, p3, p4, p5, p6)
	if self:isPlaybackAllowed(p2, p3) then
		return getIsInstanceVisible(p4.current, p5, p6)
	end

	return false
end

function class:forcePlayback(p2, p3, p4, p5)
	if self.playingVideoKey == p2 then
		return
	end

	self:__cancelCurrentPlayback(p3, p4, nil, self.videoAnalytics)
	self:requestPlayback(p2, false, 0, p4, p5)
end

function class:requestPlayback(p2, p3, duration, p4, p5)
	if
		fFlagPromptsVideoSheetSupport and self == default and #v6 > 0
		or self.playingVideoKey == p2
		or self.videoDwellTaskHandles[p2] ~= nil
	then
		return
	end

	if not p3 then
		self:__startPlayback(p2, p4, p5)

		return
	end

	local thread = task.delay(duration, function()
		self.videoDwellTaskHandles[p2] = nil
		self:__startPlayback(p2, p4, p5)
	end)

	self.videoDwellTaskHandles[p2] = thread
end

function class:__startPlayback(playingVideoKey, playingVideoItemIndex, videoAnalytics)
	self:__setRunServiceThrottleFramerateEnabled(false)

	if self.playingVideoKey == nil then
		v5 += 1
	end

	self.playingVideoKey = playingVideoKey
	self.currentPlaybackSessionId = HttpService:GenerateGUID(false)
	self.currentPlaybackSessionStartTime = tick()
	self.videoAnalytics = videoAnalytics
	self.playingVideoItemIndex = playingVideoItemIndex

	if videoAnalytics then
		videoAnalytics.reportVideoPlay(playingVideoItemIndex, self.currentPlaybackSessionId)
	end

	self.changed:fire(playingVideoKey)
end

function class:cancelPlayback(p2, p3, p4, p5)
	if self.playingVideoKey == p2 then
		self:__cancelCurrentPlayback(p3, p4, nil, p5)
	elseif self.videoDwellTaskHandles[p2] ~= nil then
		local videoDwellTaskHandle = self.videoDwellTaskHandles[p2]
		task.cancel(videoDwellTaskHandle)
		self.videoDwellTaskHandles[p2] = nil
	end

	if v5 == 0 then
		self:__setRunServiceThrottleFramerateEnabled(class.preferredFramerateThrottling)
	end
end

function class:reset(p2, p3, p4, p5)
	if self.playingVideoKey ~= nil then
		self:__cancelCurrentPlayback(p2, self.playingVideoItemIndex, p4, self.videoAnalytics)
	end

	for k, videoDwellTaskHandle in self.videoDwellTaskHandles do
		if videoDwellTaskHandle ~= nil then
			task.cancel(videoDwellTaskHandle)
		end
	end

	self.videoDwellTaskHandles = {}

	if v5 == 0 then
		self:__setRunServiceThrottleFramerateEnabled(class.preferredFramerateThrottling)
	end

	if fFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and self.onPlaybackReset then
		self.onPlaybackReset(p2, p4)
	end
end

function class:cancelPendingDwells()
	for k, videoDwellTaskHandle in self.videoDwellTaskHandles do
		if videoDwellTaskHandle ~= nil then
			task.cancel(videoDwellTaskHandle)
		end
	end

	self.videoDwellTaskHandles = {}
end

function class:__cancelCurrentPlayback(p2, p3, p4, p5)
	local currentPlaybackSessionStartTime = self.currentPlaybackSessionStartTime

	if p5 then
		local now = tick()
		ArgCheck.assert(currentPlaybackSessionStartTime and currentPlaybackSessionStartTime <= now)

		local v9 = not (currentPlaybackSessionStartTime and currentPlaybackSessionStartTime <= now)
			and -1
			or now - currentPlaybackSessionStartTime

		p5.reportVideoEnd(p3, p2, self.currentPlaybackSessionId, v9, p4)
	end

	if self.playingVideoKey ~= nil then
		v5 -= 1
	end

	self.playingVideoKey = nil
	self.currentPlaybackSessionId = nil
	self.currentPlaybackSessionStartTime = nil
	self.videoAnalytics = nil
	self.playingVideoItemIndex = nil

	if fFlagLuaAppOneByTwoHoverIdleAutoplay then
		self.changed:fire(nil, p2)
	else
		self.changed:fire(nil)
	end
end

function class:setIsSettingFramerateThrottleAllowedByPolicy(isSettingFramerateThrottleAllowedByPolicy)
	class.isSettingFramerateThrottleAllowedByPolicy = isSettingFramerateThrottleAllowedByPolicy
end

function class:setPreferredFramerateThrottling(preferredFramerateThrottling)
	class.preferredFramerateThrottling = preferredFramerateThrottling
end
function class.isAnyPlaying(): boolean
	return v5 > 0
end

local exclusiveCoordinator = nil

local function getExclusiveCoordinator()
	if exclusiveCoordinator == nil then
		exclusiveCoordinator = class.new()
	end

	return exclusiveCoordinator
end

local function notifyFeedPauseHandlers(p2)
	local v9 = {}

	for k in v7 do
		table.insert(v9, k)
	end

	for k, v10 in v9 do
		v10(p2)
	end

	class.exclusiveHoldChanged:fire(p2)
end

function class.isExclusiveHeld()
	return fFlagPromptsVideoSheetSupport and #v6 > 0
end

function class.registerFeedPauseHandler(callback)
	if not fFlagPromptsVideoSheetSupport then
		return function() end
	end

	v7[callback] = true

	if #v6 > 0 then
		callback(true)
	end

	return function()
		v7[callback] = nil
	end
end

function class.acquireExclusivePlayback(p2, onActiveChanged)
	if not fFlagPromptsVideoSheetSupport then
		return function() end
	end

	if exclusiveCoordinator == nil then
		exclusiveCoordinator = class.new()
	end

	local v9 = exclusiveCoordinator

	local v10 = v6[#v6]

	if v10 ~= nil and v10.isActive then
		v10.isActive = false
		v9:cancelPlayback(v10.key, videoEndReason.OverlayTakeover)
		v10.onActiveChanged(false)
	end

	count += 1
	local formatted = `{p2}_{count}`
	local v11 = { key = formatted, onActiveChanged = onActiveChanged, isActive = false }

	table.insert(v6, v11)

	if #v6 == 1 then
		notifyFeedPauseHandlers(true)
		class.default:reset(videoEndReason.OverlayTakeover)
	end

	if v6[#v6] == v11 then
		v11.isActive = true
		v9:requestPlayback(formatted, false, 0)
		onActiveChanged(true)
	end

	local flag = false
	return function()
		if flag then
			return
		end

		flag = true

		local index = table.find(v6, v11)

		if index == nil then
			return
		end

		local v12 = index == #v6
		table.remove(v6, index)

		if v11.isActive then
			v11.isActive = false
			v9:cancelPlayback(formatted, videoEndReason.Unmounted)
		end

		if v12 then
			local v13 = v6[#v6]

			if v13 == nil then
				notifyFeedPauseHandlers(false)
			else
				v13.isActive = true
				v9:requestPlayback(v13.key, false, 0)
				v13.onActiveChanged(true)
			end
		end
	end
end

class.default = class.new()
default = class.default

return class
