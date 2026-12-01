local parent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local ChipSize = Foundation.Enums.ChipSize
local Rating = Foundation.Rating
local RatingValue = Foundation.Enums.RatingValue

local function noop() end

local function SduiRating(props)
	local createElement = React.createElement
	local v = {
		text = props.text or "",
		size = 0,
		value = 0,
		onThumbUp = 0,
		onThumbDown = 0,
		Selectable = 0,
		testId = 0,
		AnchorPoint = 0,
		LayoutOrder = 0,
		Position = 0,
		Visible = 0,
		ZIndex = 0
	}
	local size

	if props.size then
		size = ChipSize[props.size]
	end

	v.size = size
	v.value = props.value or RatingValue.None
	v.onThumbUp = props.onThumbUp or noop
	v.onThumbDown = props.onThumbDown or noop
	v.Selectable = props.selectable
	v.testId = props.testId
	v.AnchorPoint = props.anchorPoint
	v.LayoutOrder = props.layoutOrder
	v.Position = props.position
	v.Visible = props.visible
	v.ZIndex = props.zIndex
	return createElement(Rating, v)
end

return React.memo(SduiRating)
