local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Markdown")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local ChatScrollAnchorContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/ChatScrollAnchorContext")
local FFlagBuildExperienceStepTextAnimation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceStepTextAnimation")
local FFlagBuildExperienceTurnWorkTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceTurnWorkTelemetry")
local TurnWorkTelemetryContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/TurnWorkTelemetryContext")

local FFlagBuildExperienceChatAccordionScrollAnchor = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatAccordionScrollAnchor")
local v5 = if FFlagBuildExperienceStepTextAnimation then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/HeightReveal") else nil
local escapeRichText = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/escapeRichText")
local getMarkdownRendererProps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getMarkdownRendererProps")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

local markdownViewer = module2.Components.MarkdownViewer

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

local function getBodyText(body, answers)
	if answers == nil or #answers == 0 then
		return body
	end

	local v6 = {}

	if body ~= nil then
		table.insert(v6, escapeRichText(body))
	end

	for k, item in answers do
		local v7 = { `<b>{module9(item.question)}</b>` }

		for k2, answer in item.answers do
			table.insert(v7, `<font transparency="0.3">{module9(answer)}</font>`)
		end

		table.insert(v6, table.concat(v7, "\n"))
	end

	return table.concat(v6, "\n\n")
end

local function StepActivityRow(props)
	local v6 = Foundation.Hooks.useTokens()
	local v7 = React.useBinding(0)
	local size_500 = v6.Size.Size_500
	local body = props.body
	local answers = props.answers
	local v8 = not (answers == nil) and #answers > 0
	local bodyText = getBodyText(body, answers)
	local markdown = props.markdown
	local v9 = bodyText ~= nil or markdown ~= nil
	local v10 = React.useMemo(function()
		return getMarkdownRendererProps(v6, v6.Color.Content.Muted)
	end, { v6 })
	local isExpanded = props.isExpanded == true
	local onToggle = props.onToggle

	local ref = if FFlagBuildExperienceChatAccordionScrollAnchor then React.useRef(nil) else nil

	local v11 = if FFlagBuildExperienceChatAccordionScrollAnchor then React.useContext(ChatScrollAnchorContext) else nil

	local v12 = if FFlagBuildExperienceTurnWorkTelemetry then React.useContext(TurnWorkTelemetryContext) else nil
	local index = props.index

	if FFlagBuildExperienceTurnWorkTelemetry then
		local v13 = isExpanded and v9
		local ref2 = React.useRef(index)
		ref2.current = index
		React.useEffect(function()
			if v12 == nil or not v13 then
				return nil
			end

			local current = ref2.current
			local stepSpan = v12.openStepSpan(current)
			return function()
				v12.closeStepSpan(stepSpan)
			end
		end, { v12, v13 })
	end

	local v13 = React.useCallback(function()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v11 ~= nil and ref ~= nil then
			v11(ref.current)
		end

		if v12 ~= nil then
			v12.recordStepToggle(index, not isExpanded)
		end

		if onToggle ~= nil then
			onToggle()
		end
	end, FFlagBuildExperienceTurnWorkTelemetry and { v11, onToggle, v12, index, isExpanded } or { v11, onToggle })

	local v14, v15 = string.match(props.title, "^(%S+)%s+(.*)$")
	local v16 = `<b>{module9(v14 or props.title)}</b>`

	if v15 ~= nil and v15 ~= "" then
		v16 ..= ` <font color="{`#{v6.Color.Content.Muted.Color3:ToHex()}`}">{module9(v15)}</font>`
	end

	local v17

	if FFlagBuildExperienceStepTextAnimation or isExpanded and (bodyText ~= nil or markdown ~= nil) then
		local createElement = React.createElement

		local createElement2 = React.createElement
		local v21 = {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(size_500, 0),
			tag = "self-stretch"
		}

		local v23 = if props.isLast ~= true or not not v8 then React.createElement(view, {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.fromScale(0.5, 0),
			Size = UDim2.new(0, 1, 1, 0),
			testId = "StepActivityRow.Rail",
			tag = "bg-shift-200"
		}) else nil
		local children = {
			Gutter = createElement2(view, v21, { Rail = v23 }),
			Content = 0
		}

		local createElement3 = React.createElement

		local v27 = if bodyText ~= nil then React.createElement(text, {
			LayoutOrder = 1,
			RichText = v8,
			Text = bodyText,
			testId = "StepActivityRow.Body",
			tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted"
		}) else nil

		local v28 = if markdown ~= nil then React.createElement(markdownViewer, {
			Markdown = markdown,
			WrapperProps = {
				LayoutOrder = 2,
				tag = "col size-full-0 auto-y text-body-small content-muted",
				testId = "StepActivityRow.Markdown"
			},
			MarkdownRendererProps = v10
		}) else nil
		children.Content = createElement3(view, {
			LayoutOrder = 2,
			tag = "col gap-small fill auto-y"
		}, {
			Text = v27,
			Markdown = v28
		})
		v17 = createElement(
			view,
			{
				LayoutOrder = 2,
				tag = "row gap-small size-full-0 auto-y padding-y-xxsmall"
			},
			children
		)
	end

	local createElement = React.createElement
	local v19 = { LayoutOrder = props.LayoutOrder, tag = "col size-full-0 auto-y" }

	local createElement2 = React.createElement
	local v22 = {
		LayoutOrder = 1,
		ref = ref,
		onActivated = if v9 then v13 else nil,
		stateLayer = { affordance = stateLayerAffordance.None },
		tag = "row align-y-top gap-small size-full-0 auto-y",
		testId = "StepActivityRow.Summary"
	}

	local createElement3 = React.createElement
	local v25 = {
		LayoutOrder = 1,
		Size = UDim2.fromOffset(size_500, size_500),
		tag = "align-x-center align-y-center"
	}

	local v27 = if props.isRunning ~= true and props.isFailed ~= true then React.createElement(icon, {
		name = iconName.Check,
		size = iconSize.Medium,
		style = v6.Color.Content.Default,
		testId = "StepActivityRow.Check"
	}) else nil

	local v28 = if props.isRunning ~= true and props.isFailed == true then React.createElement(icon, {
		name = iconName.X,
		size = iconSize.Medium,
		style = v6.Color.Content.Default,
		testId = "StepActivityRow.Failed"
	}) else nil

	local v29 = if props.isRunning == true then React.createElement(
		view,
		{ GroupTransparency = v7, tag = "auto-xy clip" },
		{
			Progress = React.createElement(progress, {
				shape = progressShape.Circle,
				size = progressSize.Small,
				testId = "StepActivityRow.Spinner"
			})
		}
	) else nil
	local children = {
		Marker = createElement3(view, v25, { Check = v27, Failed = v28, Spinner = v29 }),
		Title = React.createElement(text, {
			LayoutOrder = 2,
			RichText = true,
			Text = v16,
			testId = "StepActivityRow.Title",
			tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-emphasis"
		}),
		Chevron = 0
	}
	local v30

	if v9 then
		local createElement4 = React.createElement
		local v32 = {
			LayoutOrder = 3,
			Size = UDim2.fromOffset(v6.Size.Size_300, size_500)
		}

		local createElement5 = React.createElement
		local v34 = {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			name = 0,
			size = 0,
			style = 0,
			testId = "StepActivityRow.Chevron"
		}
		local v35 = if isExpanded then iconName.ChevronSmallUp else iconName.ChevronSmallDown
		v34.name = v35
		v34.size = iconSize.XSmall
		v34.style = v6.Color.Content.Muted
		v30 = createElement4(view, v32, {
			Icon = createElement5(icon, v34),
			HitArea = React.createElement(view, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(v6.Size.Size_1000, v6.Size.Size_800),
				onActivated = v13,
				selection = { Selectable = false },
				stateLayer = { affordance = stateLayerAffordance.None },
				testId = "StepActivityRow.ChevronHitArea"
			})
		})
	end

	children.Chevron = v30
	local v20 = {
		Step = createElement2(view, v22, children),
		Body = 0,
		Connector = 0
	}

	if FFlagBuildExperienceStepTextAnimation then
		v17 = React.createElement(v5, {
			LayoutOrder = 2,
			isOpen = isExpanded and v9
		}, { Body = v17 })
	end

	v20.Body = v17

	local v31 = if props.isLast ~= true then React.createElement(
		view,
		{
			LayoutOrder = 3,
			Size = UDim2.fromOffset(size_500, v6.Size.Size_250),
			tag = "align-x-center align-y-center"
		},
		{
			Line = React.createElement(view, {
				Size = UDim2.fromOffset(1, v6.Size.Size_150),
				testId = "StepActivityRow.Connector",
				tag = "bg-shift-200"
			})
		}
	) else nil
	v20.Connector = v31
	return createElement(view, v19, v20)
end

return StepActivityRow
