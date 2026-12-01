local Foundation = script:FindFirstAncestor("Foundation")

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

local getDisabledStyle = require(Foundation.Utility.getDisabledStyle)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(data)
	local common = {
		container = { tag = "col gap-small auto-y" },
		field = {
			tag = "size-full-600 radius-small",
			backgroundStyle = {
				Color3 = data.Color.Extended.White.White_100.Color3,
				Transparency = 0.001
			},
			cursor = {
				radius = UDim.new(0, data.Radius.Small),
				offset = data.Stroke.Thick,
				borderWidth = data.Stroke.Thick
			}
		},
		textBox = {
			tag = "text-body-small text-align-x-left text-align-y-center gui-object-defaults"
		},
		suffix = { tag = "auto-xy text-body-small" },
		fill = {
			filledStyle = data.Color.Shift.Shift_300,
			unfilledStyle = data.Color.Shift.Shift_200
		}
	}

	local disabledStyle = getDisabledStyle(data.Color.Content.Default, true)
	return {
		common = common,
		stroke = {
			[true] = {
				field = { tag = "stroke-standard stroke-position-inner stroke-system-emphasis" }
			},
			[false] = {}
		},
		content = {
			[true] = {
				textBox = { tag = "content-emphasis" },
				suffix = { tag = "content-default" }
			},
			[false] = {
				textBox = { tag = "content-default" },
				suffix = { tag = "content-muted" }
			}
		},
		disabled = {
			textBox = {
				TextColor3 = disabledStyle.Color3,
				TextTransparency = disabledStyle.Transparency
			},
			suffix = {
				textStyle = getDisabledStyle(data.Color.Content.Muted, true)
			},
			fill = {
				filledStyle = getDisabledStyle(common.fill.filledStyle, true),
				unfilledStyle = getDisabledStyle(common.fill.unfilledStyle, true)
			}
		}
	}
end

return function(p, flag: boolean, flag2: boolean)
	local v = VariantsContext.useVariants("InputSlider", variantsFactory, p)

	local common = v.common
	local v2 = v.stroke[flag]
	local v3

	if flag2 then
		v3 = v.disabled
	else
		v3 = v.content[flag]
	end

	return composeStyleVariant(common, v2, v3)
end
