local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local SharedFlags = require(parent.SharedFlags)

local PostStatusCardView = require(script.Parent.PostStatusCardView)
local usePostStatusCardViewModel = require(script.Parent.usePostStatusCardViewModel)
local useHidePostStatusToast = require(Moments.Components.PostFeedback.PostStatusToast.useHidePostStatusToast)

local FFlagMomentsHidePostStatusToast = SharedFlags.FFlagMomentsHidePostStatusToast
local FFlagMomentsPostFeedbackM2 = SharedFlags.FFlagMomentsPostFeedbackM2
local useHandlePostOutcomeToast

if FFlagMomentsPostFeedbackM2 then
	useHandlePostOutcomeToast = require(Moments.Components.PostFeedback.PostOutcome.useHandlePostOutcomeToast)
else
	useHandlePostOutcomeToast = nil
end

local function PostStatusCardContainer()
	if FFlagMomentsHidePostStatusToast then
		useHidePostStatusToast()
	end

	if FFlagMomentsPostFeedbackM2 then
		useHandlePostOutcomeToast()
	end

	local v = usePostStatusCardViewModel()

	if v == nil then
		return nil
	end

	return React.createElement(PostStatusCardView, v)
end

return PostStatusCardContainer
