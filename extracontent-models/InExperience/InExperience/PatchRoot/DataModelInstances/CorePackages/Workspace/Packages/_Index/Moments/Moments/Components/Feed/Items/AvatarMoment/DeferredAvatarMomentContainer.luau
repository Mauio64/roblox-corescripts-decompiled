local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local MomentsCommon = require(parent.MomentsCommon)

local AvatarMomentContainer = require(script.Parent.AvatarMomentContainer)
require(Moments.Components.Feed.FeedTypes)
local useDeferredAvatarMomentViewModel = require(script.Parent.useDeferredAvatarMomentViewModel)
local SharedFlags = require(parent.SharedFlags)
local FFlagMomentsDeferAvatarPostsHydration = SharedFlags.FFlagMomentsDeferAvatarPostsHydration

local function DeferredAvatarMomentContainer(p)
	local v

	if FFlagMomentsDeferAvatarPostsHydration then
		v = useDeferredAvatarMomentViewModel(p.item)
	end

	if v == nil or FFlagMomentsDeferAvatarPostsHydration and v.item == nil then
		return React.createElement(MomentsCommon.Media.MomentMediaView, {
			momentId = p.item.moment.momentId,
			showLoadingSkeleton = true,
			suppressTapToToggle = true
		})
	end

	return React.createElement(AvatarMomentContainer, { index = p.index, item = v.item })
end

return DeferredAvatarMomentContainer
