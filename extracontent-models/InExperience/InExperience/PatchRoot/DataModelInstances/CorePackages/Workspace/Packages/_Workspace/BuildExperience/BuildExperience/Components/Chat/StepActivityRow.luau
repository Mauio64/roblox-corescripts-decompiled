local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local Markdown = require(parent.Markdown)
local React = require(parent.React)

local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local FFlagBuildExperienceStepTextAnimation = require(BuildExperience.Flags.FFlagBuildExperienceStepTextAnimation)
local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local HeightReveal

if FFlagBuildExperienceStepTextAnimation then
	HeightReveal = require(script.Parent.HeightReveal)
else
	HeightReveal = nil
end

local escapeRichText = require(BuildExperience.utils.escapeRichText)
local getMarkdownRendererProps = require(BuildExperience.utils.getMarkdownRendererProps)
require(BuildExperience.Chat.chatTypes)

local MarkdownViewer = Markdown.Components.MarkdownViewer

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

local function getBodyText(body: string?, answers)
	if answers == nil or #answers == 0 then
		return body
	end

	local v = {}

	if body ~= nil then
		table.insert(v, escapeRichText(body))
	end

	for _, item in answers do
		local v2 = { `<b>{escapeRichText(item.question)}</b>` }

		for _, answer in item.answers do
			table.insert(v2, `<font transparency="0.3">{escapeRichText(answer)}</font>`)
		end

		table.insert(v, table.concat(v2, "\n"))
	end

	return table.concat(v, "\n\n")
end

local function StepActivityRow(props)
	local v = Foundation.Hooks.useTokens()
	local groupTransparency = React.useBinding(0)
	local size_500 = v.Size.Size_500
	local body = props.body
	local answers = props.answers
	local richText

	if answers == nil then
		richText = false
	else
		richText = #answers > 0
	end

	local bodyText = getBodyText(body, answers)
	local markdown = props.markdown
	local v2 = bodyText ~= nil or markdown ~= nil
	local markdownRendererProps = React.useMemo(function()
		return getMarkdownRendererProps(v, v.Color.Content.Muted)
	end, { v })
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

	if FFlagBuildExperienceTurnWorkTelemetry then
		local v5 = isExpanded and v2
		local ref2 = React.useRef(index)
		ref2.current = index
		React.useEffect(function()
			if v4 == nil or not v5 then
				return nil
			end

			local current = ref2.current
			local stepSpan = v4.openStepSpan(current)
			return function()
				v4.closeStepSpan(stepSpan)
			end
		end, { v4, v5 })
	end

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

	local body2

	if FFlagBuildExperienceStepTextAnimation or isExpanded and (bodyText ~= nil or markdown ~= nil) then
		local createElement = React.createElement

		local createElement2 = React.createElement
		local v7 = { LayoutOrder = 1, Size = UDim2.fromOffset(size_500, 0), tag = "self-stretch" }
		local rail

		if not (props.isLast == true and not richText) then
			rail = React.createElement(View, {
				AnchorPoint = Vector2.new(0.5, 0),
				Position = UDim2.fromScale(0.5, 0),
				Size = UDim2.new(0, 1, 1, 0),
				testId = "StepActivityRow.Rail",
				tag = "bg-shift-200"
			})
		end

		local children = {
			Gutter = createElement2(View, v7, { Rail = rail }),
			Content = 0
		}

		local createElement3 = React.createElement
		local text2

		if bodyText ~= nil then
			text2 = React.createElement(Text, {
				LayoutOrder = 1,
				RichText = richText,
				Text = bodyText,
				testId = "StepActivityRow.Body",
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted"
			})
		end

		local markdown2

		if markdown ~= nil then
			markdown2 = React.createElement(MarkdownViewer, {
				Markdown = markdown,
				WrapperProps = {
					LayoutOrder = 2,
					tag = "col size-full-0 auto-y text-body-small content-muted",
					testId = "StepActivityRow.Markdown"
				},
				MarkdownRendererProps = markdownRendererProps
			})
		end

		children.Content = createElement3(View, {
			LayoutOrder = 2,
			tag = "col gap-small fill auto-y"
		}, {
			Text = text2,
			Markdown = markdown2
		})
		body2 = createElement(
			View,
			{ LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y padding-y-xxsmall" },
			children
		)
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
	local check

	if not (props.isRunning == true or props.isFailed == true) then
		check = React.createElement(Icon, {
			name = IconName.Check,
			size = IconSize.Medium,
			style = v.Color.Content.Default,
			testId = "StepActivityRow.Check"
		})
	end

	local failed

	if not (props.isRunning == true or props.isFailed ~= true) then
		failed = React.createElement(Icon, {
			name = IconName.X,
			size = IconSize.Medium,
			style = v.Color.Content.Default,
			testId = "StepActivityRow.Failed"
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
		Marker = createElement3(View, v9, { Check = check, Failed = failed, Spinner = spinner }),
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

	if FFlagBuildExperienceStepTextAnimation then
		body2 = React.createElement(HeightReveal, {
			LayoutOrder = 2,
			isOpen = isExpanded and v2
		}, { Body = body2 })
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
