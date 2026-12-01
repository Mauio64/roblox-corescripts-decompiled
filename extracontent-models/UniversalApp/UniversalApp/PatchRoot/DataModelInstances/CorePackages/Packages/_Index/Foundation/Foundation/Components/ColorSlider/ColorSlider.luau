local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent
local React = require(parent.React)

require(Foundation.Components.Types)
local useTokens = require(Foundation.Providers.Style.useTokens)

local Image = require(Foundation.Components.Image)
local InternalSlider = require(Foundation.Components.InternalSlider)
local Knob = require(Foundation.Components.Knob)
local View = require(Foundation.Components.View)

local ColorSliderType = require(Foundation.Enums.ColorSliderType)
local InputSize = require(Foundation.Enums.InputSize)
local Visibility = require(Foundation.Enums.Visibility)

local useBindable = require(Foundation.Utility.useBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local colorSequence = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
	ColorSequenceKeypoint.new(1 / 6, Color3.new(1, 1, 0)),
	ColorSequenceKeypoint.new(1 / 3, Color3.new(0, 1, 0)),
	ColorSequenceKeypoint.new(0.5, Color3.new(0, 1, 1)),
	ColorSequenceKeypoint.new(2 / 3, Color3.new(0, 0, 1)),
	ColorSequenceKeypoint.new(5 / 6, Color3.new(1, 0, 1)),
	ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0))
})

local numberSequence = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })

local function createAlphaGradient(color: Color3)
	return ColorSequence.new({ ColorSequenceKeypoint.new(0, color), ColorSequenceKeypoint.new(1, color) })
end

local v = {
	type = ColorSliderType.Hue,
	baseColor = React.createBinding(Color3.new(1, 1, 1)),
	isDisabled = false,
	testId = "--foundation-color-slider"
}

local function ColorSlider(p)
	local v2 = withDefaults(p, v)
	local v3 = useTokens()
	local v4 = useBindable(v2.value)
	local v5 = v2.type == ColorSliderType.Alpha

	local style = React.useMemo(function()
		if v5 then
			return (React.joinBindings({ baseColor = v2.baseColor, value = v4 }):map(function(p2)
				return {
					Color3 = p2.baseColor,
					Transparency = 1 - p2.value
				}
			end))
		end

		return (v4:map(function(p2: number)
			return { Color3 = Color3.fromHSV(p2, 1, 1), Transparency = 0 }
		end))
	end, { v5, v4, v2.baseColor })

	local thumbs = React.useMemo(function()
		return {
			{
				value = v4:map(function(value: number)
					return (math.clamp(value, 0, 1))
				end),
				testId = `{v2.testId}--thumb`
			}
		}
	end, { v4, v2.testId })

	local onValueChanged = React.useCallback(function(_: number, p2: number)
		if v2.onValueChanged then
			v2.onValueChanged(p2)
		end
	end, { v2.onValueChanged })

	local renderThumb = React.useCallback(function(_: number, _)
		return React.createElement(Knob, {
			size = InputSize.Medium,
			style = style,
			stroke = {
				Color = v3.Color.System.Contrast.Color3,
				Thickness = v3.Stroke.Thicker,
				Transparency = v3.Color.System.Contrast.Transparency
			},
			hasShadow = true,
			testId = `{v2.testId}--knob`
		})
	end, { style, v2.testId, v3 })
	local track

	if v5 then
		track = React.createElement(
			View,
			{
				tag = "size-full-400 position-center-center anchor-center-center radius-circle",
				ClipsDescendants = true,
				testId = `{v2.testId}--track`
			},
			{
				Checkerboard = React.createElement(Image, {
					Image = "component_assets/checkerboard_12",
					ScaleType = Enum.ScaleType.Tile,
					TileSize = UDim2.fromOffset(v3.Size.Size_400, v3.Size.Size_400),
					cornerRadius = UDim.new(1, 0),
					tag = "size-full",
					ZIndex = 1
				}),
				GradientOverlay = React.createElement(View, {
					tag = "size-full",
					backgroundStyle = { Color3 = Color3.new(1, 1, 1), Transparency = 0 },
					cornerRadius = UDim.new(1, 0),
					ZIndex = 2
				}, {
					Gradient = React.createElement("UIGradient", {
						Color = v2.baseColor:map(createAlphaGradient),
						Transparency = numberSequence
					})
				})
			}
		)
	else
		track = React.createElement(
			View,
			{
				tag = "size-full-400 position-center-center anchor-center-center radius-circle",
				backgroundStyle = v3.Color.Extended.White.White_100,
				testId = `{v2.testId}--track`
			},
			{
				Gradient = React.createElement("UIGradient", { Color = colorSequence })
			}
		)
	end

	return React.createElement(InternalSlider, withCommonProps(v2, {
		thumbs = thumbs,
		onValueChanged = onValueChanged,
		renderThumb = renderThumb,
		size = InputSize.Medium,
		isDisabled = v2.isDisabled,
		isContained = true,
		knobVisibility = Visibility.Always,
		onDragStarted = v2.onDragStarted,
		onDragEnded = v2.onDragEnded
	}), { Track = track })
end

return ColorSlider
