local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/React")

local statusBadge = Foundation.StatusBadge

local function SduiStatusBadge(props)
	return React.createElement(statusBadge, {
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
