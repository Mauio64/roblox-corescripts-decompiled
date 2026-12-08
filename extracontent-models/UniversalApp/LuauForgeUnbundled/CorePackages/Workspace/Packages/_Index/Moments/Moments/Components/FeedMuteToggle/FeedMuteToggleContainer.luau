local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local FeedMuteToggleView = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/FeedMuteToggleView")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/getFeedMuteVariant")
local MomentContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentContext")
local useFeedMuteButtonImpression = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/useFeedMuteButtonImpression")
local useFeedMuteToggleViewModel = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/useFeedMuteToggleViewModel")

local function FeedMuteToggleContainer(p2)
	local v5 = MomentContext.useMoment()
	local v6 = useFeedMuteToggleViewModel(p2.placement, v5.momentId)
	useFeedMuteButtonImpression(p2.placement, v5.momentId, p2.placement == "UnderMore" and "feedMuteToggle" or nil)

	return React.createElement(FeedMuteToggleView, {
		isMuted = v6.isMuted,
		onActivated = v6.onActivated,
		placement = p2.placement,
		LayoutOrder = p2.LayoutOrder
	})
end

return FeedMuteToggleContainer
