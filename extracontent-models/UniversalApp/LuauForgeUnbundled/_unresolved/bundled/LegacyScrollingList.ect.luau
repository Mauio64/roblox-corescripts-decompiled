local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/ecl")
local module3 = require("@luauforge/bundled/ecj")
require("@luauforge/bundled/eca")
local inputTypeConstants = require("@luauforge/bundled/ecn").InputTypeConstants
local useInputType = require("@luauforge/bundled/eco").Hooks.useInputType

local module4 = require("@luauforge/bundled/eck")
local module5 = require("@game/CorePackages/Packages/_Index/UIBlox/UIBlox/App/Control/HorizontalNav/ArrowFrame")
local module6 = require("@luauforge/bundled/ecw")

local useStyle = module3.Core.Style.useStyle

local numberSequence = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(1, 1)
})

local numberSequence2 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(1, 0)
})

local numberSequence3 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.9, 0),
	NumberSequenceKeypoint.new(1, 0)
})

local function shouldShowGradient(data): (boolean, boolean, boolean)
	local absoluteSize = data.AbsoluteSize
	local canvasSize = data.CanvasSize
	local canvasPosition = data.CanvasPosition

	return
		absoluteSize.X < canvasSize.X.Offset,
		canvasPosition.X > module4.GRADIENT_THRESHOLD,
		canvasPosition.X + absoluteSize.X < canvasSize.X.Offset - module4.GRADIENT_THRESHOLD
end

local function LegacyScrollingList(props)
	local theme = useStyle().Theme
	local v5 = useInputType()

	local ref = module.useRef(nil)
	local v6, v7 = module.useBinding(false)
	local v8, v9 = module.useBinding(false)
	local v10, v11 = module.useBinding(Vector2.zero)

	local v12 = module.useCallback(function(data)
		local current = ref.current

		if not current then
			return
		end

		local absoluteSize = data.AbsoluteSize
		local canvasSize = data.CanvasSize
		local canvasPosition = data.CanvasPosition

		local v13 = absoluteSize.X < canvasSize.X.Offset
		local v14 = canvasPosition.X > module4.GRADIENT_THRESHOLD
		local v15 = canvasPosition.X + absoluteSize.X < canvasSize.X.Offset - module4.GRADIENT_THRESHOLD

		current.Visible = v13

		local left = current:FindFirstChild("Left")
		local right = current:FindFirstChild("Right")

		if left and left:IsA("GuiObject") and right and right:IsA("GuiObject") then
			left.Visible = v14
			right.Visible = v15
		end

		v7(v14)
		v9(v15)
	end, {})

	local v13 = module.useCallback(function(p2)
		v12(p2)
		v11(p2.CanvasPosition)
	end, { v12 })

	local onSizeChanged = props.onSizeChanged
	local v14 = module.useCallback(function(p2)
		v12(p2)

		if onSizeChanged then
			onSizeChanged(p2)
		end
	end, { v12, onSizeChanged })

	module.useEffect(function()
		local current = props.scrollingFrameRef.current

		if current then
			v12(current)
		end
	end)

	local ref2 = module.useRef(nil)
	module.useEffect(function()
		if not props.useIntroScroll then
			return nil
		end

		local singleMotor = module2.createSingleMotor(0)
		singleMotor:onStep(function(p2)
			v11(Vector2.new(p2, 0))
		end)
		ref2.current = singleMotor
		return function()
			singleMotor:destroy()
			ref2.current = nil
		end
	end, { props.useIntroScroll })

	local ref3 = module.useRef(props.childWidgetIndex)
	module.useEffect(function()
		local childWidgetIndex = props.childWidgetIndex
		local current = ref2.current
		local current2 = props.scrollingFrameRef.current

		if current and current2 and childWidgetIndex and childWidgetIndex ~= ref3.current then
			local v15 = math.clamp(
				current2.AbsoluteCanvasSize.X - current2.AbsoluteSize.X,
				0,
				current2.AbsoluteSize.X * module4.INTRO_SCROLL_MAX_PERCENTAGE
			)

			current:setGoal(module2.instant(v15))
			current:step(0)
			current:setGoal(module2.spring(0, module4.SPRING_SETTINGS))
		end

		ref3.current = childWidgetIndex
	end, { props.childWidgetIndex, props.scrollingFrameRef })

	local buttons = props.buttons
	local v15 = props.supportButtons == true and buttons ~= nil and #buttons > 0
	local buttonCellWidth = props.buttonCellWidth or 0
	local v16 = not buttons and 0 or buttonCellWidth * #buttons
	local buttonsGradientWidth = props.buttonsGradientWidth or 0

	local children = {
		Layout = module.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}

	if v15 and buttons then
		for k, button in buttons do
			children[`Button-{button.id}`] = module.createElement(
				"Frame",
				{
					Size = UDim2.new(0, buttonCellWidth, 1, 0),
					BackgroundTransparency = 1,
					LayoutOrder = k
				},
				{
					Button = module.createElement(module6, {
						button = button,
						testId = `--economy-avatar-experience-icon-button-menu-category-{button.id}`
					})
				}
			)
		end
	end

	local createElement = module.createElement
	local fragment = module.Fragment
	local children2 = {
		ScrollingList = module.createElement("ScrollingFrame", {
			ClipsDescendants = false,
			Size = UDim2.new(1, 0, 1, 0),
			Selectable = false,
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasPosition = v10,
			ScrollBarThickness = 0,
			BackgroundTransparency = 1,
			ElasticBehavior = Enum.ElasticBehavior.Always,
			ScrollingDirection = Enum.ScrollingDirection.X,
			ZIndex = 2,
			[module.Change.AbsoluteSize] = v14,
			[module.Change.CanvasSize] = v12,
			[module.Change.CanvasPosition] = v13,
			ref = props.scrollingFrameRef
		}, props.content),
		GradientFrame = module.createElement(
			"Frame",
			{
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 3,
				ref = ref
			},
			{
				Left = module.createElement(
					"Frame",
					{
						BackgroundColor3 = theme.BackgroundDefault.Color,
						BackgroundTransparency = theme.BackgroundDefault.Transparency,
						Size = UDim2.new(0, module4.GRADIENT_SIZE, 1, 0)
					},
					{
						Gradient = module.createElement("UIGradient", {
							Transparency = numberSequence
						})
					}
				),
				Right = module.createElement("Frame", {
					BackgroundColor3 = theme.BackgroundDefault.Color,
					BackgroundTransparency = theme.BackgroundDefault.Transparency,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.fromScale(1, 0),
					Size = UDim2.new(0, module4.GRADIENT_SIZE, 1, 0)
				}, {
					Gradient = module.createElement("UIGradient", {
						Transparency = numberSequence2
					})
				})
			}
		),
		ArrowFrame = 0,
		Buttons = 0
	}

	local v19 = if v5 == inputTypeConstants.MouseAndKeyboard then module.createElement(module5, {
		ZIndex = props.supportButtons and 5 or 4,
		isVisibleLeft = v6,
		isVisibleRight = v8,
		supportButtons = props.supportButtons == true,
		areButtonsVisible = v15,
		buttonsWidth = v16,
		defaultUseProps = {
			scrollingFrameRef = props.scrollingFrameRef,
			buttonRefs = props.buttonRefs,
			buttonPadding = props.buttonPadding,
			updateCanvasPosition = v11
		}
	}) else nil
	children2.ArrowFrame = v19

	local v20 = if v15 then module.createElement("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.new(0, v16, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 4
	}, {
		GradientFrame = module.createElement("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, -buttonsGradientWidth, 0.5, 0),
			Size = UDim2.new(0, buttonsGradientWidth, 1, 0),
			BackgroundColor3 = props.backgroundColor,
			BackgroundTransparency = 0,
			BorderSizePixel = 0
		}, {
			UIGradient = module.createElement("UIGradient", {
				Transparency = numberSequence3,
				Rotation = 0
			})
		}),
		InnerFrame = module.createElement("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, v16, 1, 0),
			BackgroundColor3 = props.backgroundColor,
			BackgroundTransparency = 0,
			BorderSizePixel = 0
		}, children)
	}) else nil
	children2.Buttons = v20
	return createElement(fragment, nil, children2)
end

return LegacyScrollingList
