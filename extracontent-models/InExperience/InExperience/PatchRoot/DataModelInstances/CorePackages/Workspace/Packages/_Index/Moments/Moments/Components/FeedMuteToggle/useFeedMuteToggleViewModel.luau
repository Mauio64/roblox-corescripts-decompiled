local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local MomentsCommon = require(parent.MomentsCommon)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

require(script.Parent.getFeedMuteVariant)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)

local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent

local function useFeedMuteToggleViewModel(placement, momentId: string)
	local momentsPreferencesStore = GetMomentsPreferencesStore(false)
	local isMuted = SignalsReact.useSignalState(momentsPreferencesStore.getFeedGlobalMute)

	return {
		isMuted = isMuted,
		onActivated = React.useCallback(function()
			local v

			if isMuted then
				v = EventNames.FeedUnmuteButtonPressed
			else
				v = EventNames.FeedMuteButtonPressed
			end

			fireAnalyticsEvent(v, { placement = placement, momentId = momentId })

			momentsPreferencesStore.toggleFeedGlobalMute()
		end, { isMuted, placement, momentId, momentsPreferencesStore })
	}
end

return useFeedMuteToggleViewModel
