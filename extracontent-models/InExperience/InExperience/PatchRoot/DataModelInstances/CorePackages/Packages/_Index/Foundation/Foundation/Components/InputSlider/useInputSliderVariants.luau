local Foundation = script:FindFirstAncestor("Foundation")

require(Foundation.Components.Types)

local Flags = require(Foundation.Utility.Flags)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

local getDisabledStyle = require(Foundation.Utility.getDisabledStyle)

local InputVariant = require(Foundation.Enums.InputVariant)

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

	local v = {
		field = { tag = "stroke-standard stroke-position-inner stroke-system-emphasis" }
	}

	local function getTrackFill(filledStyle, unfilledStyle)
		return {
			[true] = {
				fill = {
					filledStyle = getDisabledStyle(filledStyle, true),
					unfilledStyle = getDisabledStyle(unfilledStyle, true)
				}
			},
			[false] = {
				fill = { filledStyle = filledStyle, unfilledStyle = unfilledStyle }
			}
		}
	end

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
		},
		outline = {
			[InputVariant.Standard] = {
				[true] = v,
				[false] = {
					field = { tag = "stroke-standard stroke-position-inner stroke-emphasis" }
				}
			},
			[InputVariant.Contrast] = { [true] = v, [false] = {} },
			[InputVariant.Utility] = { [true] = {}, [false] = {} }
		},
		trackFill = {
			[InputVariant.Standard] = getTrackFill(data.Color.Shift.Shift_300, data.Color.Shift.Shift_100),
			[InputVariant.Contrast] = getTrackFill(data.Color.Shift.Shift_400, data.Color.Shift.Shift_200),
			[InputVariant.Utility] = getTrackFill(data.Color.None, data.Color.None)
		}
	}
end

return function(p, flag: boolean, flag2: boolean, p2, flag3: boolean)
	local v = VariantsContext.useVariants("InputSlider", variantsFactory, p)
	local v2

	if flag2 then
		v2 = v.disabled
	else
		v2 = v.content[flag]
	end

	if not Flags.FoundationInputSliderVariant then
		return composeStyleVariant(v.common, v.stroke[flag], v2)
	end

	local v3

	if p2 == InputVariant.Utility and flag3 then
		v3 = InputVariant.Standard
	else
		v3 = p2
	end

	return composeStyleVariant(v.common, v.outline[p2][flag], v2, v.trackFill[v3][flag2])
end
