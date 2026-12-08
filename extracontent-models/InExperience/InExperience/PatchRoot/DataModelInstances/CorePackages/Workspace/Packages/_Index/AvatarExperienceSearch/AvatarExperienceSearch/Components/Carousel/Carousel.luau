local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local Otter = require(parent.Otter)
local tutils = require(parent.tutils)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Foundation2 = require(parent.Foundation)
local Responsive = require(parent.Responsive)

local getIconSize = UIBlox.App.ImageSet.getIconSize
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Interactable = UIBlox.Core.Control.Interactable
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

local Images = UIBlox.App.ImageSet.Images

local iconsactionscycleLeft = Images["icons/actions/cycleLeft"]
local iconsactionscycleRight = Images["icons/actions/cycleRight"]

local v = {
	frequency = 2,
	dampingRatio = 0.9,
	restingPositionLimit = 0.5,
	restingVelocityLimit = 0.1
}

function getMaxNumOfItemsVisible(data)
	local v2 = data.itemWidth + data.itemPadding
	return (math.floor((data.absoluteWidth + data.itemPadding) / v2))
end

function CarouselScrollButton(p)
	local v2 = useTokens()

	return React.createElement(Interactable, {
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = v2.Color.OverMedia.OverMedia_0.Color3,
		BackgroundTransparency = v2.Color.OverMedia.OverMedia_0.Transparency,
		BorderSizePixel = 0,
		[React.Event.Activated] = p.onActivate
	}, {
		CarouselScrollButtonIcon = React.createElement(ImageSetLabel, {
			Size = UDim2.fromOffset(getIconSize(IconSize.Medium), getIconSize(IconSize.Medium)),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Image = p.icon,
			ImageColor3 = v2.Color.ActionStandard.Foreground.Color3,
			ImageTransparency = v2.Color.ActionStandard.Foreground.Transparency
		})
	})
end

function Carousel(state)
	local v2 = useTokens()
	local v3 = Responsive.useLastInput()

	local state2, setState = React.useState(false)
	local state3, setState2 = React.useState(false)
	local state4, setState3 = React.useState(0)
	local state5, setState4 = React.useState(0)

	local state6, setState5 = React.useState(0)

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(Otter.createSingleMotor(0))

	local v4 = React.useCallback(function(p)
		setState5(p.AbsoluteSize.X)
	end, {})

	local v5 = React.useMemo(function()
		local flag = false
		local children = {}

		for k, v5 in state.children or {} do
			if flag then
				children[k] = v5
			else
				children[k] = React.createElement("Frame", {
					Size = UDim2.fromOffset(0, 0),
					AutomaticSize = Enum.AutomaticSize.XY,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					[React.Change.AbsoluteSize] = v4,
					LayoutOrder = not (v5.props and v5.props.LayoutOrder) and 1 or v5.props.LayoutOrder
				}, v5)
				flag = true
			end
		end

		return children
	end, { state.children, v4 })

	local v6 = React.useCallback(function()
		local current = ref2.current

		return not (current and current.CanvasPosition.X > 0) and 1
			or math.floor(current.CanvasPosition.X / (state6 + state.itemPadding)) + 1
	end, { state6, state.itemPadding })

	local v7 = React.useCallback(function(p: number)
		return (p - 1) * state6 + (p - 1) * state.itemPadding
	end, { state6, state.itemPadding })

	local v8 = React.useCallback(function(p: number)
		if state.isScrollingDisabled or state3 or not ref2.current then
			return
		end

		local current = ref2.current
		local x = current.CanvasPosition.X
		local v8 = v7(p)

		if UserGameSettings.ReducedMotion then
			current.CanvasPosition = Vector2.new(v8, 0)
			setState2(false)
		else
			if ref3.current then
				ref3.current:destroy()
			end

			ref3.current = Otter.createSingleMotor(x)
			ref3.current:onStep(function(p2)
				setState2(true)
				current.CanvasPosition = Vector2.new(p2, 0)
			end)
			ref3.current:onComplete(function()
				setState2(false)
			end)
			ref3.current:setGoal(Otter.spring(v8, v))
		end
	end, { state.isScrollingDisabled, state3, v7 })

	local v9 = React.useCallback(function(p: number)
		if state3 then
			return
		end

		v8((math.max(1, (math.min(p, (tutils.fieldCount(v5)))))))
	end, { state3, v8, v5 })

	local onAbsoluteSizeChanged = React.useCallback(function(p)
		setState3(p.AbsoluteSize.X)
		setState4(getMaxNumOfItemsVisible({
			itemWidth = state6,
			itemPadding = state.itemPadding,
			absoluteWidth = p.AbsoluteSize.X
		}))
	end, { state6, state.itemPadding })

	local onActivate = React.useCallback(function()
		v9(v6() - state5)
	end, { v9, v6, state5 })

	local onActivate2 = React.useCallback(function()
		v9(v6() + state5)
	end, { v9, v6, state5 })

	local onStateChanged = React.useCallback(function(p)
		if v3 == Responsive.Input.Pointer then
			if p == Foundation2.Enums.ControlState.Default then
				setState(false)
			elseif p == Foundation2.Enums.ControlState.Hover then
				setState(true)
			end
		end
	end, { v3 })

	React.useEffect(function()
		return function()
			if ref3.current then
				ref3.current:destroy()
			end
		end
	end, {})

	React.useEffect(function()
		setState4(getMaxNumOfItemsVisible({
			itemWidth = state6,
			itemPadding = state.itemPadding,
			absoluteWidth = state4
		}))
	end, { state4, state6, state.itemPadding })

	local v10 = React.useMemo(function()
		local current = ref2.current

		if current then
			return state2 and current.CanvasPosition.X > 0
		end

		return false
	end, { state2, state3 })

	local v11 = React.useMemo(function()
		local current = ref2.current

		if not current then
			return false
		end

		local v11 = current.CanvasPosition.X + state4 >= current.AbsoluteCanvasSize.X
		return state2 and not v11
	end, { state2, state4, state3 })

	local createElement = React.createElement
	local view = Foundation2.View
	local v12 = {
		stateLayer = { affordance = Foundation2.Enums.StateLayerAffordance.None },
		tag = "size-full-0 auto-y clip position-top-left",
		backgroundStyle = v2.Color.None,
		ref = ref,
		onStateChanged = onStateChanged,
		onAbsoluteSizeChanged = onAbsoluteSizeChanged
	}

	local createElement2 = React.createElement
	local v13 = {
		Position = UDim2.fromScale(0, 0),
		AnchorPoint = Vector2.new(0, 0),
		Size = UDim2.new(0, v2.Size.Size_1000, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 2
	}
	local scrollLeftButton

	if v10 then
		scrollLeftButton = React.createElement(CarouselScrollButton, {
			icon = iconsactionscycleLeft,
			onActivate = onActivate
		})
	end

	local children = {
		CarouselLeftMargin = createElement2("Frame", v13, { ScrollLeftButton = scrollLeftButton }),
		CarouselScrollingFrame = React.createElement("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			ScrollBarThickness = 0,
			BackgroundTransparency = 1,
			ClipsDescendants = false,
			AutomaticCanvasSize = Enum.AutomaticSize.XY,
			ScrollingEnabled = not (state.isScrollingDisabled or state3),
			ScrollingDirection = Enum.ScrollingDirection.X,
			ElasticBehavior = Enum.ElasticBehavior.Always,
			Selectable = false,
			[React.Change.CanvasPosition] = state.onChangeCanvasPosition,
			ref = function(p)
				if p then
					ref2.current = p
					state.scrollingFrameRef = p
				end
			end
		}, { React.createElement(React.Fragment, nil, {
				CarouselListLayout = React.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Left,
					Padding = UDim.new(0, state.itemPadding),
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center
				}),
				CarouselPadding = React.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, state.carouselMargin),
					PaddingRight = UDim.new(0, state.carouselMargin)
				}),
				CarouselContent = React.createElement(React.Fragment, nil, v5)
			}) }),
		CarouselRightMargin = 0
	}

	local createElement3 = React.createElement
	local v14 = {
		Position = UDim2.fromScale(1, 0),
		AnchorPoint = Vector2.new(1, 0),
		Size = UDim2.new(0, v2.Size.Size_1000, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 2
	}
	local scrollRightButton

	if v11 then
		scrollRightButton = React.createElement(CarouselScrollButton, {
			icon = iconsactionscycleRight,
			onActivate = onActivate2
		})
	end

	children.CarouselRightMargin = createElement3("Frame", v14, {
		ScrollRightButton = scrollRightButton
	})
	return createElement(view, v12, children)
end

return Carousel
