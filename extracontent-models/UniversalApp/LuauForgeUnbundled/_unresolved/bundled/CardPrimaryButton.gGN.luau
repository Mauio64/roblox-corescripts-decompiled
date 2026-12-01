local module = require("@luauforge/bundled/gpo")
local module2 = require("@luauforge/bundled/gsK")

local button = module2.Button
local buttonVariant = module2.Enums.ButtonVariant
local inputSize = module2.Enums.InputSize

local function CardPrimaryButton(props)
	local createElement = module.createElement
	local v6 = {
		LayoutOrder = props.LayoutOrder,
		isDisabled = props.isDisabled,
		isLoading = props.isLoading,
		onActivated = props.onActivated,
		size = 0,
		text = 0,
		variant = 0,
		width = 0,
		testId = 0
	}
	local v7 = if props.size == nil then inputSize.Large else props.size
	v6.size = v7
	v6.text = props.text
	local v8 = if props.isDisabled then buttonVariant.Standard else buttonVariant.Emphasis
	v6.variant = v8
	local v9 = if props.width == nil then UDim.new(1, 0) else props.width
	v6.width = v9
	v6.testId = props.testId
	return createElement(button, v6)
end

return CardPrimaryButton
