local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Localization2 = require(parent.Localization)
local LocalizationRoactContext = Localization2.LocalizationRoactContext

local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
require(BuildExperience.Chat.chatTypes)
local chatConstants = require(BuildExperience.Chat.chatConstants)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)

local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue
local useStallState = activityLabelHelpers.useStallState

local Icon = Foundation.Icon
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local v = {}

local function createThinkingGradient(object, enabled: boolean)
	return React.createElement("UIGradient", {
		Enabled = enabled,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.55),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 0.55)
		}),
		Offset = object:map(function(p: number)
			return Vector2.new(
				p * chatConstants.THINKING_GRADIENT_ANIMATION_SPEED % chatConstants.THINKING_GRADIENT_OFFSET - chatConstants.THINKING_GRADIENT_OFFSET / 2,
				0
			)
		end)
	})
end

local function createActivityText(text: string, layoutOrder: number)
	return React.createElement(Text, {
		LayoutOrder = layoutOrder,
		Text = text,
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted"
	})
end

local function createActivitySummaryActionText(text, layoutOrder: number, clockBinding, enabled: boolean)
	return React.createElement(
		Text,
		{
			LayoutOrder = layoutOrder,
			Text = text,
			Size = UDim2.new(1, 0, 0, 0),
			tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-muted"
		},
		{
			ThinkingGradient = createThinkingGradient(clockBinding, enabled)
		}
	)
end

local function getActivitySummaryActionText(p: string, flag: boolean, assistantLoading: string, assistantStillWorking: string, clockBinding, current, object, p2, p3: string?) -- 1 equivalent call inferred from this helper
	if flag then
		return clockBinding:map(function(startedAt: number)
			if not current.isThinking then
				return assistantLoading
			end

			if current.startedAt == nil then
				current.startedAt = startedAt
			end

			local v2 = math.max(0, startedAt - current.startedAt)

			if FFlagBuildExperiencePromptStallMessage and p2 ~= nil and p3 ~= nil then
				local lastProgressAt = p2.lastProgressAt or startedAt
				p2.lastProgressAt = lastProgressAt

				if startedAt - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
					return p3
				end
			end

			local ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS = chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
			local v3 = assistantLoading

			if chatConstants.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= v2 then
				v3 = object:Format(LocalizationStrings.CHAT_THINKING_SECONDS, {
					SECONDS = math.max(0, (math.floor(v2)))
				})
			end

			if math.floor(v2 / ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2 == 0 then
				return v3
			end

			return assistantStillWorking
		end)
	end

	return p
end

local function TurnActivitySummary(props)
	local segment = props.segment
	local actionCount = segment.actionCount
	local v2 = {
		assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
		assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
		assistantStillWorking = LocalizationStrings.CHAT_ASSISTANT_STILL_WORKING,
		assistantTakingLonger = 0,
		questionComposerAnswer = 0,
		questionMultiple = 0,
		questionSingle = 0,
		taskCount = 0,
		tool = 0
	}
	local assistantTakingLonger

	if FFlagBuildExperiencePromptStallMessage then
		assistantTakingLonger = LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER
	end

	v2.assistantTakingLonger = assistantTakingLonger

	v2.questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER
	v2.questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE
	v2.questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE
	v2.taskCount = actionCount ~= nil and actionCount > 1 and {
		LocalizationStrings.CHAT_TASKS_COMPLETED,
		NUM_COMPLETED_TASKS = actionCount
	} or nil

	v2.tool = LocalizationStrings.CHAT_TOOL
	local v3 = useLocalization(v2)

	local v4 = React.useContext(LocalizationRoactContext)
	local v5 = useReactiveValue(segment.label or "")

	local v6 = useReactiveValue(segment.activityItems or v)

	local assistantLoading = v3.assistantLoading
	local assistantStillWorking = v3.assistantStillWorking
	local v7 = {
		[LocalizationStrings.CHAT_ASSIGNING_TASKS] = v3.assigningTasks,
		[LocalizationStrings.CHAT_ASSISTANT_LOADING] = assistantLoading,
		[LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = v3.questionComposerAnswer,
		[LocalizationStrings.CHAT_QUESTION_MULTIPLE] = v3.questionMultiple,
		[LocalizationStrings.CHAT_QUESTION_SINGLE] = v3.questionSingle
	}
	local text

	if actionCount == nil or not (actionCount > 1) or segment.summaryToolActivity ~= nil then
		text = localizeActivityLabel(v5, segment.summaryToolActivity, v7, v3.tool, v4)
	else
		text = v3.taskCount
	end

	local function fn(p, k: number)
		if p.kind ~= "tool_call" then
			return nil
		end

		return createActivityText(localizeActivityLabel(LocalizationStrings.CHAT_TOOL, p, v7, v3.tool, v4), k)
	end

	local v8 = useReactiveValue(segment.isLoading or false)
	local state, setState = React.useState(false)
	local v9, v10 = React.useBinding(0)
	local ref = React.useRef(nil)
	local ref2, v11

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		ref2 = React.useRef(nil)
		v11 = React.useContext(ChatScrollAnchorContext)
	else
		v11 = nil
		ref2 = nil
	end

	local ref3 = React.useRef({ isThinking = false, startedAt = nil })

	local v12 = Foundation.Hooks.useTokens()

	local isThinking = v5 == chatConstants.ASSISTANT_LOADING_TEXT
	local current = ref3.current

	if current.isThinking ~= isThinking then
		current.isThinking = isThinking
		current.startedAt = nil
	end

	local v13

	if FFlagBuildExperiencePromptStallMessage then
		v13 = useStallState(segment, v5, #v6)
	end

	local onActivated = React.useCallback(function()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v11 ~= nil and ref2 ~= nil then
			v11(ref2.current)
		end

		setState(function(flag: boolean): boolean
			return not flag
		end)
	end, { v11 })

	local v14 = React.useCallback(function(state2)
		if state2 == nil then
			return
		end

		task.defer(function()
			if ref.current ~= state2 then
				return
			end

			local v14 = math.max(0, state2.AbsoluteCanvasSize.Y - state2.AbsoluteWindowSize.Y)
			state2.CanvasPosition = Vector2.new(0, v14)
		end)
	end, {})

	local scrollingFrameRef = React.useCallback(function(current2)
		ref.current = current2

		if current2 then
			v14(current2)
		end
	end, { v14 })

	local onAbsoluteCanvasSizeChanged = React.useCallback(function(p)
		v10(p.AbsoluteCanvasSize.Y)
		v14(p)
	end, { v10, v14 })

	local onAbsoluteWindowSizeChanged = React.useCallback(function(p)
		v14(p)
	end, { v14 })

	React.useEffect(function()
		v14(ref.current)
		return function() end
	end, { v14, v6 })

	local v15 = {}
	local count = 0

	for k, v16 in v6 do
		local v17 = fn(v16, k)

		if v17 == nil then
			continue
		end

		v15[`Tool{k}`] = v17
		count += 1
	end

	local v16 = next(v15) ~= nil
	local v17 = count > 1
	local label

	if v8 then
		local createElement = React.createElement

		local clockBinding = props.clockBinding
		local v18

		if FFlagBuildExperiencePromptStallMessage and segment.isWaitingForLocalTool ~= true then
			v18 = v3.assistantTakingLonger
		end

		text = getActivitySummaryActionText( -- inferred equivalent call
			text,
			isThinking,
			assistantLoading,
			assistantStillWorking,
			clockBinding,
			current,
			v4,
			v13,
			v18
		)
		label = createElement(View, { LayoutOrder = 2, tag = "col fill gap-xxsmall auto-y" }, {
			CurrentAction = createActivitySummaryActionText(
				text,
				1,
				props.clockBinding,
				segment.isWaitingForLocalTool ~= true
			)
		})
	else
		label = React.createElement(Text, {
			LayoutOrder = 2,
			Text = text,
			tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
		})
	end

	local createElement = React.createElement
	local v18 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-xsmall size-full-0 auto-y",
		testId = "TurnActivitySummary"
	}

	local createElement2 = React.createElement
	local v19 = {
		LayoutOrder = 1,
		ref = ref2,
		onActivated = nil,
		stateLayer = 0,
		tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
		testId = "TurnActivitySummary.Summary"
	}

	if not v17 then
		onActivated = nil
	end

	v19.onActivated = onActivated
	v19.stateLayer = { affordance = StateLayerAffordance.None }
	local chevron

	if v17 then
		local createElement3 = React.createElement
		local name

		if state then
			name = IconName.ChevronLargeDown
		else
			name = IconName.ChevronLargeRight
		end

		chevron = createElement3(Icon, {
			LayoutOrder = 1,
			name = name,
			size = IconSize.XSmall,
			style = v12.Color.Content.Muted,
			testId = "TurnActivitySummary.Chevron"
		})
	end

	local v20 = {
		ActivitySummary = createElement2(View, v19, { Chevron = chevron, Label = label }),
		ActivityHistory = 0
	}
	local activityHistory

	if state and v16 and v17 then
		activityHistory = React.createElement(ScrollView, {
			LayoutOrder = 2,
			Size = v9:map(function(value: number)
				return UDim2.new(1, 0, 0, (math.clamp(value, 24, 220)))
			end),
			scrollingFrameRef = scrollingFrameRef,
			onAbsoluteCanvasSizeChanged = onAbsoluteCanvasSizeChanged,
			onAbsoluteWindowSizeChanged = onAbsoluteWindowSizeChanged,
			tag = "size-full-0 clip",
			testId = "TurnActivitySummary.ActivityHistory",
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(1, 0, 0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y
			}
		}, {
			ActivityColumn = React.createElement(
				View,
				{ tag = "col gap-xsmall size-full-0 auto-y padding-left-large" },
				v15
			)
		})
	end

	v20.ActivityHistory = activityHistory
	return createElement(View, v18, v20)
end

return TurnActivitySummary
