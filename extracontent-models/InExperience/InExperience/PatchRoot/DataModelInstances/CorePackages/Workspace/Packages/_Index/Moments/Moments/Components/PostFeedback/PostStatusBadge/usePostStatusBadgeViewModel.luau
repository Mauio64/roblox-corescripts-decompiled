local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local BuilderIcons = require(parent.BuilderIcons)
local SharedFlags = require(parent.SharedFlags)

require(script.Parent.PostStatusBadgeView)
local usePendingMomentRecord = require(Moments.Components.PostFeedback.usePendingMomentRecord)
local usePostFeedbackStrings = require(Moments.Components.PostFeedback.usePostFeedbackStrings)

local FFlagMomentsPostFeedbackM2 = SharedFlags.FFlagMomentsPostFeedbackM2

local function usePostStatusBadgeViewModel(p)
	local v = usePendingMomentRecord(p.momentId)
	local status = v ~= nil and (v.status or "Posting") or nil
	local v2 = usePostFeedbackStrings()

	if status == "Moderated" then
		local v3 = { label = v2.moderatedBadge, icon = 0, ZIndex = 0 }
		local icon

		if FFlagMomentsPostFeedbackM2 then
			icon = BuilderIcons.Icon.TriangleExclamation
		end

		v3.icon = icon
		v3.ZIndex = p.ZIndex
		return v3
	elseif status == "Posting" then
		return { label = v2.postingBadge, ZIndex = p.ZIndex }
	else
		return nil
	end
end

return usePostStatusBadgeViewModel
