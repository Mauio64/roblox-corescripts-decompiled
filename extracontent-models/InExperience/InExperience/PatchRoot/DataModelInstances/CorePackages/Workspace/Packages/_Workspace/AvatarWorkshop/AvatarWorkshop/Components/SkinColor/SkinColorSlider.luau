local parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)

local SkinColorSliderUtils = require(script.Parent.SkinColorSliderUtils)
local getGuiInputPosition = require(script.Parent.getGuiInputPosition)

local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local colorSequence = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(49, 44, 37)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(78, 55, 49))
})

local function SkinColorSlider(props)
	local v = useTokens()
	local colorSequence2 = props.colorSequence or colorSequence
	local ref = React.useRef(nil)
	local ref2 = React.useRef(props.value)

	ref2.current = props.value

	local v2 = math.clamp(props.value, 0, 1)
	local colorAt = SkinColorSliderUtils.colorAt(colorSequence2, v2)
	local size_1200 = v.Size.Size_1200
	local size_800 = v.Size.Size_800
	local color3 = v.Color.Extended.White.White_100.Color3

	local v3 = React.useCallback(function(vector2: Vector2)
		local current = ref.current

		if current == nil then
			return
		end

		local x = getGuiInputPosition(vector2, current).X
		local valueFromAbsoluteX = SkinColorSliderUtils.valueFromAbsoluteX(x, current)

		if valueFromAbsoluteX ~= ref2.current then
			props.onValueChanged(valueFromAbsoluteX)
		end
	end, { props.onValueChanged })

	local v4 = React.useCallback(function(_, vector2: Vector2)
		v3(vector2)
	end, { v3 })

	local v5 = React.useCallback(function(_, vector2: Vector2)
		v3(vector2)
	end, { v3 })

	local v6 = React.useCallback(function()
		if props.onDragEnded then
			props.onDragEnded(ref2.current)
		end
	end, { props.onDragEnded })

	local onStateChanged = React.useCallback(function() end, {})

	return React.createElement(View, {
		tag = "size-full-1200",
		LayoutOrder = props.LayoutOrder,
		stateLayer = { affordance = StateLayerAffordance.None },
		onStateChanged = onStateChanged,
		ref = ref
	}, {
		DragDetector = React.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			[React.Event.DragStart] = v4,
			[React.Event.DragContinue] = v5,
			[React.Event.DragEnd] = v6
		}),
		VisualTrack = React.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, size_800),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = color3,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 1
		}, {
			UICorner = React.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
			Gradient = React.createElement("UIGradient", { Color = colorSequence2 })
		}),
		Knob = React.createElement("Frame", {
			Size = UDim2.fromOffset(size_1200, size_1200),
			AnchorPoint = Vector2.new(v2, 0.5),
			Position = UDim2.fromScale(v2, 0.5),
			BackgroundColor3 = colorAt,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 2
		}, {
			UICorner = React.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
			Stroke = React.createElement("UIStroke", {
				Color = color3,
				Thickness = 4,
				BorderStrokePosition = Enum.BorderStrokePosition.Center
			})
		})
	})
end

return SkinColorSlider
