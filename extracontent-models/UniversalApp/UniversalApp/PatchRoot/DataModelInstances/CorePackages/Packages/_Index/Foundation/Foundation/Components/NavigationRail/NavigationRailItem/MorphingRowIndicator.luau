local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local StatusIndicator = require(Foundation.Components.StatusIndicator)
require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function MorphingRowIndicator(props)
	local v = useTokens()
	local value = props.indicator and props.indicator.value
	local badge

	if value == nil then
		if props.indicator ~= nil then
			badge = React.createElement(StatusIndicator, {
				variant = StatusIndicatorVariant.Emphasis,
				mask = props.mask,
				testId = props.testId
			})
		end
	else
		badge = React.createElement(StatusIndicator, {
			value = value,
			max = 99,
			variant = StatusIndicatorVariant.Emphasis,
			size = props.size,
			mask = props.mask,
			testId = props.testId
		})
	end

	if badge == nil then
		return nil
	end

	local createElement = React.createElement
	local v2 = { GroupTransparency = props.transparency, padding = 0, tag = "auto-xy" }
	local padding

	if props.mask ~= nil then
		padding = v.Stroke.Thicker
	end

	v2.padding = padding
	return (createElement(View, v2, { Badge = badge }))
end

return MorphingRowIndicator
