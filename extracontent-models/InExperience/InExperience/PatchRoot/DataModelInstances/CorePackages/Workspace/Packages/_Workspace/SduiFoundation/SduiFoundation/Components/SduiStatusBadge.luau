local parent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local StatusBadge = Foundation.StatusBadge

local function SduiStatusBadge(props)
	return React.createElement(StatusBadge, {
		text = props.text or "",
		variant = props.variant,
		shape = props.shape,
		size = props.size,
		testId = props.testId,
		AnchorPoint = props.anchorPoint,
		LayoutOrder = props.layoutOrder,
		Position = props.position,
		Visible = props.visible,
		ZIndex = props.zIndex
	})
end

return React.memo(SduiStatusBadge)
