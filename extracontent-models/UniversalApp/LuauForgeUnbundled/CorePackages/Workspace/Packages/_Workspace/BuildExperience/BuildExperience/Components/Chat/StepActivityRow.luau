local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local ChatScrollAnchorContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/ChatScrollAnchorContext")
local FFlagBuildExperienceTurnWorkTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceTurnWorkTelemetry")
local TurnWorkTelemetryContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/TurnWorkTelemetryContext")

local FFlagBuildExperienceChatAccordionScrollAnchor = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatAccordionScrollAnchor")
local escapeRichText = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/escapeRichText")

local icon = Foundation.Icon
local progress = Foundation.Progress
local text = Foundation.Text
local view = Foundation.View

local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local progressShape = Foundation.Enums.ProgressShape
local progressSize = Foundation.Enums.ProgressSize
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function colorToHex(p2)
	return `#{p2.Color3:ToHex()}`
end

local function StepActivityRow(props)
	local v5 = Foundation.Hooks.useTokens()
	local v6 = React.useBinding(0)
	local size_500 = v5.Size.Size_500
	local body = props.body
	local v7 = body ~= nil
	local isExpanded = props.isExpanded == true
	local onToggle = props.onToggle

	local ref = if FFlagBuildExperienceChatAccordionScrollAnchor then React.useRef(nil) else nil

	local v8 = if FFlagBuildExperienceChatAccordionScrollAnchor then React.useContext(ChatScrollAnchorContext) else nil

	local v9 = if FFlagBuildExperienceTurnWorkTelemetry then React.useContext(TurnWorkTelemetryContext) else nil
	local index = props.index
	local v10 = React.useCallback(function()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v8 ~= nil and ref ~= nil then
			v8(ref.current)
		end

		if v9 ~= nil then
			v9.recordStepToggle(index, not isExpanded)
		end

		if onToggle ~= nil then
			onToggle()
		end
	end, FFlagBuildExperienceTurnWorkTelemetry and { v8, onToggle, v9, index, isExpanded } or { v8, onToggle })

	local v11, v12 = string.match(props.title, "^(%S+)%s+(.*)$")
	local v13 = `<b>{module7(v11 or props.title)}</b>`

	if v12 ~= nil and v12 ~= "" then
		v13 ..= ` <font color="{`#{v5.Color.Content.Muted.Color3:ToHex()}`}">{module7(v12)}</font>`
	end

	local createElement = React.createElement
	local v15 = { LayoutOrder = props.LayoutOrder, tag = "col size-full-0 auto-y" }

	local createElement2 = React.createElement
	local v18 = {
		LayoutOrder = 1,
		ref = ref,
		onActivated = if v7 then v10 else nil,
		stateLayer = { affordance = stateLayerAffordance.None },
		tag = "row align-y-top gap-small size-full-0 auto-y",
		testId = "StepActivityRow.Summary"
	}

	local createElement3 = React.createElement
	local v21 = {
		LayoutOrder = 1,
		Size = UDim2.fromOffset(size_500, size_500),
		tag = "align-x-center align-y-center"
	}

	local v23 = if props.isRunning ~= true then React.createElement(text, {
		Text = tostring(props.index),
		testId = "StepActivityRow.Number",
		tag = "auto-xy text-body-small content-default"
	}) else nil

	local v24 = if props.isRunning == true then React.createElement(
		view,
		{ GroupTransparency = v6, tag = "auto-xy clip" },
		{
			Progress = React.createElement(progress, {
				shape = progressShape.Circle,
				size = progressSize.Small,
				testId = "StepActivityRow.Spinner"
			})
		}
	) else nil
	local children = {
		Marker = createElement3(view, v21, { Number = v23, Spinner = v24 }),
		Title = React.createElement(text, {
			LayoutOrder = 2,
			RichText = true,
			Text = v13,
			testId = "StepActivityRow.Title",
			tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-emphasis"
		}),
		Chevron = 0
	}
	local v25

	if v7 then
		local createElement4 = React.createElement
		local v27 = {
			LayoutOrder = 3,
			Size = UDim2.fromOffset(v5.Size.Size_300, size_500)
		}

		local createElement5 = React.createElement
		local v29 = {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			name = 0,
			size = 0,
			style = 0,
			testId = "StepActivityRow.Chevron"
		}
		local v30 = if isExpanded then iconName.ChevronSmallUp else iconName.ChevronSmallDown
		v29.name = v30
		v29.size = iconSize.XSmall
		v29.style = v5.Color.Content.Muted
		v25 = createElement4(view, v27, {
			Icon = createElement5(icon, v29),
			HitArea = React.createElement(view, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(v5.Size.Size_1000, v5.Size.Size_800),
				onActivated = v10,
				selection = { Selectable = false },
				stateLayer = { affordance = stateLayerAffordance.None },
				testId = "StepActivityRow.ChevronHitArea"
			})
		})
	end

	children.Chevron = v25
	local v16 = {
		Step = createElement2(view, v18, children),
		Body = 0,
		Connector = 0
	}
	local v26

	if isExpanded and body ~= nil then
		local createElement4 = React.createElement

		local v29 = {
			Gutter = React.createElement(view, {
				LayoutOrder = 1,
				Size = UDim2.fromOffset(size_500, 0)
			}),
			Text = 0
		}

		local createElement5 = React.createElement

		local v33 = if props.isLast ~= true then React.createElement(view, {
			Position = UDim2.fromOffset(-(v5.Gap.Small + size_500 / 2), 0),
			Size = UDim2.new(0, 1, 1, 0),
			testId = "StepActivityRow.Rail",
			tag = "bg-shift-200"
		}) else nil
		v29.Text = createElement5(
			text,
			{
				LayoutOrder = 2,
				Text = body,
				testId = "StepActivityRow.Body",
				tag = "fill auto-y text-body-small text-wrap text-align-x-left content-muted"
			},
			{ Rail = v33 }
		)
		v26 = createElement4(
			view,
			{
				LayoutOrder = 2,
				tag = "row gap-small size-full-0 auto-y padding-y-xxsmall"
			},
			v29
		)
	end

	v16.Body = v26

	local v27 = if props.isLast ~= true then React.createElement(
		view,
		{
			LayoutOrder = 3,
			Size = UDim2.fromOffset(size_500, v5.Size.Size_250),
			tag = "align-x-center align-y-center"
		},
		{
			Line = React.createElement(view, {
				Size = UDim2.fromOffset(1, v5.Size.Size_150),
				testId = "StepActivityRow.Connector",
				tag = "bg-shift-200"
			})
		}
	) else nil
	v16.Connector = v27
	return createElement(view, v15, v16)
end

return StepActivityRow
