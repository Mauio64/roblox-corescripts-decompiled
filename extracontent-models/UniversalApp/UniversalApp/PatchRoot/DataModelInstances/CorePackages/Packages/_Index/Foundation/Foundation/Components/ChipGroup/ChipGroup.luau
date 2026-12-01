local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)

local ChipSize = require(Foundation.Enums.ChipSize)

require(Foundation.Enums.ChipVariant)

require(Foundation.Components.Chip.Accessory)

local Chip = require(Foundation.Components.Chip)
local OverflowScrollContainer = require(Foundation.Components.OverflowScrollContainer)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useChipGroupVariants = require(Foundation.Components.ChipGroup.useChipGroupVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local v = {
	size = ChipSize.Medium,
	variant = ChipGroupVariant.Row,
	testId = "--foundation-chip-group"
}

local function ChipGroup(p, ref)
	local v2 = withDefaults(p, v)
	local v3 = useChipGroupVariants(useTokens(), v2.variant, v2.size)
	local size = v2.size
	local children = {}

	for k, chip in v2.chips do
		children[`Chip{k}`] = React.createElement(Chip, {
			text = chip.text,
			leading = chip.leading,
			trailing = chip.trailing,
			onActivated = chip.onActivated,
			isChecked = chip.isChecked,
			variant = chip.variant,
			size = size,
			LayoutOrder = k,
			testId = `{v2.testId}--chip-{k}`
		})
	end

	local element = React.createElement(View, {
		tag = "auto-xy",
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, v3.gap),
			Wraps = v3.isWrapped
		}
	}, children)

	if v3.isWrapped then
		return React.createElement(View, withCommonProps(v2, {
			tag = "size-full-0 auto-y",
			ref = ref
		}), {
			ChipContainer = element
		})
	end

	return React.createElement(OverflowScrollContainer, withCommonProps(v2, {
		size = v2.size,
		ref = ref
	}), {
		ChipContainer = element
	})
end

return React.memo(React.forwardRef(ChipGroup))
