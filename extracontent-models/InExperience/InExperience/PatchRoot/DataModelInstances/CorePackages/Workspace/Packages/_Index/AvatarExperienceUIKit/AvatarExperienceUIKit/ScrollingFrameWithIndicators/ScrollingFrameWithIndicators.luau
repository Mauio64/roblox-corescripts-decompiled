local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local parent = AvatarExperienceUIKit.Parent
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local Foundation = require(parent.Foundation)
local Responsive = require(parent.Responsive)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant

local makeOtterSpringValue = require(AvatarExperienceUIKit.Utils.makeOtterSpringValue)
local shouldShowScrollArrowsForInputType = require(AvatarExperienceUIKit.Utils.shouldShowScrollArrowsForInputType)
local getFixedTabHeight = require(AvatarExperienceUIKit.Utils.getFixedTabHeight)
local gradientTransparency = require(script.Parent.gradientTransparency)

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local FFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlags.FFlagAXCategoryTabFullRowTapArea
local FFlagAXFixScrollingFrameGradientOverlap = AvatarExperienceFlags.FFlagAXFixScrollingFrameGradientOverlap
local FFlagAXTabGroupScrollOnlyWhenClipped = AvatarExperienceFlags.FFlagAXTabGroupScrollOnlyWhenClipped

local v = { dampingRatio = 1, frequency = 5 }

local icon = { name = IconName.ChevronLargeLeft, variant = IconVariant.Filled }

local icon2 = { name = IconName.ChevronLargeRight, variant = IconVariant.Filled }

local function scrollingFrameCanScrollLeft(p): boolean -- 2 equivalent calls inferred from this helper
	return p.CanvasPosition.X > 0
end

local function scrollingFrameCanScrollRight(data): boolean -- 2 equivalent calls inferred from this helper
	return data.AbsoluteCanvasSize.X - data.CanvasPosition.X > data.AbsoluteSize.X
end

local function getCanvasPosition(p: number)
	return Vector2.new(p, 0)
end

local function gradientTransparency2(list, p: number, p2: number)
	local v2 = 1 - p2
	local v3 = v2 * list[1]
	local v4 = v2 * list[2]
	local item = list[3]

	if item < 1 then
		return nil
	end

	local v5 = item < p and 1 or p / item
	local numberSequenceKeypoints = {}

	if v3 > 0 then
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(0, 1 - v3))
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v5, 1 - v3))
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v5 + v5 * v3, 1))
	else
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(0, 1))
	end

	if v4 > 0 then
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1 - v5 * v4 - v5, 1))

		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1 - v5, 1 - v4))
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1, 1 - v4))
	else
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1, 1))
	end

	return NumberSequence.new(numberSequenceKeypoints)
end

local function makeGradientTransparency(p: number, backgroundTransparency: number) -- 1 equivalent call inferred from this helper
	return function(p2)
		if FFlagAXFixScrollingFrameGradientOverlap then
			return gradientTransparency.fittedGradientTransparency(p2, p, backgroundTransparency)
		end

		return gradientTransparency2(p2, p, backgroundTransparency)
	end
end

local function makeButtonTransparency(list)
	return 1 - list[1] * list[2]
end

local function isVisibleFromTransparency(p: number): boolean
	return p < 1
end

local function ScrollingFrameWithIndicators(props, ref)
	local v2 = useTokens()

	local backgroundTransparency = props.BackgroundTransparency or v2.Color.Common.NavigationBar.Transparency
	local backgroundColor3 = props.BackgroundColor3 or v2.Color.Common.NavigationBar.Color3
	local v3

	if FFlagAXCategoryMenuVisualFixes then
		v3 = v2.Size.Size_150
	else
		v3 = v2.Size.Size_100
	end

	local v4 = FFlagAXCategoryTabFullRowTapArea and 0 or v3
	local v5

	if FFlagAXCategoryMenuVisualFixes then
		v5 = v4 * 2
	else
		v5 = v4
	end

	local v6 = v2.Size.Size_300 * 2

	local v7, v8 = useAnimatedBinding(0)
	local v9, v10 = useAnimatedBinding(0)
	local v11, v12 = React.useBinding(0)
	local v13, v14 = useAnimatedBinding(0)
	local state, setState = React.useState(false)
	local v15

	if FFlagAXCategoryMenuVisualFixes then
		v15 = shouldShowScrollArrowsForInputType((Responsive.useLastInput()))
	else
		v15 = nil
	end

	local v16, v17

	if FFlagAXTabGroupScrollOnlyWhenClipped then
		local ref2 = React.useRef(nil)

		v16 = React.useCallback(function()
			ref2.current = nil
		end, {})
		v17 = ref2
	else
		v17 = nil
	end

	local v18, v19 = useAnimatedBinding(0, v16)
	local ref2 = React.useRef(nil)

	local canvasPosition = React.useMemo(function()
		return v18:map(getCanvasPosition)
	end, {})

	local transparency = React.useMemo(function()
		return React.joinBindings({ v7, v9, v11 }):map(makeGradientTransparency(v6, backgroundTransparency)) -- inferred equivalent call
	end, FFlagAXTabGroupScrollOnlyWhenClipped and { v6, backgroundTransparency } or { v2, backgroundTransparency })

	local groupTransparency = React.useMemo(function()
		return React.joinBindings({ v9, v13 }):map(makeButtonTransparency)
	end, {})

	local groupTransparency2 = React.useMemo(function()
		return React.joinBindings({ v7, v13 }):map(makeButtonTransparency)
	end, {})

	local visible = React.useMemo(function()
		return groupTransparency2:map(isVisibleFromTransparency)
	end, {})

	local visible2 = React.useMemo(function()
		return groupTransparency:map(isVisibleFromTransparency)
	end, {})

	local onActivated = React.useCallback(function()
		local current = ref2.current

		if current then
			v19(ReactOtter.instant(current.CanvasPosition.X))
			v19(makeOtterSpringValue(current.AbsoluteCanvasSize.X - current.AbsoluteSize.X, v))

			if FFlagAXTabGroupScrollOnlyWhenClipped and v17 then
				v17.current = current.AbsoluteCanvasSize.X - current.AbsoluteSize.X
			end
		end
	end, {})

	local onActivated2 = React.useCallback(function()
		local current = ref2.current

		if current then
			v19(ReactOtter.instant(current.CanvasPosition.X))
			v19(makeOtterSpringValue(0, v))

			if FFlagAXTabGroupScrollOnlyWhenClipped and v17 then
				v17.current = 0
			end
		end
	end, {})

	local function onMouseEnter()
		if FFlagAXCategoryMenuVisualFixes and not v15 then
			return
		end

		v14(makeOtterSpringValue(1, v))
		setState(true)
	end

	local function onMouseLeave()
		if FFlagAXCategoryMenuVisualFixes and not v15 then
			return
		end

		v14(makeOtterSpringValue(0, v))
		setState(false)
	end

	if FFlagAXCategoryMenuVisualFixes then
		React.useEffect(function()
			if not v15 then
				v14(ReactOtter.instant(0))
				setState(false)
			end
		end, { v15 })
	end

	local function onCanvasChanged(data)
		v8(makeOtterSpringValue(scrollingFrameCanScrollLeft(data) and 1 or 0, v)) -- inferred equivalent call

		v10(makeOtterSpringValue(scrollingFrameCanScrollRight(data) and 1 or 0, v)) -- inferred equivalent call
	end

	local function onSizeChanged(p)
		v12(p.AbsoluteSize.X)
	end

	React.useEffect(function()
		local current = ref2.current

		if current then
			local v20 = scrollingFrameCanScrollLeft(current) and 1 or 0 -- inferred equivalent call
			v8(ReactOtter.instant(v20))
			local v21 = scrollingFrameCanScrollRight(current) and 1 or 0 -- inferred equivalent call
			v10(ReactOtter.instant(v21))
		end
	end, {})

	if FFlagAXCategoryMenuVisualFixes then
		local scrollToOffset = React.useCallback(function(current: number)
			local current2 = ref2.current

			if current2 then
				v19(ReactOtter.instant(current2.CanvasPosition.X))
				v19(makeOtterSpringValue(current, v))

				if FFlagAXTabGroupScrollOnlyWhenClipped and v17 then
					v17.current = current
				end
			end
		end, {})

		local setOffset = React.useCallback(function(p: number)
			if ref2.current then
				v19(ReactOtter.instant(p))

				if FFlagAXTabGroupScrollOnlyWhenClipped and v17 then
					v17.current = nil
				end
			end
		end, {})

		React.useImperativeHandle(props.controllerRef, function()
			return {
				scrollToOffset = scrollToOffset,
				setOffset = setOffset,
				getScrollingFrame = function()
					return ref2.current
				end,
				getScrollTarget = function()
					return if v17 then v17.current else nil
				end,
				getObscuredEdgeInset = function()
					return v6 * 2
				end
			}
		end, FFlagAXTabGroupScrollOnlyWhenClipped and { scrollToOffset, setOffset, v6 } or { scrollToOffset, setOffset })
	end

	local size_1000 = v2.Size.Size_1000
	local fixedTabHeight = getFixedTabHeight(v2)

	local v20 = v4 + fixedTabHeight + v5

	local createElement = React.createElement
	local size

	if FFlagAXCategoryMenuVisualFixes then
		size = UDim2.new(1, 0, 0, size_1000)
	else
		size = UDim2.fromScale(1, 0)
	end

	local automaticSize

	if FFlagAXCategoryMenuVisualFixes then
		automaticSize = Enum.AutomaticSize.None
	else
		automaticSize = Enum.AutomaticSize.Y
	end

	local v21 = {
		Size = size,
		AutomaticSize = automaticSize,
		ClipsDescendants = not FFlagAXCategoryMenuVisualFixes and nil,
		BackgroundTransparency = backgroundTransparency,
		BackgroundColor3 = backgroundColor3,
		LayoutOrder = props.LayoutOrder,
		ZIndex = props.ZIndex,
		Position = props.Position,
		BorderSizePixel = 0,
		ref = ref
	}

	local createElement2 = React.createElement
	local size2

	if FFlagAXCategoryMenuVisualFixes then
		size2 = UDim2.new(1, 0, 0, v20)
	else
		size2 = UDim2.fromScale(1, 0)
	end

	local position

	if FFlagAXCategoryMenuVisualFixes then
		position = UDim2.fromOffset(0, -v4)
	end

	local automaticSize2

	if FFlagAXCategoryMenuVisualFixes then
		automaticSize2 = Enum.AutomaticSize.None
	else
		automaticSize2 = Enum.AutomaticSize.Y
	end

	local v22 = {
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		ClipsDescendants = true,
		Size = size2,
		Position = position,
		AutomaticSize = automaticSize2,
		Selectable = false,
		CanvasSize = UDim2.fromScale(1, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.XY,
		ScrollBarThickness = 0,
		BackgroundTransparency = 1,
		BorderSizePixel = 0
	}
	local elasticBehavior

	if FFlagAXCategoryMenuVisualFixes then
		elasticBehavior = Enum.ElasticBehavior.Never
	else
		elasticBehavior = Enum.ElasticBehavior.Always
	end

	v22.ElasticBehavior = elasticBehavior

	v22.ScrollingDirection = Enum.ScrollingDirection.X
	v22.CanvasPosition = canvasPosition

	v22[React.Change.AbsoluteSize] = onSizeChanged
	v22[React.Change.CanvasSize] = onCanvasChanged
	v22[React.Change.AbsoluteCanvasSize] = onCanvasChanged
	v22[React.Change.CanvasPosition] = onCanvasChanged
	v22[React.Event.MouseEnter] = onMouseEnter
	v22[React.Event.MouseLeave] = onMouseLeave
	v22.ref = ref2
	local v23

	if FFlagAXCategoryMenuVisualFixes then
		v23 = {
			FocusCursorInset = React.createElement("UIPadding", {
				PaddingTop = UDim.new(0, v4),
				PaddingBottom = UDim.new(0, v5),
				PaddingLeft = UDim.new(0, v4),
				PaddingRight = UDim.new(0, v4)
			}),
			Content = React.createElement(React.Fragment, nil, props.children)
		}
	else
		v23 = React.createElement(React.Fragment, nil, props.children)
	end

	local children = {
		ScrollingFrame = createElement2("ScrollingFrame", v22, v23),
		OverlayFrame = 0
	}

	local createElement3 = React.createElement
	local v24 = {
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = backgroundColor3
	}

	local children2 = {
		Gradient = React.createElement("UIGradient", { Transparency = transparency }),
		LeftButton = 0,
		RightButton = 0
	}

	local createElement4 = React.createElement
	local position2

	if FFlagAXCategoryMenuVisualFixes then
		position2 = UDim2.new(0, 0, 0, fixedTabHeight / 2)
	else
		position2 = UDim2.fromScale(0, 0.5)
	end

	children2.LeftButton = createElement4(View, {
		Position = position2,
		AnchorPoint = Vector2.new(0, 0.5),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1,
		GroupTransparency = groupTransparency2,
		Visible = visible
	}, React.createElement(IconButton, {
		isDisabled = not state,
		size = InputSize.Small,
		icon = icon,
		onActivated = onActivated2
	}))

	local createElement5 = React.createElement
	local position3

	if FFlagAXCategoryMenuVisualFixes then
		position3 = UDim2.new(1, 0, 0, fixedTabHeight / 2)
	else
		position3 = UDim2.fromScale(1, 0.5)
	end

	children2.RightButton = createElement5(View, {
		Position = position3,
		AnchorPoint = Vector2.new(1, 0.5),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1,
		GroupTransparency = groupTransparency,
		Visible = visible2
	}, React.createElement(IconButton, {
		isDisabled = not state,
		size = InputSize.Small,
		icon = icon2,
		onActivated = onActivated
	}))
	children.OverlayFrame = createElement3("Frame", v24, children2)
	return createElement("Frame", v21, children)
end

return React.forwardRef(ScrollingFrameWithIndicators)
