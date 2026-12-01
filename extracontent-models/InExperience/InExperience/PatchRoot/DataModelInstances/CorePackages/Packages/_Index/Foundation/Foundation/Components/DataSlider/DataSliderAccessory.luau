local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

require(parent.BuilderIcons)
local React = require(parent.React)

local Constants = require(Foundation.Constants)
local Icon = require(Foundation.Components.Icon)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

require(Foundation.Enums.DataSliderAccessoryPlacement)

require(script.Parent.getDataSliderAccessoryForm)

local useDataSliderAccessoryVariants = require(script.Parent.useDataSliderAccessoryVariants)

local function DataSliderAccessory(props)
	local v = useDataSliderAccessoryVariants(useTokens(), props.placement, props.position)
	local icon

	if props.form == "Icon" or props.text == nil then
		icon = props.icon
	end

	local createElement = React.createElement
	local v2 = { tag = v.container.tag, GroupTransparency = 0, LayoutOrder = 0, testId = 0 }
	local groupTransparency

	if props.isDisabled then
		groupTransparency = Constants.DISABLED_TRANSPARENCY
	end

	v2.GroupTransparency = groupTransparency
	v2.LayoutOrder = props.LayoutOrder
	v2.testId = props.testId
	local icon2

	if icon then
		icon2 = React.createElement(Icon, {
			name = icon,
			variant = props.iconVariant,
			LayoutOrder = 1,
			testId = `{props.testId}--icon`
		})
	end

	local text

	if icon == nil and props.text then
		text = React.createElement(Text, {
			Text = props.text,
			tag = v.text.tag,
			LayoutOrder = 2,
			testId = `{props.testId}--text`
		})
	end

	return createElement(View, v2, { Icon = icon2, Text = text })
end

return DataSliderAccessory
