local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/React")

local statusIndicator = Foundation.StatusIndicator
local statusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

local function SduiStatusIndicator(props)
	local v5 = if props.variant then statusIndicatorVariant[props.variant] else nil

	local value = props.value

	if value == nil then
		return React.createElement(statusIndicator, {
			variant = v5,
			shape = props.shape,
			size = props.size,
			mask = props.mask,
			testId = props.testId,
			AnchorPoint = props.anchorPoint,
			LayoutOrder = props.layoutOrder,
			Position = props.position,
			Visible = props.visible,
			ZIndex = props.zIndex
		})
	end

	return React.createElement(statusIndicator, {
		variant = v5,
		value = value,
		max = props.max,
		size = props.size,
		mask = props.mask,
		testId = props.testId,
		AnchorPoint = props.anchorPoint,
		LayoutOrder = props.layoutOrder,
		Position = props.position,
		Visible = props.visible,
		ZIndex = props.zIndex
	})
end

return React.memo(SduiStatusIndicator)
