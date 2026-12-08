local ExperienceService = game:GetService("ExperienceService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/React")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/Responsive")
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/Navigation").useNavigationFocus

local videoEndReason = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/Analytics/Enums").VideoEndReason
local FeedVideoPlaybackContext = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/FeedVideoPlaybackContext")
local VideoPlaybackCoordinator = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlaybackCoordinator")
require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlaybackDetectionMethod")
require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportVideoAutoplayController")

local fFlagLuaAppSuppressVideoDetectorDuringScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppSuppressVideoDetectorDuringScroll
local fFlagLuaAppVideoAutoplayFeedElection = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppVideoAutoplayFeedElection
local fFlagLuaAppOneByTwoHoverIdleAutoplay = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppOneByTwoHoverIdleAutoplay
local fFlagLuaAppSduiSearchResultsVideoPreview = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppSduiSearchResultsVideoPreview
local fFlagLuaAppVideoAutoplayPause = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppVideoAutoplayPause
local fFlagPromptsVideoSheetSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagPromptsVideoSheetSupport
local fFlagEnableOnScreenAPIIntegration = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagEnableOnScreenAPIIntegration

local useIsRouteOnScreen = if fFlagEnableOnScreenAPIIntegration then require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/RobloxAppNavigation").useIsRouteOnScreen else nil

local function useFeedVideoPlaybackContext(p2, p3, p4, p5, p6, p7)
	local v5 = if fFlagEnableOnScreenAPIIntegration then useIsRouteOnScreen() else useNavigationFocus()
	local v6

	if fFlagLuaAppSuppressVideoDetectorDuringScroll then
		v6 = Responsive.usePreferredInput() == Responsive.Input.Touch
	else
		v6 = nil
	end

	local state, setState

	if fFlagLuaAppSuppressVideoDetectorDuringScroll then
		state, setState = React.useState(false)
	else
		setState = nil
	end

	local v7 = fFlagLuaAppVideoAutoplayPause and p6 == true and true or nil
	local v8 = not (fFlagLuaAppVideoAutoplayPause and v7) and not v5
	local v9 = fFlagLuaAppSuppressVideoDetectorDuringScroll and state == true
	local useMemo = React.useMemo
	local function fn()
		local new = FeedVideoPlaybackContext.new
		local v10 = if not fFlagLuaAppOneByTwoHoverIdleAutoplay then p2 else nil
		local v11 = if fFlagLuaAppVideoAutoplayFeedElection then p3 else nil
		local v12 = if fFlagLuaAppOneByTwoHoverIdleAutoplay then p4 else nil
		return new(v10, v11, v12, if fFlagLuaAppSduiSearchResultsVideoPreview then p5 else nil)
	end

	local v11 = if fFlagLuaAppOneByTwoHoverIdleAutoplay then p4 else p2
	local v12 = if fFlagLuaAppVideoAutoplayFeedElection then p3 else nil
	local v14 = useMemo(fn, { v11, v12, if fFlagLuaAppSduiSearchResultsVideoPreview then p5 else nil })

	local function fn2()
		if v8 or fFlagLuaAppSuppressVideoDetectorDuringScroll and v9 then
			return (setmetatable({
				videoPlaybackCoordinator = v14.videoPlaybackCoordinator,
				viewportVideoAutoplayController = v14.viewportVideoAutoplayController,
				disablePlayback = (not fFlagLuaAppSuppressVideoDetectorDuringScroll or v8) and true or nil,
				disableDetectors = fFlagLuaAppSuppressVideoDetectorDuringScroll and v9 and true or nil
			}, FeedVideoPlaybackContext))
		end

		return v14
	end

	local v17 = React.useMemo(fn2, {
		v14,
		v8,
		if fFlagLuaAppSuppressVideoDetectorDuringScroll then v9 else nil
	})

	if fFlagLuaAppVideoAutoplayPause then
		local v18 = p7 == true or v7 == true and not v5
		local ref = if fFlagPromptsVideoSheetSupport then React.useRef(v18) else nil

		if fFlagPromptsVideoSheetSupport and ref then
			ref.current = v18
		end

		React.useEffect(function()
			local viewportVideoAutoplayController = v14.viewportVideoAutoplayController

			if viewportVideoAutoplayController then
				local v19 = if fFlagPromptsVideoSheetSupport then v18 or VideoPlaybackCoordinator.isExclusiveHeld() else v18

				viewportVideoAutoplayController:setPaused(v19)
			end
		end, { v14.viewportVideoAutoplayController, v18 })

		if fFlagPromptsVideoSheetSupport then
			React.useEffect(function()
				local viewportVideoAutoplayController = v14.viewportVideoAutoplayController
				local v19 = ref
				return VideoPlaybackCoordinator.registerFeedPauseHandler(function(p8)
					local current = v19.current or p8

					if viewportVideoAutoplayController then
						viewportVideoAutoplayController:setPaused(current)
					elseif current then
						v14.videoPlaybackCoordinator:reset(videoEndReason.OverlayTakeover)
					end
				end)
			end, { v14 })
		end
	end

	if fFlagLuaAppOneByTwoHoverIdleAutoplay then
		React.useEffect(function()
			local viewportVideoAutoplayController = v14.viewportVideoAutoplayController

			if
				v5
				and viewportVideoAutoplayController
				and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
			then
				viewportVideoAutoplayController:scheduleUpdateWinner("Y", nil, true)
			end
		end, { v14.viewportVideoAutoplayController, v5 })
	end

	local function fn3()
		if v17.viewportVideoAutoplayController then
			if fFlagLuaAppSuppressVideoDetectorDuringScroll then
				v17.viewportVideoAutoplayController:setSuppressDetectorsDuringScroll(v6 == true)
			end

			v17.viewportVideoAutoplayController:onScrollStart()
		end

		if fFlagLuaAppSuppressVideoDetectorDuringScroll and v6 and setState then
			setState(true)
		end
	end

	local v20 = React.useCallback(fn3, {
		v17.viewportVideoAutoplayController,
		if fFlagLuaAppSuppressVideoDetectorDuringScroll then v6 else nil
	})

	local v21 = React.useCallback(function(p8)
		if fFlagLuaAppSuppressVideoDetectorDuringScroll and setState then
			setState(false)
		end

		if v17.viewportVideoAutoplayController then
			v17.viewportVideoAutoplayController:onScrollSettled("Y", p8, nil)
		end
	end, { v17.viewportVideoAutoplayController })

	if fFlagLuaAppSuppressVideoDetectorDuringScroll then
		React.useEffect(function()
			local viewportVideoAutoplayController2 = v17.viewportVideoAutoplayController

			if viewportVideoAutoplayController2 and v6 then
				local onHideConnection = AppLifecycleObserverService.OnHide:Connect(function()
					viewportVideoAutoplayController2:reset(videoEndReason.AppBackgrounded)
				end)
				local connection = ExperienceService:RegisterForExperienceJoin(function()
					viewportVideoAutoplayController2:reset(videoEndReason.ExperienceLaunched)
				end)

				return function()
					onHideConnection:Disconnect()
					connection:Disconnect()
				end
			end
		end, { v17.viewportVideoAutoplayController, v6 })
	end

	return v17, v20, v21
end

return useFeedVideoPlaybackContext
