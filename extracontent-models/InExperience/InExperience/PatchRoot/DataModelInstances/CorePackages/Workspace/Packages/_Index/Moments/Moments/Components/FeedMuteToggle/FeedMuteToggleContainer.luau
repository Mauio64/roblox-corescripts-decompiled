local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)

local FeedMuteToggleView = require(script.Parent.FeedMuteToggleView)
require(script.Parent.getFeedMuteVariant)
local MomentContext = require(Moments.Components.Feed.Items.Moment.MomentContext)
local useFeedMuteButtonImpression = require(script.Parent.useFeedMuteButtonImpression)
local useFeedMuteToggleViewModel = require(script.Parent.useFeedMuteToggleViewModel)

local function FeedMuteToggleContainer(p)
	local v = MomentContext.useMoment()
	local v2 = useFeedMuteToggleViewModel(p.placement, v.momentId)
	useFeedMuteButtonImpression(p.placement, v.momentId, p.placement == "UnderMore" and "feedMuteToggle" or nil)

	return React.createElement(FeedMuteToggleView, {
		isMuted = v2.isMuted,
		onActivated = v2.onActivated,
		placement = p.placement,
		LayoutOrder = p.LayoutOrder
	})
end

return FeedMuteToggleContainer
