local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local MomentsCommon = require(parent.MomentsCommon)
local React = require(parent.React)

local FFlagMomentsFixOverlayRemountImpressions = require(Moments.Flags.FFlagMomentsFixOverlayRemountImpressions)
local MomentImpressionMemory = require(Moments.Components.Feed.Items.Moment.MomentImpressionMemory)
require(script.Parent.getFeedMuteVariant)
local useIsSettledActiveMoment = require(script.Parent.useIsSettledActiveMoment)

local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent

local function useFeedMuteButtonImpression(placement, momentId: string, p: string?)
	local current2 = useIsSettledActiveMoment()
	local v

	if FFlagMomentsFixOverlayRemountImpressions and p ~= nil then
		v = MomentImpressionMemory.useImpressionRef(p)
	else
		v = React.useRef(false)
	end

	React.useEffect(function()
		local current = v.current
		v.current = current2

		if current2 and not current then
			fireAnalyticsEvent(EventNames.FeedMuteButtonImpression, {
				placement = placement,
				momentId = momentId
			})
		end
	end, { current2, placement, momentId })
end

return useFeedMuteButtonImpression
