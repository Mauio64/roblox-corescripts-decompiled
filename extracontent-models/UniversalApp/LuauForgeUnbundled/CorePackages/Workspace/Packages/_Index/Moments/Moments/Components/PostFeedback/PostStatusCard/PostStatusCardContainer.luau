local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")

local PostStatusCardView = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostStatusCard/PostStatusCardView")
local usePostStatusCardViewModel = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostStatusCard/usePostStatusCardViewModel")
local useHidePostStatusToast = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostStatusToast/useHidePostStatusToast")

local fFlagMomentsHidePostStatusToast = SharedFlags.FFlagMomentsHidePostStatusToast
local fFlagMomentsPostFeedbackM2 = SharedFlags.FFlagMomentsPostFeedbackM2

local v5 = if fFlagMomentsPostFeedbackM2 then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostOutcome/useHandlePostOutcomeToast") else nil

local function PostStatusCardContainer()
	if fFlagMomentsHidePostStatusToast then
		useHidePostStatusToast()
	end

	if fFlagMomentsPostFeedbackM2 then
		v5()
	end

	local v6 = usePostStatusCardViewModel()

	if v6 == nil then
		return nil
	end

	return React.createElement(PostStatusCardView, v6)
end

return PostStatusCardContainer
