local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/BuilderIcons")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostStatusBadge/PostStatusBadgeView")
local usePendingMomentRecord = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/usePendingMomentRecord")
local usePostFeedbackStrings = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/usePostFeedbackStrings")

local fFlagMomentsPostFeedbackM2 = SharedFlags.FFlagMomentsPostFeedbackM2

local function usePostStatusBadgeViewModel(p2)
	local v5 = usePendingMomentRecord(p2.momentId)
	local status = v5 ~= nil and (v5.status or "Posting") or nil
	local v6 = usePostFeedbackStrings()

	if status == "Moderated" then
		local v7 = { label = v6.moderatedBadge, icon = 0, ZIndex = 0 }
		local v8 = if fFlagMomentsPostFeedbackM2 then BuilderIcons.Icon.TriangleExclamation else nil
		v7.icon = v8
		v7.ZIndex = p2.ZIndex
		return v7
	elseif status == "Posting" then
		return { label = v6.postingBadge, ZIndex = p2.ZIndex }
	else
		return nil
	end
end

return usePostStatusBadgeViewModel
