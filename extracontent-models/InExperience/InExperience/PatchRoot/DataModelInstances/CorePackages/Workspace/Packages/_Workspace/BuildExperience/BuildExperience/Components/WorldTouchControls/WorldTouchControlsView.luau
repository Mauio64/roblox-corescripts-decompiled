local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Icon = Foundation.Icon
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize

local function fadeStyle(object, color3: Color3, transparency: number?) -- 1 equivalent call inferred from this helper
	local v = transparency or 0
	return object:map(function(p: number)
		return {
			Color3 = color3,
			Transparency = 1 - (1 - v) * p
		}
	end)
end

local function renderCorner() -- 3 equivalent calls inferred from this helper
	return React.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) })
end

local function renderPressArea(callback)
	return React.createElement("Frame", {
		Active = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		[React.Event.InputBegan] = callback
	})
end

local function renderHoldButton(p, opacity, name: string, position: UDim2, callback, testId: string)
	local createElement = React.createElement
	local v = {
		tag = "anchor-bottom-right",
		Position = position,
		Size = UDim2.fromOffset(56, 56),
		backgroundStyle = 0,
		testId = 0
	}
	local color3 = p.Color.Surface.Surface_0.Color3
	local v2 = 0.35
	v.backgroundStyle = opacity:map(function(p2: number)
		return {
			Color3 = color3,
			Transparency = 1 - (1 - v2) * p2
		}
	end)
	v.testId = testId
	return createElement(View, v, {
		Corner = renderCorner(), -- inferred equivalent call
		Icon = React.createElement(Icon, {
			name = name,
			size = IconSize.Medium,
			style = fadeStyle(opacity, p.Color.Content.Emphasis.Color3, p.Color.Content.Emphasis.Transparency), -- inferred equivalent call
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5)
		}),
		PressArea = renderPressArea(callback)
	})
end

local function WorldTouchControlsView(props)
	local v = Foundation.Hooks.useTokens()
	local area = props.area

	if not props.isVisible or area == nil or area.Width <= 0 or area.Height <= 0 then
		return nil
	end

	local v2 = props.stickRadius * 2
	local createElement = React.createElement
	local v3 = {
		Position = UDim2.fromOffset(area.Min.X, area.Min.Y),
		Size = UDim2.fromOffset(area.Width, area.Height),
		testId = "WorldTouchControls"
	}

	local createElement2 = React.createElement
	local v4 = {
		tag = "anchor-bottom-left",
		Position = UDim2.new(0, 24, 1, -24),
		Size = UDim2.fromOffset(v2, v2),
		backgroundStyle = 0,
		testId = "WorldTouchControls.Stick"
	}
	local opacity = props.opacity
	local color3 = v.Color.Surface.Surface_0.Color3
	local v5 = 0.5
	v4.backgroundStyle = opacity:map(function(p: number)
		return {
			Color3 = color3,
			Transparency = 1 - (1 - v5) * p
		}
	end)

	local v6 = { Corner = renderCorner(), Knob = 0, PressArea = 0 } -- inferred equivalent call

	local createElement3 = React.createElement
	local v7 = {
		tag = "anchor-center-center",
		Position = props.knobOffset:map(function(vector2: Vector2)
			return UDim2.new(0.5, vector2.X, 0.5, vector2.Y)
		end),
		Size = UDim2.fromOffset(48, 48),
		backgroundStyle = 0,
		testId = "WorldTouchControls.Knob"
	}
	local opacity2 = props.opacity
	local color3_2 = v.Color.Content.Emphasis.Color3
	local v8 = 0.15
	v7.backgroundStyle = opacity2:map(function(p: number)
		return {
			Color3 = color3_2,
			Transparency = 1 - (1 - v8) * p
		}
	end)
	v6.Knob = createElement3(View, v7, { Corner = renderCorner() }) -- inferred equivalent call

	v6.PressArea = renderPressArea(props.onStickInputBegan)
	return createElement(View, v3, {
		Stick = createElement2(View, v4, v6),
		Raise = renderHoldButton(
			v,
			props.opacity,
			IconName.ChevronLargeUp,
			UDim2.new(1, -24, 1, -92),
			props.onRaiseInputBegan,
			"WorldTouchControls.Raise"
		),
		Lower = renderHoldButton(
			v,
			props.opacity,
			IconName.ChevronLargeDown,
			UDim2.new(1, -24, 1, -24),
			props.onLowerInputBegan,
			"WorldTouchControls.Lower"
		)
	})
end

return WorldTouchControlsView
