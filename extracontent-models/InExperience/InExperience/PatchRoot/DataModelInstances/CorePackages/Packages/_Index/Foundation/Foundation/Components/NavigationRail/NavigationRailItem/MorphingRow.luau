local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local MorphingRowIndicator = require(script.Parent.MorphingRowIndicator)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local Text = require(Foundation.Components.Text)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local joinBindables = require(Foundation.Utility.joinBindables)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function getLabelTransparency(p: number) -- 2 equivalent calls inferred from this helper
	return (math.clamp(p / 0.25, 0, 1))
end

local function mapOffset(object, fn, fn2) -- 5 equivalent calls inferred from this helper
	return object:map(function(p)
		local v = fn2 == nil and 0 or fn2(p)
		return UDim2.fromOffset(fn(p), v)
	end)
end

local function MorphingRow(props)
	local v = useTokens()
	local size_1000 = v.Size.Size_1000
	local size_600 = v.Size.Size_600
	local size_200 = v.Size.Size_200
	local size_1400 = v.Size.Size_1400
	local v2

	if props.showCaption then
		v2 = size_1400
	else
		v2 = size_1000
	end

	local v3 = v.Typography.CaptionSmall.FontSize * v.Typography.CaptionSmall.LineHeight
	local v4 = (size_1000 - size_600) / 2
	local v5 = v4 + size_600 + v.Size.Size_100

	local value = props.indicator and props.indicator.value
	local v6 = value ~= nil
	local v7

	if value == nil then
		v7 = false
	else
		v7 = value >= 10
	end

	local thicker = v.Stroke.Thicker
	local size_50 = v.Size.Size_50

	local v8 = if v6 then v.Size.Size_400 else v.Size.Size_200
	local v9 = if v6 then v.Size.Size_500 else v8
	local large

	if v6 then
		large = StatusIndicatorSize.Large
	end

	local badgeWidth, v10 = React.useBinding(0)
	local v11 = v9 + thicker * 2
	local onAbsoluteSizeChanged = React.useCallback(function(p)
		local v12 = p.AbsoluteSize.X
		local y = p.AbsoluteSize.Y

		if v11 > 0 and y > 0 then
			v12 = v12 * v11 / y
		end

		v10(v12)
	end, { v10, v11 })
	React.useEffect(function()
		if props.indicator == nil then
			v10(0)
		end
	end, { props.indicator, v10 })

	local metrics2 = React.useMemo(function()
		local size_300 = v.Size.Size_300
		local size_100 = v.Size.Size_100
		local v12 = size_300 + size_100 + size_1000 / 2
		local v13 = size_1000
		local v14

		if props.showCaption then
			v14 = v5 + v3 + size_200
		else
			v14 = size_1000
		end

		local v15 = v12 - size_1000 / 2

		return React.joinBindings({ railWidth = props.railWidth, progress = props.collapseProgress }):map(function(p)
			local railWidth = p.railWidth
			local progress = p.progress
			local flowWidth = railWidth - 2 * size_300
			local boxWidth = v2 + (1 - progress) * (flowWidth - v2)
			local boxLeft

			if props.showCaption then
				boxLeft = (v12 - v2 / 2) * progress + size_300 * (1 - progress)
			else
				boxLeft = size_100 * progress
			end

			local slotLeft

			if props.showCaption then
				slotLeft = v15 - boxLeft
			else
				slotLeft = size_100 * (1 - progress)
			end

			local glyphRight = slotLeft + v4 + size_600
			local trailingRight = boxWidth - size_200

			if props.showCaption then
				flowWidth = railWidth
			end

			return {
				progress = progress,
				flowWidth = flowWidth,
				boxWidth = boxWidth,
				boxLeft = boxLeft,
				height = v13 + progress * (v14 - v13),
				slotLeft = slotLeft,
				glyphRight = glyphRight,
				trailingRight = trailingRight
			}
		end)
	end, {
		props.railWidth,
		props.collapseProgress,
		props.showCaption,
		v,
		size_1000,
		size_600,
		size_200,
		v2,
		v3,
		v5,
		v4
	})

	local v12 = React.useMemo(function()
		local function fn(p)
			return p.flowWidth
		end
		local function fn2(p)
			return p.height
		end

		local v12 = {
			containerSize = metrics2:map(function(p)
				local v12 = fn2 == nil and 0 or fn2(p)
				return UDim2.fromOffset(fn(p), v12)
			end),
			boxSize = 0,
			boxPosition = 0,
			iconPosition = 0,
			sidePosition = 0,
			sideSize = 0,
			sideTransparency = 0,
			captionTransparency = 0,
			captionPosition = 0,
			expandedIndicatorPosition = 0,
			collapsedIndicatorPosition = 0
		}

		local function fn3(p)
			return p.boxWidth
		end
		local function fn4(p)
			return p.height
		end

		v12.boxSize = mapOffset(metrics2, fn3, fn4) -- inferred equivalent call

		local function fn5(p)
			return p.boxLeft
		end

		v12.boxPosition = mapOffset(metrics2, fn5) -- inferred equivalent call

		local function fn6(p)
			return p.slotLeft
		end

		v12.iconPosition = mapOffset(metrics2, fn6) -- inferred equivalent call

		local function fn7(p)
			return p.slotLeft + size_1000
		end

		v12.sidePosition = mapOffset(metrics2, fn7) -- inferred equivalent call

		v12.sideSize = joinBindables({ metrics = metrics2, badgeWidth = badgeWidth }, function(p)
			local metrics = p.metrics

			local v13 = not (p.badgeWidth > 0) and 0 or p.badgeWidth + size_200 - thicker

			return UDim2.fromOffset(math.max(0, metrics.boxWidth - (metrics.slotLeft + size_1000) - v13), size_1000)
		end)

		v12.sideTransparency = metrics2:map(function(p)
			return getLabelTransparency(p.progress) -- inferred equivalent call
		end)

		v12.captionTransparency = metrics2:map(function(p)
			return getLabelTransparency(1 - p.progress) -- inferred equivalent call
		end)

		local function fn8(p)
			return p.slotLeft + size_1000 / 2
		end
		local function fn9(_)
			return v5
		end

		v12.captionPosition = mapOffset(metrics2, fn8, fn9) -- inferred equivalent call

		v12.expandedIndicatorPosition = metrics2:map(function(p)
			return UDim2.fromOffset(p.boxLeft + p.trailingRight + thicker, size_1000 / 2)
		end)

		v12.collapsedIndicatorPosition = metrics2:map(function(p)
			local v13 = p.boxLeft + p.glyphRight

			if not v6 then
				return UDim2.fromOffset(v13 - size_50, v4 + size_50)
			end

			local v14 = (not props.showCaption and 0 or v4 - (v.Size.Size_200 - thicker)) - thicker

			if v7 then
				return UDim2.fromOffset(v13 + v.Size.Size_250 + thicker * 2, v14)
			end

			return UDim2.fromOffset(v13 + v.Size.Size_50, v14)
		end)
		return v12
	end, {
		metrics2,
		size_1000,
		v5,
		thicker,
		size_200,
		badgeWidth,
		v6,
		v7,
		props.showCaption,
		v,
		v4,
		size_50
	})

	local isResizing = props.isResizing == true
	local v13 = props.indicator ~= nil
	local v14 = v13 and (isResizing or v12.sideTransparency:getValue() < 1)
	local v15 = v13 and (isResizing or v12.captionTransparency:getValue() < 1)

	local createElement = React.createElement
	local v16 = { Size = v12.containerSize, LayoutOrder = 3 }

	local createElement2 = React.createElement
	local v17 = {
		Position = v12.boxPosition,
		Size = v12.boxSize,
		tag = { ["radius-medium clip"] = true, ["bg-shift-200"] = props.isActive },
		ZIndex = 2,
		onActivated = props.onActivated,
		onStateChanged = props.onStateChanged,
		selection = {
			Selectable = props.onActivated ~= nil
		},
		stateLayer = props.onActivated == nil and { affordance = StateLayerAffordance.None } or nil,
		ref = props.rowRef,
		testId = `{props.testId}--row`
	}
	local caption

	if props.showCaption then
		caption = React.createElement(
			View,
			{
				AnchorPoint = Vector2.new(0.5, 0),
				Position = v12.captionPosition,
				Size = UDim2.fromOffset(size_1400, v3)
			},
			{
				Text = React.createElement(Text, {
					Text = props.text,
					textStyle = v12.captionTransparency:map(function(transparency: number)
						return { Transparency = transparency }
					end),
					tag = {
						["size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end"] = true,
						["content-emphasis"] = props.isActive,
						["content-default"] = not props.isActive
					},
					testId = `{props.testId}--caption`
				})
			}
		)
	end

	local v18 = {
		Caption = caption,
		Icon = React.createElement(
			View,
			{
				Position = v12.iconPosition,
				tag = "row align-x-center align-y-center size-1000-1000"
			},
			props.icon
		),
		Label = 0
	}
	local label

	if props.showSideLabel then
		label = React.createElement(
			View,
			{
				Position = v12.sidePosition,
				Size = v12.sideSize,
				tag = "row align-y-center padding-x-small"
			},
			{
				Text = React.createElement(Text, {
					Text = props.text,
					textStyle = v12.sideTransparency:map(function(transparency: number)
						return { Transparency = transparency }
					end),
					tag = {
						["size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end"] = true,
						["content-emphasis"] = props.isActive,
						["content-default"] = not props.isActive
					},
					testId = `{props.testId}--text`
				})
			}
		)
	end

	v18.Label = label
	local v19 = {
		Box = createElement2(View, v17, v18),
		ExpandedIndicator = 0,
		CollapsedIndicator = 0
	}
	local expandedIndicator

	if v14 then
		expandedIndicator = React.createElement(View, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = v12.expandedIndicatorPosition,
			onAbsoluteSizeChanged = onAbsoluteSizeChanged,
			ZIndex = 3,
			Size = UDim2.fromOffset(0, v11),
			padding = thicker,
			tag = "auto-x",
			testId = `{props.testId}--indicator-expanded`
		}, {
			Badge = React.createElement(MorphingRowIndicator, {
				indicator = props.indicator,
				size = large,
				transparency = v12.sideTransparency,
				testId = `{props.testId}--expanded-badge`
			})
		})
	end

	v19.ExpandedIndicator = expandedIndicator
	local collapsedIndicator

	if v15 then
		local createElement3 = React.createElement
		local vector2

		if v6 then
			if v7 then
				vector2 = Vector2.new(1, 0)
			else
				vector2 = Vector2.new(0.5, 0)
			end
		else
			vector2 = Vector2.new(0.5, 0.5)
		end

		local v20 = {
			AnchorPoint = vector2,
			Position = v12.collapsedIndicatorPosition,
			ZIndex = 3,
			Size = UDim2.fromOffset(0, v8 + thicker * 2),
			backgroundStyle = 0,
			tag = "auto-x radius-circle",
			testId = 0
		}
		local backgroundStyle

		if props.indicatorPlate ~= nil then
			backgroundStyle = joinBindables(
				{ style = props.indicatorPlate, fade = v12.captionTransparency },
				function(p)
					return {
						Color3 = p.style.Color3,
						Transparency = blendTransparencies(p.style.Transparency, p.fade)
					}
				end
			)
		end

		v20.backgroundStyle = backgroundStyle

		v20.testId = `{props.testId}--indicator-collapsed`
		collapsedIndicator = createElement3(View, v20, {
			Badge = React.createElement(MorphingRowIndicator, {
				indicator = props.indicator,
				mask = props.indicatorMask,
				transparency = v12.captionTransparency,
				testId = `{props.testId}--collapsed-badge`
			})
		})
	end

	v19.CollapsedIndicator = collapsedIndicator
	return createElement(View, v16, v19)
end

return MorphingRow
