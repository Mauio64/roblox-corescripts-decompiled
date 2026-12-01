local VideoUtils = script:FindFirstAncestor("VideoUtils")
local parent = VideoUtils.Parent

local ViewportVideoAutoplayMode = require(VideoUtils.ViewportVideoAutoplayMode)
local VideoPlaybackCoordinator = require(VideoUtils.VideoPlaybackCoordinator)
local VideoPlaybackDetectionMethod = require(VideoUtils.VideoPlaybackDetectionMethod)
local ViewportVideoAutoplayController = require(VideoUtils.ViewportVideoAutoplayController)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppVideoAutoplayFeedElection = SharedFlags.FFlagLuaAppVideoAutoplayFeedElection
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppOneByTwoHoverIdleAutoplay = SharedFlags2.FFlagLuaAppOneByTwoHoverIdleAutoplay
local SharedFlags3 = require(parent.SharedFlags)
local FFlagLuaAppSduiSearchResultsVideoPreview = SharedFlags3.FFlagLuaAppSduiSearchResultsVideoPreview

local FeedVideoPlaybackContext = {}
FeedVideoPlaybackContext.__index = FeedVideoPlaybackContext

function FeedVideoPlaybackContext.new(flag: boolean?, flag2: boolean?, p, p2)
	local videoPlaybackCoordinator = VideoPlaybackCoordinator.new()
	local v = nil

	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		if p == VideoPlaybackDetectionMethod.Viewport then
			v = ViewportVideoAutoplayMode.AutoplayAllCandidates
		elseif p == VideoPlaybackDetectionMethod.Hover then
			v = ViewportVideoAutoplayMode.UserIntentWithSelectiveAutoplay
		end
	end

	local viewportVideoAutoplayController

	if FFlagLuaAppOneByTwoHoverIdleAutoplay and v ~= nil then
		local new = ViewportVideoAutoplayController.new
		local v2

		if FFlagLuaAppVideoAutoplayFeedElection then
			v2 = flag2
		end

		local v3

		if FFlagLuaAppSduiSearchResultsVideoPreview then
			v3 = p2
		end

		viewportVideoAutoplayController = new(videoPlaybackCoordinator, v2, v, v3)
	end

	if flag then
		local new = ViewportVideoAutoplayController.new

		if not FFlagLuaAppVideoAutoplayFeedElection then
			flag2 = nil
		end

		if not FFlagLuaAppSduiSearchResultsVideoPreview then
			p2 = nil
		end

		viewportVideoAutoplayController = new(videoPlaybackCoordinator, flag2, nil, p2)
	end

	local v2 = {
		videoPlaybackCoordinator = videoPlaybackCoordinator,
		viewportVideoAutoplayController = viewportVideoAutoplayController
	}

	setmetatable(v2, FeedVideoPlaybackContext)

	return v2
end

return FeedVideoPlaybackContext
