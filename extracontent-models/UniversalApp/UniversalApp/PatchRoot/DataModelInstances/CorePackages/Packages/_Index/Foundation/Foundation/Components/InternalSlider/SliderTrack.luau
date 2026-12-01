local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local Flags = require(Foundation.Utility.Flags)
local SizeAnchor = require(script.Parent.SizeAnchor)
local View = require(Foundation.Components.View)
local calculateSliderValueFraction = require(script.Parent.calculateSliderValueFraction)

require(script.Parent.useSliderVariants)

require(script.Parent.useSliderThumbs)

local function SliderTrack(props)
	local createElement = React.createElement
	local v = { tag = props.bar.tag, Size = 0, testId = 0 }
	local size

	if props.isVertical then
		size = UDim2.new(0, props.bar.height, 1, 0)
	else
		size = UDim2.new(1, 0, 0, props.bar.height)
	end

	v.Size = size
	v.testId = `{props.testId}--bar`

	local createElement2 = React.createElement
	local v2 = {
		tag = props.fill.tag,
		AnchorPoint = 0,
		Position = 0,
		Size = 0,
		testId = 0
	}
	local anchorPoint

	if not (props.isRange or not props.isVertical) then
		anchorPoint = Vector2.new(0, 1)
	end

	v2.AnchorPoint = anchorPoint
	local position

	if props.isRange then
		position = props.thumbSpan:map(function(p)
			return p.Position
		end)
	elseif props.isVertical then
		position = UDim2.fromScale(0, 1)
	end

	v2.Position = position
	local size2

	if props.isRange then
		size2 = props.thumbSpan:map(function(p)
			return p.Size
		end)
	else
		size2 = props.singleValue:map(function(p: number)
			local v3 = calculateSliderValueFraction(p, props.range)

			if props.isVertical then
				return (UDim2.fromScale(1, v3))
			end

			return (UDim2.fromScale(v3, 1))
		end)
	end

	v2.Size = size2

	v2.testId = `{props.testId}--fill`
	local sizeAnchor

	if Flags.FoundationSliderAutoSizeFix then
		sizeAnchor = React.createElement(SizeAnchor)
	end

	return createElement(View, v, {
		Fill = createElement2(View, v2, { SizeAnchor = sizeAnchor })
	})
end

return SliderTrack
