local ExperienceService = game:GetService("ExperienceService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local parent = VideoUtils.Parent

local React = require(parent.React)
local Responsive = require(parent.Responsive)
local Navigation = require(parent.Navigation)
local useNavigationFocus = Navigation.useNavigationFocus

local Enums = require(VideoUtils.Analytics.Enums)
local VideoEndReason = Enums.VideoEndReason
local FeedVideoPlaybackContext = require(script.Parent.FeedVideoPlaybackContext)
require(script.Parent.VideoPlaybackDetectionMethod)
require(script.Parent.ViewportVideoAutoplayController)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSuppressVideoDetectorDuringScroll = SharedFlags.FFlagLuaAppSuppressVideoDetectorDuringScroll
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppVideoAutoplayFeedElection = SharedFlags2.FFlagLuaAppVideoAutoplayFeedElection
local SharedFlags3 = require(parent.SharedFlags)
local FFlagLuaAppOneByTwoHoverIdleAutoplay = SharedFlags3.FFlagLuaAppOneByTwoHoverIdleAutoplay
local SharedFlags4 = require(parent.SharedFlags)
local FFlagLuaAppSduiSearchResultsVideoPreview = SharedFlags4.FFlagLuaAppSduiSearchResultsVideoPreview
local SharedFlags5 = require(parent.SharedFlags)
local FFlagLuaAppVideoAutoplayPause = SharedFlags5.FFlagLuaAppVideoAutoplayPause
local SharedFlags6 = require(parent.SharedFlags)
local FFlagEnableOnScreenAPIIntegration = SharedFlags6.FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen

if FFlagEnableOnScreenAPIIntegration then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	useIsRouteOnScreen = RobloxAppNavigation.useIsRouteOnScreen
else
	useIsRouteOnScreen = nil
end

local function useFeedVideoPlaybackContext(flag: boolean?, flag2: boolean?, p, p2, flag3: boolean?, flag4: boolean?)
	local v

	if FFlagEnableOnScreenAPIIntegration then
		v = useIsRouteOnScreen()
	else
		v = useNavigationFocus()
	end

	local v2

	if FFlagLuaAppSuppressVideoDetectorDuringScroll then
		v2 = Responsive.usePreferredInput() == Responsive.Input.Touch
	else
		v2 = nil
	end

	local state, setState

	if FFlagLuaAppSuppressVideoDetectorDuringScroll then
		state, setState = React.useState(false)
	else
		setState = nil
	end

	local v3 = FFlagLuaAppVideoAutoplayPause and flag3 == true and true or nil
	local v4

	if FFlagLuaAppVideoAutoplayPause and v3 then
		v4 = false
	else
		v4 = not v
	end

	local v5 = FFlagLuaAppSuppressVideoDetectorDuringScroll and state == true
	local useMemo = React.useMemo
	local function fn()
		local new = FeedVideoPlaybackContext.new
		local v6

		if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
			v6 = flag
		end

		local v7

		if FFlagLuaAppVideoAutoplayFeedElection then
			v7 = flag2
		end

		local v8

		if FFlagLuaAppOneByTwoHoverIdleAutoplay then
			v8 = p
		end

		local v9

		if FFlagLuaAppSduiSearchResultsVideoPreview then
			v9 = p2
		end

		return new(v6, v7, v8, v9)
	end

	local v6 = if FFlagLuaAppOneByTwoHoverIdleAutoplay then p else flag
	local v7

	if FFlagLuaAppVideoAutoplayFeedElection then
		v7 = flag2
	end

	local v8

	if FFlagLuaAppSduiSearchResultsVideoPreview then
		v8 = p2
	end

	local v9 = useMemo(fn, { v6, v7, v8 })

	local useMemo2 = React.useMemo
	local function fn2()
		if v4 or FFlagLuaAppSuppressVideoDetectorDuringScroll and v5 then
			return (setmetatable({
				videoPlaybackCoordinator = v9.videoPlaybackCoordinator,
				viewportVideoAutoplayController = v9.viewportVideoAutoplayController,
				disablePlayback = (not FFlagLuaAppSuppressVideoDetectorDuringScroll or v4) and true or nil,
				disableDetectors = FFlagLuaAppSuppressVideoDetectorDuringScroll and v5 and true or nil
			}, FeedVideoPlaybackContext))
		end

		return v9
	end

	local v10

	if FFlagLuaAppSuppressVideoDetectorDuringScroll then
		v10 = v5
	end

	local v11 = useMemo2(fn2, { v9, v4, v10 })

	if FFlagLuaAppVideoAutoplayPause then
		local v12

		if flag4 == true then
			v12 = true
		elseif v3 == true then
			v12 = not v
		else
			v12 = false
		end

		React.useEffect(function()
			local viewportVideoAutoplayController = v9.viewportVideoAutoplayController

			if viewportVideoAutoplayController then
				viewportVideoAutoplayController:setPaused(v12)
			end
		end, { v9.viewportVideoAutoplayController, v12 })
	end

	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		React.useEffect(function()
			local viewportVideoAutoplayController = v9.viewportVideoAutoplayController

			if
				v
				and viewportVideoAutoplayController
				and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
			then
				viewportVideoAutoplayController:scheduleUpdateWinner("Y", nil, true)
			end
		end, { v9.viewportVideoAutoplayController, v })
	end

	local useCallback = React.useCallback
	local function fn3()
		if v11.viewportVideoAutoplayController then
			if FFlagLuaAppSuppressVideoDetectorDuringScroll then
				v11.viewportVideoAutoplayController:setSuppressDetectorsDuringScroll(v2 == true)
			end

			v11.viewportVideoAutoplayController:onScrollStart()
		end

		if FFlagLuaAppSuppressVideoDetectorDuringScroll and v2 and setState then
			setState(true)
		end
	end

	local viewportVideoAutoplayController = v11.viewportVideoAutoplayController
	local v12

	if FFlagLuaAppSuppressVideoDetectorDuringScroll then
		v12 = v2
	end

	local v13 = useCallback(fn3, { viewportVideoAutoplayController, v12 })

	local v14 = React.useCallback(function(p3: number)
		if FFlagLuaAppSuppressVideoDetectorDuringScroll and setState then
			setState(false)
		end

		if v11.viewportVideoAutoplayController then
			v11.viewportVideoAutoplayController:onScrollSettled("Y", p3, nil)
		end
	end, { v11.viewportVideoAutoplayController })

	if FFlagLuaAppSuppressVideoDetectorDuringScroll then
		React.useEffect(function()
			local viewportVideoAutoplayController2 = v11.viewportVideoAutoplayController

			if viewportVideoAutoplayController2 and v2 then
				local onHideConnection = AppLifecycleObserverService.OnHide:Connect(function()
					viewportVideoAutoplayController2:reset(VideoEndReason.AppBackgrounded)
				end)
				local connection = ExperienceService:RegisterForExperienceJoin(function()
					viewportVideoAutoplayController2:reset(VideoEndReason.ExperienceLaunched)
				end)

				return function()
					onHideConnection:Disconnect()
					connection:Disconnect()
				end
			end
		end, { v11.viewportVideoAutoplayController, v2 })
	end

	return v11, v13, v14
end

return useFeedVideoPlaybackContext
