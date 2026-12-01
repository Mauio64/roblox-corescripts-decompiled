local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local Knob = require(Foundation.Components.Knob)
require(Foundation.Components.Types)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
require(Foundation.Enums.InputSize)

local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

require(script.Parent.useSliderVariants)

local v = { colorNamespace = ColorNamespace.Inverse }

local function SliderKnob(props)
	local style = React.useMemo(function()
		if not props.isVisible then
			return { Color3 = props.variant.style.Color3, Transparency = 1 }
		end

		if props.isDragging then
			return props.variant.dragStyle
		end

		return props.variant.style
	end, { props.variant.style, props.variant.dragStyle, props.isVisible, props.isDragging })

	local stroke = React.useMemo(function()
		if not props.variant.stroke then
			return nil
		end

		local v2 = {
			Color = props.variant.stroke.Color,
			Thickness = props.variant.stroke.Thickness,
			Transparency = 0
		}
		local v3

		if typeof(props.variant.stroke.Transparency) == "number" then
			v3 = props.variant.stroke.Transparency
		end

		v2.Transparency = blendTransparencies(v3, props.isVisible and 0 or 1)
		return v2
	end, { props.variant.stroke, props.isVisible })

	return React.createElement(PresentationContext.Provider, { value = v }, {
		Knob = React.createElement(Knob, {
			size = props.size,
			style = style,
			stroke = stroke,
			hasShadow = props.variant.hasShadow,
			testId = props.testId
		})
	})
end

return SliderKnob
