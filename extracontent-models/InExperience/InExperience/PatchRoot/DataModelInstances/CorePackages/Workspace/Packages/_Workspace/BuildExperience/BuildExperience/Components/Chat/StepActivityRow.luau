local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local escapeRichText = require(BuildExperience.utils.escapeRichText)

local Icon = Foundation.Icon
local Progress = Foundation.Progress
local Text = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function colorToHex(muted) -- 1 equivalent call inferred from this helper
	return `#{muted.Color3:ToHex()}`
end

local function StepActivityRow(props)
	local v = Foundation.Hooks.useTokens()
	local groupTransparency = React.useBinding(0)
	local size_500 = v.Size.Size_500
	local body = props.body
	local v2 = body ~= nil
	local isExpanded = props.isExpanded == true
	local onToggle = props.onToggle
	local ref

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		ref = React.useRef(nil)
	else
		ref = nil
	end

	local v3

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		v3 = React.useContext(ChatScrollAnchorContext)
	else
		v3 = nil
	end

	local v4

	if FFlagBuildExperienceTurnWorkTelemetry then
		v4 = React.useContext(TurnWorkTelemetryContext)
	else
		v4 = nil
	end

	local index = props.index
	local onActivated = React.useCallback(function()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v3 ~= nil and ref ~= nil then
			v3(ref.current)
		end

		if v4 ~= nil then
			v4.recordStepToggle(index, not isExpanded)
		end

		if onToggle ~= nil then
			onToggle()
		end
	end, FFlagBuildExperienceTurnWorkTelemetry and { v3, onToggle, v4, index, isExpanded } or { v3, onToggle })

	local v5, v6 = string.match(props.title, "^(%S+)%s+(.*)$")
	local text = `<b>{escapeRichText(v5 or props.title)}</b>`

	if v6 ~= nil and v6 ~= "" then
		text ..= ` <font color="{colorToHex(v.Color.Content.Muted)}">{escapeRichText(v6)}</font>` -- inferred equivalent call
	end

	local createElement = React.createElement
	local v7 = { LayoutOrder = props.LayoutOrder, tag = "col size-full-0 auto-y" }

	local createElement2 = React.createElement
	local v8 = {
		LayoutOrder = 1,
		ref = ref,
		onActivated = nil,
		stateLayer = 0,
		tag = "row align-y-top gap-small size-full-0 auto-y",
		testId = "StepActivityRow.Summary"
	}
	local onActivated2

	if v2 then
		onActivated2 = onActivated
	end

	v8.onActivated = onActivated2
	v8.stateLayer = { affordance = StateLayerAffordance.None }

	local createElement3 = React.createElement
	local v9 = {
		LayoutOrder = 1,
		Size = UDim2.fromOffset(size_500, size_500),
		tag = "align-x-center align-y-center"
	}
	local number

	if props.isRunning ~= true then
		number = React.createElement(Text, {
			Text = tostring(props.index),
			testId = "StepActivityRow.Number",
			tag = "auto-xy text-body-small content-default"
		})
	end

	local spinner

	if props.isRunning == true then
		spinner = React.createElement(View, {
			GroupTransparency = groupTransparency,
			tag = "auto-xy clip"
		}, {
			Progress = React.createElement(Progress, {
				shape = ProgressShape.Circle,
				size = ProgressSize.Small,
				testId = "StepActivityRow.Spinner"
			})
		})
	end

	local children = {
		Marker = createElement3(View, v9, { Number = number, Spinner = spinner }),
		Title = React.createElement(Text, {
			LayoutOrder = 2,
			RichText = true,
			Text = text,
			testId = "StepActivityRow.Title",
			tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-emphasis"
		}),
		Chevron = 0
	}
	local chevron

	if v2 then
		local createElement4 = React.createElement
		local v10 = {
			LayoutOrder = 3,
			Size = UDim2.fromOffset(v.Size.Size_300, size_500)
		}

		local createElement5 = React.createElement
		local v11 = {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			name = 0,
			size = 0,
			style = 0,
			testId = "StepActivityRow.Chevron"
		}
		local name

		if isExpanded then
			name = IconName.ChevronSmallUp
		else
			name = IconName.ChevronSmallDown
		end

		v11.name = name
		v11.size = IconSize.XSmall
		v11.style = v.Color.Content.Muted
		chevron = createElement4(View, v10, {
			Icon = createElement5(Icon, v11),
			HitArea = React.createElement(View, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(v.Size.Size_1000, v.Size.Size_800),
				onActivated = onActivated,
				selection = { Selectable = false },
				stateLayer = { affordance = StateLayerAffordance.None },
				testId = "StepActivityRow.ChevronHitArea"
			})
		})
	end

	children.Chevron = chevron
	local v10 = {
		Step = createElement2(View, v8, children),
		Body = 0,
		Connector = 0
	}
	local body2

	if isExpanded and body ~= nil then
		local createElement4 = React.createElement

		local v11 = {
			Gutter = React.createElement(View, {
				LayoutOrder = 1,
				Size = UDim2.fromOffset(size_500, 0)
			}),
			Text = 0
		}

		local createElement5 = React.createElement
		local rail

		if props.isLast ~= true then
			rail = React.createElement(View, {
				Position = UDim2.fromOffset(-(v.Gap.Small + size_500 / 2), 0),
				Size = UDim2.new(0, 1, 1, 0),
				testId = "StepActivityRow.Rail",
				tag = "bg-shift-200"
			})
		end

		v11.Text = createElement5(
			Text,
			{
				LayoutOrder = 2,
				Text = body,
				testId = "StepActivityRow.Body",
				tag = "fill auto-y text-body-small text-wrap text-align-x-left content-muted"
			},
			{ Rail = rail }
		)
		body2 = createElement4(
			View,
			{ LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y padding-y-xxsmall" },
			v11
		)
	end

	v10.Body = body2
	local connector

	if props.isLast ~= true then
		connector = React.createElement(
			View,
			{
				LayoutOrder = 3,
				Size = UDim2.fromOffset(size_500, v.Size.Size_250),
				tag = "align-x-center align-y-center"
			},
			{
				Line = React.createElement(View, {
					Size = UDim2.fromOffset(1, v.Size.Size_150),
					testId = "StepActivityRow.Connector",
					tag = "bg-shift-200"
				})
			}
		)
	end

	v10.Connector = connector
	return createElement(View, v7, v10)
end

return StepActivityRow
