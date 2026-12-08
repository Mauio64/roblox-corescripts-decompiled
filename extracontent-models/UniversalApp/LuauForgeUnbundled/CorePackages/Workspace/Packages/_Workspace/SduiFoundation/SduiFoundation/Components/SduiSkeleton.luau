local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/Foundation")
require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiCompat")

local skeleton = Foundation.Skeleton

local function SduiSkeleton(props)
	return React.createElement(skeleton, {
		radius = props.radius,
		Size = props.size,
		LayoutOrder = props.layoutOrder,
		AnchorPoint = props.anchorPoint,
		Position = props.position,
		Visible = props.visible,
		ZIndex = props.zIndex,
		testId = props.testId
	})
end

return React.memo(SduiSkeleton)
