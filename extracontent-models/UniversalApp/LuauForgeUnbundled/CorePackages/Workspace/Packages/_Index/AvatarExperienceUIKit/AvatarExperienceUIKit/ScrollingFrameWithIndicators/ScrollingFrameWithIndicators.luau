local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/ReactOtter")
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/Foundation")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/Responsive")
local useTokens = Foundation.Hooks.useTokens
local view = Foundation.View
local iconButton = Foundation.IconButton
local inputSize = Foundation.Enums.InputSize
local iconName = Foundation.Enums.IconName
local iconVariant = Foundation.Enums.IconVariant

local makeOtterSpringValue = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/Utils/makeOtterSpringValue")
local shouldShowScrollArrowsForInputType = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/Utils/shouldShowScrollArrowsForInputType")
local getFixedTabHeight = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/Utils/getFixedTabHeight")
local module8 = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/ScrollingFrameWithIndicators/gradientTransparency")

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags")
local fFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local fFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlags.FFlagAXCategoryTabFullRowTapArea
local fFlagAXFixScrollingFrameGradientOverlap = AvatarExperienceFlags.FFlagAXFixScrollingFrameGradientOverlap
local fFlagAXTabGroupScrollOnlyWhenClipped = AvatarExperienceFlags.FFlagAXTabGroupScrollOnlyWhenClipped

local v5 = { dampingRatio = 1, frequency = 5 }

local v6 = { name = iconName.ChevronLargeLeft, variant = iconVariant.Filled }

local v7 = { name = iconName.ChevronLargeRight, variant = iconVariant.Filled }

local function scrollingFrameCanScrollLeft(p2): boolean
	return p2.CanvasPosition.X > 0
end

local function scrollingFrameCanScrollRight(data): boolean
	return data.AbsoluteCanvasSize.X - data.CanvasPosition.X > data.AbsoluteSize.X
end

local function getCanvasPosition(p2)
	return Vector2.new(p2, 0)
end

local function gradientTransparency(list, p2, p3)
	local v8 = 1 - p3
	local v9 = v8 * list[1]
	local v10 = v8 * list[2]
	local item = list[3]

	if item < 1 then
		return nil
	end

	local v11 = item < p2 and 1 or p2 / item
	local numberSequenceKeypoints = {}

	if v9 > 0 then
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(0, 1 - v9))
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v11, 1 - v9))
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(v11 + v11 * v9, 1))
	else
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(0, 1))
	end

	if v10 > 0 then
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1 - v11 * v10 - v11, 1))

		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1 - v11, 1 - v10))
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1, 1 - v10))
	else
		table.insert(numberSequenceKeypoints, NumberSequenceKeypoint.new(1, 1))
	end

	return NumberSequence.new(numberSequenceKeypoints)
end

local function makeGradientTransparency(p2, p3)
	return function(p4)
		if fFlagAXFixScrollingFrameGradientOverlap then
			return module8.fittedGradientTransparency(p4, p2, p3)
		end

		return gradientTransparency(p4, p2, p3)
	end
end

local function makeButtonTransparency(list)
	return 1 - list[1] * list[2]
end

local function isVisibleFromTransparency(p2): boolean
	return p2 < 1
end

local function ScrollingFrameWithIndicators(props, ref)
	local v8 = useTokens()

	local backgroundTransparency = props.BackgroundTransparency
		or v8.Color.Common.NavigationBar.Transparency
	local backgroundColor3 = props.BackgroundColor3 or v8.Color.Common.NavigationBar.Color3

	local v9 = if fFlagAXCategoryMenuVisualFixes then v8.Size.Size_150 else v8.Size.Size_100
	local v10 = fFlagAXCategoryTabFullRowTapArea and 0 or v9
	local v11 = if fFlagAXCategoryMenuVisualFixes then v10 * 2 else v10

	local v12 = v8.Size.Size_300 * 2

	local v13, v14 = useAnimatedBinding(0)
	local v15, v16 = useAnimatedBinding(0)
	local v17, v18 = React.useBinding(0)
	local v19, v20 = useAnimatedBinding(0)
	local state, setState = React.useState(false)

	local v21 = if fFlagAXCategoryMenuVisualFixes then shouldShowScrollArrowsForInputType((Responsive.useLastInput())) else nil
	local v22, v23

	if fFlagAXTabGroupScrollOnlyWhenClipped then
		local ref2 = React.useRef(nil)

		v22 = React.useCallback(function()
			ref2.current = nil
		end, {})
		v23 = ref2
	else
		v23 = nil
	end

	local v24, v25 = useAnimatedBinding(0, v22)
	local ref2 = React.useRef(nil)

	local v26 = React.useMemo(function()
		return v24:map(getCanvasPosition)
	end, {})

	local v27 = React.useMemo(function()
		local v28 = v12
		local v29 = backgroundTransparency
		return React.joinBindings({ v13, v15, v17 }):map(function(p2)
			if fFlagAXFixScrollingFrameGradientOverlap then
				return module8.fittedGradientTransparency(p2, v28, v29)
			end

			return gradientTransparency(p2, v28, v29)
		end)
	end, fFlagAXTabGroupScrollOnlyWhenClipped and { v12, backgroundTransparency } or {
		v8,
		backgroundTransparency
	})

	local v28 = React.useMemo(function()
		return React.joinBindings({ v15, v19 }):map(makeButtonTransparency)
	end, {})

	local v29 = React.useMemo(function()
		return React.joinBindings({ v13, v19 }):map(makeButtonTransparency)
	end, {})

	local v30 = React.useMemo(function()
		return v29:map(isVisibleFromTransparency)
	end, {})

	local v31 = React.useMemo(function()
		return v28:map(isVisibleFromTransparency)
	end, {})

	local v32 = React.useCallback(function()
		local current = ref2.current

		if current then
			v25(ReactOtter.instant(current.CanvasPosition.X))
			v25(makeOtterSpringValue(current.AbsoluteCanvasSize.X - current.AbsoluteSize.X, v5))

			if fFlagAXTabGroupScrollOnlyWhenClipped and v23 then
				v23.current = current.AbsoluteCanvasSize.X - current.AbsoluteSize.X
			end
		end
	end, {})

	local v33 = React.useCallback(function()
		local current = ref2.current

		if current then
			v25(ReactOtter.instant(current.CanvasPosition.X))
			v25(makeOtterSpringValue(0, v5))

			if fFlagAXTabGroupScrollOnlyWhenClipped and v23 then
				v23.current = 0
			end
		end
	end, {})

	local function onMouseEnter()
		if fFlagAXCategoryMenuVisualFixes and not v21 then
			return
		end

		v20(makeOtterSpringValue(1, v5))
		setState(true)
	end

	local function onMouseLeave()
		if fFlagAXCategoryMenuVisualFixes and not v21 then
			return
		end

		v20(makeOtterSpringValue(0, v5))
		setState(false)
	end

	if fFlagAXCategoryMenuVisualFixes then
		React.useEffect(function()
			if not v21 then
				v20(ReactOtter.instant(0))
				setState(false)
			end
		end, { v21 })
	end

	local function onCanvasChanged(data)
		v14(makeOtterSpringValue(data.CanvasPosition.X > 0 and 1 or 0, v5))
		v16(makeOtterSpringValue(data.AbsoluteCanvasSize.X - data.CanvasPosition.X > data.AbsoluteSize.X and 1 or 0, v5))
	end

	local function onSizeChanged(p2)
		v18(p2.AbsoluteSize.X)
	end

	React.useEffect(function()
		local current = ref2.current

		if current then
			local v34 = current.CanvasPosition.X > 0 and 1 or 0

			v14(ReactOtter.instant(v34))
			local v35 = current.AbsoluteCanvasSize.X - current.CanvasPosition.X > current.AbsoluteSize.X
				and 1
				or 0

			v16(ReactOtter.instant(v35))
		end
	end, {})

	if fFlagAXCategoryMenuVisualFixes then
		local v34 = React.useCallback(function(current)
			local current2 = ref2.current

			if current2 then
				v25(ReactOtter.instant(current2.CanvasPosition.X))
				v25(makeOtterSpringValue(current, v5))

				if fFlagAXTabGroupScrollOnlyWhenClipped and v23 then
					v23.current = current
				end
			end
		end, {})

		local v35 = React.useCallback(function(p2)
			if ref2.current then
				v25(ReactOtter.instant(p2))

				if fFlagAXTabGroupScrollOnlyWhenClipped and v23 then
					v23.current = nil
				end
			end
		end, {})

		React.useImperativeHandle(props.controllerRef, function()
			return {
				scrollToOffset = v34,
				setOffset = v35,
				getScrollingFrame = function()
					return ref2.current
				end,
				getScrollTarget = function()
					if v23 then
						return v23.current
					end

					return nil
				end,
				getObscuredEdgeInset = function()
					return v12 * 2
				end
			}
		end, fFlagAXTabGroupScrollOnlyWhenClipped and { v34, v35, v12 } or { v34, v35 })
	end

	local size_1000 = v8.Size.Size_1000
	local v34 = getFixedTabHeight(v8)

	local v35 = v10 + v34 + v11

	local createElement = React.createElement
	local v38 = if fFlagAXCategoryMenuVisualFixes then UDim2.new(1, 0, 0, size_1000) else UDim2.fromScale(1, 0)
	local v39 = if fFlagAXCategoryMenuVisualFixes then Enum.AutomaticSize.None else Enum.AutomaticSize.Y
	local v37 = {
		Size = v38,
		AutomaticSize = v39,
		ClipsDescendants = if fFlagAXCategoryMenuVisualFixes then false else nil,
		BackgroundTransparency = backgroundTransparency,
		BackgroundColor3 = backgroundColor3,
		LayoutOrder = props.LayoutOrder,
		ZIndex = props.ZIndex,
		Position = props.Position,
		BorderSizePixel = 0,
		ref = ref
	}

	local createElement2 = React.createElement

	local v43 = if fFlagAXCategoryMenuVisualFixes then UDim2.new(1, 0, 0, v35) else UDim2.fromScale(1, 0)

	local v44 = if fFlagAXCategoryMenuVisualFixes then UDim2.fromOffset(0, -v10) else nil

	local v45 = if fFlagAXCategoryMenuVisualFixes then Enum.AutomaticSize.None else Enum.AutomaticSize.Y
	local v42 = {
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		["ClipsDescendants"] = nil,
		ClipsDescendants = true,
		Size = v43,
		Position = v44,
		AutomaticSize = v45,
		Selectable = false,
		CanvasSize = UDim2.fromScale(1, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.XY,
		ScrollBarThickness = 0,
		BackgroundTransparency = 1,
		BorderSizePixel = 0
	}

	local v46 = if fFlagAXCategoryMenuVisualFixes then Enum.ElasticBehavior.Never else Enum.ElasticBehavior.Always
	v42.ElasticBehavior = v46

	v42.ScrollingDirection = Enum.ScrollingDirection.X
	v42.CanvasPosition = v26

	v42[React.Change.AbsoluteSize] = onSizeChanged
	v42[React.Change.CanvasSize] = onCanvasChanged
	v42[React.Change.AbsoluteCanvasSize] = onCanvasChanged
	v42[React.Change.CanvasPosition] = onCanvasChanged
	v42[React.Event.MouseEnter] = onMouseEnter
	v42[React.Event.MouseLeave] = onMouseLeave
	v42.ref = ref2
	local v47

	if fFlagAXCategoryMenuVisualFixes then
		v47 = {
			FocusCursorInset = React.createElement("UIPadding", {
				PaddingTop = UDim.new(0, v10),
				PaddingBottom = UDim.new(0, v11),
				PaddingLeft = UDim.new(0, v10),
				PaddingRight = UDim.new(0, v10)
			}),
			Content = React.createElement(React.Fragment, nil, props.children)
		}
	else
		v47 = React.createElement(React.Fragment, nil, props.children)
	end

	local children = {
		ScrollingFrame = createElement2("ScrollingFrame", v42, v47),
		OverlayFrame = 0
	}

	local createElement3 = React.createElement
	local v49 = {
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = backgroundColor3
	}

	local children2 = {
		Gradient = React.createElement("UIGradient", { Transparency = v27 }),
		LeftButton = 0,
		RightButton = 0
	}

	local createElement4 = React.createElement

	local v52 = if fFlagAXCategoryMenuVisualFixes then UDim2.new(0, 0, 0, v34 / 2) else UDim2.fromScale(0, 0.5)
	children2.LeftButton = createElement4(view, {
		Position = v52,
		AnchorPoint = Vector2.new(0, 0.5),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1,
		GroupTransparency = v29,
		Visible = v30
	}, React.createElement(iconButton, {
		isDisabled = not state,
		size = inputSize.Small,
		icon = v6,
		onActivated = v33
	}))

	local createElement5 = React.createElement

	local v55 = if fFlagAXCategoryMenuVisualFixes then UDim2.new(1, 0, 0, v34 / 2) else UDim2.fromScale(1, 0.5)
	children2.RightButton = createElement5(view, {
		Position = v55,
		AnchorPoint = Vector2.new(1, 0.5),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1,
		GroupTransparency = v28,
		Visible = v31
	}, React.createElement(iconButton, {
		isDisabled = not state,
		size = inputSize.Small,
		icon = v7,
		onActivated = v32
	}))
	children.OverlayFrame = createElement3("Frame", v49, children2)
	return createElement("Frame", v37, children)
end

return React.forwardRef(ScrollingFrameWithIndicators)
