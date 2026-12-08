local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")

local module3 = require("@luauforge/bundled/eXL")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local useDeferredAvatarMomentViewModel = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/AvatarMoment/useDeferredAvatarMomentViewModel")
local fFlagMomentsDeferAvatarPostsHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags").FFlagMomentsDeferAvatarPostsHydration

local function DeferredAvatarMomentContainer(p2)
	local v5 = if fFlagMomentsDeferAvatarPostsHydration then useDeferredAvatarMomentViewModel(p2.item) else nil

	if v5 == nil or fFlagMomentsDeferAvatarPostsHydration and v5.item == nil then
		return React.createElement(MomentsCommon.Media.MomentMediaView, {
			momentId = p2.item.moment.momentId,
			showLoadingSkeleton = true,
			suppressTapToToggle = true
		})
	end

	return React.createElement(module3, { index = p2.index, item = v5.item })
end

return DeferredAvatarMomentContainer
