local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local StatusIndicator = require(Foundation.Components.StatusIndicator)
require(Foundation.Components.Types)
local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local getStatusIndicatorMaskWidth = require(Foundation.Components.StatusIndicator.getStatusIndicatorMaskWidth)
local getStatusIndicatorSize = require(Foundation.Components.StatusIndicator.getStatusIndicatorSize)
local joinBindables = require(Foundation.Utility.joinBindables)
local useIconButtonIndicatorVariants = require(script.Parent.useIconButtonIndicatorVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

local ButtonVariant = require(Foundation.Enums.ButtonVariant)
require(Foundation.Enums.ControlState)
local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)
local InputSize = require(Foundation.Enums.InputSize)
require(Foundation.Enums.StateLayerMode)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)

local function IconButtonIndicator(props)
	local v = useTokens()
	local indicator = props.indicator

	local v2 = props.buttonVariant ~= ButtonVariant.Utility
	local v3

	if indicator.isOverMedia == nil then
		v3 = props.buttonVariant == ButtonVariant.OverMedia
	else
		v3 = indicator.isOverMedia
	end

	local kind = indicator.type or IconButtonIndicatorType.Activity
	local value

	if
		kind == IconButtonIndicatorType.Activity
		and (props.buttonSize == InputSize.Medium or props.buttonSize == InputSize.Large)
	then
		value = indicator.value
	end

	local v4 = useIconButtonIndicatorVariants(v, props.buttonSize, v2, props.isCircular, kind, value ~= nil, v3)

	local offset = math.round(v4.offset)

	local v5 = getStatusIndicatorSize(v, v4.size, value ~= nil) / 2 + getStatusIndicatorMaskWidth(v)
	local v6 = math.min(props.buttonRadius, props.buttonHalfSize)
	local v7 = (props.buttonHalfSize - v6) * 1.4142135623730951 + v6
	local v8

	if offset + v5 <= props.buttonHalfSize then
		v8 = offset * 1.4142135623730951 + v5 <= v7
	else
		v8 = false
	end

	local controlState

	if v2 or not v8 then
		controlState = nil
	else
		controlState = props.controlState
	end

	local mask

	if v3 then
		mask = nil
	else
		mask = indicator.mask or v.Color.Surface.Surface_0
	end

	local mask2 = React.useMemo(function()
		if mask == nil or controlState == nil then
			return mask
		end

		return joinBindables({ mask = mask, state = controlState, mode = props.stateLayerMode }, function(data)
			return blendColors(data.mask, getStateLayerStyle(v, data.mode, data.state))
		end)
	end, { v, mask, controlState, props.stateLayerMode })

	local vector2 = Vector2.new(0.5, 0.5)
	local udim = UDim2.new(0.5, offset, 0.5, offset * v4.verticalDirection)
	local formatted = `{props.testId}--indicator`

	if value == nil then
		return (React.createElement(StatusIndicator, {
			variant = StatusIndicatorVariant.Emphasis,
			size = v4.size,
			mask = mask2,
			AnchorPoint = vector2,
			Position = udim,
			ZIndex = 2,
			testId = formatted
		}))
	end

	return (React.createElement(StatusIndicator, {
		value = value,
		max = indicator.max,
		variant = StatusIndicatorVariant.Emphasis,
		size = v4.size,
		mask = mask2,
		AnchorPoint = vector2,
		Position = udim,
		ZIndex = 2,
		testId = formatted
	}))
end

return React.memo(IconButtonIndicator)
