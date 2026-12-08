local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/getFeedMuteVariant")
local GetMomentsPreferencesStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsPreferencesStore")

local eventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent

local function useFeedMuteToggleViewModel(p2, p3)
	local v5 = GetMomentsPreferencesStore(false)
	local v6 = SignalsReact.useSignalState(v5.getFeedGlobalMute)

	return {
		isMuted = v6,
		onActivated = React.useCallback(function()
			local v8 = if v6 then eventNames.FeedUnmuteButtonPressed else eventNames.FeedMuteButtonPressed
			fireAnalyticsEvent(v8, { placement = p2, momentId = p3 })

			v5.toggleFeedGlobalMute()
		end, { v6, p2, p3, v5 })
	}
end

return useFeedMuteToggleViewModel
