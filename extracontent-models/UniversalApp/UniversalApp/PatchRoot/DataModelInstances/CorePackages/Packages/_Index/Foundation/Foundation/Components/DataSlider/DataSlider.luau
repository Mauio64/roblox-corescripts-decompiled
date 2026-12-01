local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local Constants = require(Foundation.Constants)
local InternalSlider = require(Foundation.Components.InternalSlider)
local SliderKnob = require(Foundation.Components.InternalSlider.SliderKnob)
local SliderTrack = require(Foundation.Components.InternalSlider.SliderTrack)
local Text = require(Foundation.Components.Text)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local getKnobSize = require(Foundation.Components.Knob.getKnobSize)
local useIconSize = require(Foundation.Utility.useIconSize)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useSliderValue = require(Foundation.Components.InternalSlider.useSliderValue)
local useSliderVariants = require(Foundation.Components.InternalSlider.useSliderVariants)
local useTextSize = require(Foundation.Utility.useTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local DataSliderAccessory = require(script.Parent.DataSliderAccessory)
local getDataSliderAccessoryForm = require(script.Parent.getDataSliderAccessoryForm)

local IconSize = require(Foundation.Enums.IconSize)

local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)

local InputSize = require(Foundation.Enums.InputSize)

local SliderType = require(Foundation.Enums.SliderType)

local SliderVariant = require(Foundation.Enums.SliderVariant)

local Visibility = require(Foundation.Enums.Visibility)

local function hasContent(p): boolean -- 2 equivalent calls inferred from this helper
	return p ~= nil and (p.text ~= nil or p.icon ~= nil)
end

local v = {
	accessoryPlacement = DataSliderAccessoryPlacement.Bottom,
	range = NumberRange.new(0, 1),
	size = InputSize.Medium,
	width = UDim.new(1, 0),
	isDisabled = false,
	isContained = false,
	knobVisibility = Visibility.Auto,
	testId = "--foundation-data-slider"
}

local function DataSlider(p, ref)
	local v2 = withDefaults(p, v)
	local isRange = p.type == SliderType.Range
	local accessoryPlacement = v2.accessoryPlacement
	local isSides = accessoryPlacement == DataSliderAccessoryPlacement.Sides
	local v3 = useTokens()
	local v4 = useSliderVariants(v3, v2.size, SliderVariant.Standard, false)
	local v5 = useSliderValue(p, v2.range, v2.testId)
	local v6

	if isSides and v2.leading then
		v6 = v2.leading.text
	end

	local v7 = useTextSize(v6, v3.Typography.LabelMedium)
	local v8

	if isSides and v2.trailing then
		v8 = v2.trailing.text
	end

	local v9 = useTextSize(v8, v3.Typography.LabelMedium)
	local v10 = useIconSize(IconSize.Medium, true)
	local textMinTrackWidth = useScaledValue(200)

	local state, setState = React.useState(nil)

	local state2, setState2 = React.useState(1)

	local content = hasContent(v2.leading) -- inferred equivalent call
	local leading

	if content then
		leading = v2.leading
	end

	local content2 = hasContent(v2.trailing) -- inferred equivalent call
	local trailing

	if content2 then
		trailing = v2.trailing
	end

	local v11 = { leading, trailing }
	local v12 = { v7, v9 }
	local accessories = {}

	for i = 1, 2 do
		local v13 = v11[i]

		if not v13 then
			continue
		end

		local v14 = v12[i]
		local v15 = {
			hasText = v13.text ~= nil,
			hasIcon = v13.icon ~= nil,
			textWidth = 0
		}
		local textWidth

		if v14 then
			textWidth = v14.X
		end

		v15.textWidth = textWidth
		table.insert(accessories, v15)
	end

	local form = not (state and #accessories > 0) and "Text" or getDataSliderAccessoryForm({
		width = state / state2,
		textMinTrackWidth = textMinTrackWidth,
		accessoryMinTrackWidth = v3.Size.Size_3000,
		isSides = isSides,
		gap = v3.Gap.Small,
		iconWidth = v10.X.Offset,
		accessories = accessories
	})

	local onAbsoluteSizeChanged = React.useCallback(function(p2)
		setState(p2.AbsoluteSize.X)

		if v2.onAbsoluteSizeChanged then
			v2.onAbsoluteSizeChanged(p2)
		end
	end, { v2.onAbsoluteSizeChanged })

	local offset = getKnobSize(v3, v2.size).Y.Offset
	local onAbsoluteSizeChanged2 = React.useCallback(function(p2)
		if offset > 0 and p2.AbsoluteSize.Y > 0 then
			setState2(p2.AbsoluteSize.Y / offset)
		end
	end, { offset })

	local renderThumb = React.useCallback(function(p2: number, p3)
		return React.createElement(SliderKnob, {
			size = v2.size,
			variant = v4.knob,
			isVisible = p3.isVisible,
			isDragging = p3.isDragging,
			testId = `{v5.thumbs[p2].testId}--knob`
		})
	end, { v2.size, v4, v5.thumbs })

	local renderTrack = React.useCallback(function(thumbSpan)
		return React.createElement(SliderTrack, {
			bar = v4.bar,
			fill = v4.fill,
			isRange = isRange,
			thumbSpan = thumbSpan,
			singleValue = v5.singleValue,
			range = v2.range,
			isVertical = false,
			testId = v2.testId
		})
	end, { v2.range, v2.testId, isRange, v5.singleValue, v4 })

	local v13 = React.createElement(InternalSlider, {
		thumbs = v5.thumbs,
		onValueChanged = v5.onValueChanged,
		renderThumb = renderThumb,
		renderTrack = renderTrack,
		range = v2.range,
		step = v2.step,
		size = v2.size,
		isDisabled = v2.isDisabled,
		isContained = v2.isContained,
		knobVisibility = v2.knobVisibility,
		onDragStarted = v2.onDragStarted,
		onDragEnded = v2.onDragEnded,
		onAbsoluteSizeChanged = onAbsoluteSizeChanged2,
		LayoutOrder = 2,
		testId = `{v2.testId}--slider`
	})
	local leading2

	if leading and form ~= "Hidden" then
		local createElement = React.createElement
		local v14 = {
			text = leading.text,
			icon = 0,
			iconVariant = 0,
			form = 0,
			placement = 0,
			position = "Leading",
			isDisabled = 0,
			LayoutOrder = 1,
			testId = 0
		}
		local icon

		if typeof(leading.icon) == "table" then
			icon = leading.icon.name
		else
			icon = leading.icon
		end

		v14.icon = icon
		local iconVariant

		if typeof(leading.icon) == "table" then
			iconVariant = leading.icon.variant
		end

		v14.iconVariant = iconVariant
		v14.form = form
		v14.placement = accessoryPlacement

		v14.isDisabled = v2.isDisabled

		v14.testId = `{v2.testId}--leading`
		leading2 = createElement(DataSliderAccessory, v14)
	end

	local trailing2

	if trailing and form ~= "Hidden" then
		local createElement = React.createElement
		local v14 = {
			text = trailing.text,
			icon = 0,
			iconVariant = 0,
			form = 0,
			placement = 0,
			position = "Trailing",
			isDisabled = 0,
			LayoutOrder = 3,
			testId = 0
		}
		local icon

		if typeof(trailing.icon) == "table" then
			icon = trailing.icon.name
		else
			icon = trailing.icon
		end

		v14.icon = icon
		local iconVariant

		if typeof(trailing.icon) == "table" then
			iconVariant = trailing.icon.variant
		end

		v14.iconVariant = iconVariant
		v14.form = form
		v14.placement = accessoryPlacement

		v14.isDisabled = v2.isDisabled

		v14.testId = `{v2.testId}--trailing`
		trailing2 = createElement(DataSliderAccessory, v14)
	end

	local v14

	if v2.label == nil or v2.label == "" then
		v14 = false
	else
		v14 = accessoryPlacement ~= DataSliderAccessoryPlacement.Top
	end

	local v15 = not isSides and (leading2 ~= nil or trailing2 ~= nil)
	local v16 = withCommonProps(v2, {
		tag = "col gap-xsmall auto-y",
		Size = UDim2.new(v2.width, UDim.new()),
		ref = ref
	})

	v16.onAbsoluteSizeChanged = onAbsoluteSizeChanged

	local createElement = React.createElement
	local label

	if v14 then
		local createElement2 = React.createElement
		local groupTransparency

		if v2.isDisabled then
			groupTransparency = Constants.DISABLED_TRANSPARENCY
		end

		label = createElement2(
			View,
			{
				tag = "size-full-0 auto-y padding-bottom-small",
				GroupTransparency = groupTransparency,
				LayoutOrder = 1,
				testId = `{v2.testId}--label-container`
			},
			{
				Text = React.createElement(Text, {
					Text = v2.label,
					tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
					testId = `{v2.testId}--label`
				})
			}
		)
	end

	if isSides then
		v13 = React.createElement(View, {
			tag = "row align-y-center gap-small size-full-0 auto-y",
			LayoutOrder = 2
		}, {
			Leading = leading2,
			Slider = React.createElement(View, { tag = "fill auto-y", LayoutOrder = 2 }, {
				Slider = v13
			}),
			Trailing = trailing2
		})
	end

	local accessories2

	if v15 then
		accessories2 = React.createElement(View, {
			tag = "row gap-xsmall size-full-0 auto-y",
			LayoutOrder = accessoryPlacement == DataSliderAccessoryPlacement.Top and 1 or 3
		}, { Leading = leading2, Trailing = trailing2 })
	end

	return createElement(View, v16, { Label = label, Track = v13, Accessories = accessories2 })
end

return React.forwardRef(DataSlider)
