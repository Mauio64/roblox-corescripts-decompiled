local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local FFlagMomentsFixOverlayRemountImpressions = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsFixOverlayRemountImpressions")
local MomentImpressionMemory = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentImpressionMemory")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/getFeedMuteVariant")
local useIsSettledActiveMoment = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/useIsSettledActiveMoment")

local eventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent

local function useFeedMuteButtonImpression(p2, p3, p4)
	local v5 = useIsSettledActiveMoment()

	local v6 = if FFlagMomentsFixOverlayRemountImpressions and p4 ~= nil then MomentImpressionMemory.useImpressionRef(p4) else React.useRef(false)

	React.useEffect(function()
		local current = v6.current
		v6.current = v5

		if v5 and not current then
			fireAnalyticsEvent(eventNames.FeedMuteButtonImpression, {
				placement = p2,
				momentId = p3
			})
		end
	end, { v5, p2, p3 })
end

return useFeedMuteButtonImpression
