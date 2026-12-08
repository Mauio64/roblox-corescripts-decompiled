local parent = script:FindFirstAncestor("ProgressLoading").Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local RatingBadgeView = require(script.Parent.RatingBadgeView)
require(script.Parent.RatingDisplayTypes)
local useRatingBadgeViewModel = require(script.Parent.useRatingBadgeViewModel)

local function RatingBadgeSlot(props)
	local controller = props.ratingDisplay.controller
	local v = SignalsReact.useSignalState(controller.getPhase)
	local compact = SignalsReact.useSignalState(props.ratingDisplay.getCompact)
	local v2 = useRatingBadgeViewModel(controller)

	local content = v2.content

	if content and v ~= "Resolving" and v ~= "Suppressed" and v ~= "Aborted" then
		return React.createElement(RatingBadgeView, {
			variant = props.variant,
			compact = compact,
			content = content,
			onPresented = v2.onPresented,
			rootRef = props.rootRef,
			LayoutOrder = props.LayoutOrder,
			AnchorPoint = props.AnchorPoint,
			Position = props.Position
		})
	end

	return nil
end

return React.memo(RatingBadgeSlot)
