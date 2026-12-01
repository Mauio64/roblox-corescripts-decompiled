local parent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

local function SduiStatusIndicator(props)
	local variant

	if props.variant then
		variant = StatusIndicatorVariant[props.variant]
	end

	local value = props.value

	if value == nil then
		return React.createElement(StatusIndicator, {
			variant = variant,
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

	return React.createElement(StatusIndicator, {
		variant = variant,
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
