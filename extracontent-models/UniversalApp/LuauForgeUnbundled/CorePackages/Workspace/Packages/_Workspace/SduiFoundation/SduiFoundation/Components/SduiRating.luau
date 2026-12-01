local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/React")

local chipSize = Foundation.Enums.ChipSize
local rating = Foundation.Rating
local ratingValue = Foundation.Enums.RatingValue

local function noop() end

local function SduiRating(props)
	local createElement = React.createElement
	local v6 = {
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

	local v7 = if props.size then chipSize[props.size] else nil
	v6.size = v7
	v6.value = props.value or ratingValue.None
	v6.onThumbUp = props.onThumbUp or noop
	v6.onThumbDown = props.onThumbDown or noop
	v6.Selectable = props.selectable
	v6.testId = props.testId
	v6.AnchorPoint = props.anchorPoint
	v6.LayoutOrder = props.layoutOrder
	v6.Position = props.position
	v6.Visible = props.visible
	v6.ZIndex = props.zIndex
	return createElement(rating, v6)
end

return React.memo(SduiRating)
