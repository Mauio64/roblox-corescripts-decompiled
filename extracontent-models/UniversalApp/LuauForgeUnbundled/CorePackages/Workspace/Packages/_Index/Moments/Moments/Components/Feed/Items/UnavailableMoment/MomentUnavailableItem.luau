local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local useFeed = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedContext").useFeed
local MomentOverlayInsetContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentOverlayInsetContext")
local MomentUnavailableView = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/UnavailableMoment/MomentUnavailableView")
local useIsPagerItemActive = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/VerticalPager").useIsPagerItemActive
local FFlagMomentsFeedAboveNavBar = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsFeedAboveNavBar")
local FFlagMomentsHideNavBarOnScroll = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsHideNavBarOnScroll")

local usePreferences = Foundation.Hooks.usePreferences

local function MomentUnavailableItem(p2)
	local v5 = useFeed()
	local reducedMotion = usePreferences().reducedMotion
	local v6 = MomentOverlayInsetContext.useMomentOverlayInset()

	local v7 = if FFlagMomentsHideNavBarOnScroll then MomentOverlayInsetContext.useMomentOverlayInsetRatio() else nil
	local v8 = FFlagMomentsFeedAboveNavBar and 0 or v6

	if v7 ~= nil then
		v8 = v6
	end

	local v9 = useIsPagerItemActive()

	local scrollToNext = v5.scrollToNext
	local v10 = React.useCallback(function()
		if scrollToNext ~= nil then
			scrollToNext()
		end
	end, { scrollToNext })

	return React.createElement(MomentUnavailableView, {
		LayoutOrder = p2.LayoutOrder,
		isModerated = p2.isModerated,
		onNext = v10,
		animate = v5.isActiveFeed and v5.isPlaybackActive and v9 and not reducedMotion,
		bottomInset = v8,
		bottomInsetRatio = v7
	})
end

return MomentUnavailableItem
