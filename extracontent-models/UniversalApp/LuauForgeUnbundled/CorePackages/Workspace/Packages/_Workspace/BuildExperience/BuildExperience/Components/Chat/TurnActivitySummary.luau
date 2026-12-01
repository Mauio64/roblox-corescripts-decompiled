local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local localizationRoactContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").LocalizationRoactContext

local ChatScrollAnchorContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/ChatScrollAnchorContext")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local chatConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatConstants")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local activityLabelHelpers = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/activityLabelHelpers")

local FFlagBuildExperienceChatAccordionScrollAnchor = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatAccordionScrollAnchor")
local FFlagBuildExperiencePromptStallMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePromptStallMessage")

local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue
local useStallState = activityLabelHelpers.useStallState

local icon = Foundation.Icon
local scrollView = Foundation.ScrollView
local text = Foundation.Text
local view = Foundation.View

local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local v5 = {}

local function createThinkingGradient(object, p2)
	return React.createElement("UIGradient", {
		Enabled = p2,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.55),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 0.55)
		}),
		Offset = object:map(function(p3)
			return Vector2.new(
				p3 * chatConstants.THINKING_GRADIENT_ANIMATION_SPEED % chatConstants.THINKING_GRADIENT_OFFSET - chatConstants.THINKING_GRADIENT_OFFSET / 2,
				0
			)
		end)
	})
end

local function createActivityText(p2, p3)
	return React.createElement(text, {
		LayoutOrder = p3,
		Text = p2,
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted"
	})
end

local function createActivitySummaryActionText(p2, p3, p4, p5)
	return React.createElement(
		text,
		{
			LayoutOrder = p3,
			Text = p2,
			Size = UDim2.new(1, 0, 0, 0),
			tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-muted"
		},
		{ ThinkingGradient = createThinkingGradient(p4, p5) }
	)
end

local function getActivitySummaryActionText(p2, p3, p4, p5, object, state, object2, p6, p7)
	if p3 then
		return object:map(function(startedAt)
			if not state.isThinking then
				return p4
			end

			if state.startedAt == nil then
				state.startedAt = startedAt
			end

			local v6 = math.max(0, startedAt - state.startedAt)

			if FFlagBuildExperiencePromptStallMessage and p6 ~= nil and p7 ~= nil then
				local lastProgressAt = p6.lastProgressAt or startedAt
				p6.lastProgressAt = lastProgressAt

				if startedAt - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
					return p7
				end
			end

			local ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS = chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
			local v7 = p4

			if chatConstants.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= v6 then
				v7 = object2:Format(LocalizationStrings.CHAT_THINKING_SECONDS, {
					SECONDS = math.max(0, (math.floor(v6)))
				})
			end

			if math.floor(v6 / ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2 == 0 then
				return v7
			end

			return p5
		end)
	end

	return p2
end

local function TurnActivitySummary(props)
	local segment = props.segment
	local actionCount = segment.actionCount
	local v7 = {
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

	local v8 = if FFlagBuildExperiencePromptStallMessage then LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER else nil
	v7.assistantTakingLonger = v8

	v7.questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER
	v7.questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE
	v7.questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE
	v7.taskCount = actionCount ~= nil and actionCount > 1 and {
		LocalizationStrings.CHAT_TASKS_COMPLETED,
		NUM_COMPLETED_TASKS = actionCount
	} or nil

	v7.tool = LocalizationStrings.CHAT_TOOL
	local v9 = useLocalization(v7)

	local v10 = React.useContext(localizationRoactContext)
	local v11 = useReactiveValue(segment.label or "")

	local v12 = useReactiveValue(segment.activityItems or v5)

	local assistantLoading = v9.assistantLoading
	local assistantStillWorking = v9.assistantStillWorking
	local v13 = {
		[LocalizationStrings.CHAT_ASSIGNING_TASKS] = v9.assigningTasks,
		[LocalizationStrings.CHAT_ASSISTANT_LOADING] = assistantLoading,
		[LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = v9.questionComposerAnswer,
		[LocalizationStrings.CHAT_QUESTION_MULTIPLE] = v9.questionMultiple,
		[LocalizationStrings.CHAT_QUESTION_SINGLE] = v9.questionSingle
	}
	local v14

	if actionCount == nil or not (actionCount > 1) or segment.summaryToolActivity ~= nil then
		v14 = localizeActivityLabel(v11, segment.summaryToolActivity, v13, v9.tool, v10)
	else
		v14 = v9.taskCount
	end

	local function fn(p2, k)
		if p2.kind ~= "tool_call" then
			return nil
		end

		return createActivityText(localizeActivityLabel(LocalizationStrings.CHAT_TOOL, p2, v13, v9.tool, v10), k)
	end

	local v15 = useReactiveValue(segment.isLoading or false)
	local state, setState = React.useState(false)
	local v16, v17 = React.useBinding(0)
	local ref = React.useRef(nil)
	local ref2, v18

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		ref2 = React.useRef(nil)
		v18 = React.useContext(ChatScrollAnchorContext)
	else
		v18 = nil
		ref2 = nil
	end

	local ref3 = React.useRef({ isThinking = false, startedAt = nil })

	local v19 = Foundation.Hooks.useTokens()

	local v20 = v11 == chatConstants.ASSISTANT_LOADING_TEXT
	local current = ref3.current

	if current.isThinking ~= v20 then
		current.isThinking = v20
		current.startedAt = nil
	end

	local v21 = if FFlagBuildExperiencePromptStallMessage then useStallState(segment, v11, #v12) else nil

	local v22 = React.useCallback(function()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v18 ~= nil and ref2 ~= nil then
			v18(ref2.current)
		end

		setState(function(p2): boolean
			return not p2
		end)
	end, { v18 })

	local v23 = React.useCallback(function(state2)
		if state2 == nil then
			return
		end

		task.defer(function()
			if ref.current ~= state2 then
				return
			end

			local v24 = math.max(0, state2.AbsoluteCanvasSize.Y - state2.AbsoluteWindowSize.Y)
			state2.CanvasPosition = Vector2.new(0, v24)
		end)
	end, {})

	local v24 = React.useCallback(function(current2)
		ref.current = current2

		if current2 then
			v23(current2)
		end
	end, { v23 })

	local v25 = React.useCallback(function(p2)
		v17(p2.AbsoluteCanvasSize.Y)
		v23(p2)
	end, { v17, v23 })

	local v26 = React.useCallback(function(p2)
		v23(p2)
	end, { v23 })

	React.useEffect(function()
		v23(ref.current)
		return function() end
	end, { v23, v12 })

	local v27 = {}
	local count = 0

	for k, v28 in v12 do
		local v29 = fn(v28, k)

		if v29 == nil then
			continue
		end

		v27[`Tool{k}`] = v29
		count += 1
	end

	local v28 = next(v27) ~= nil
	local v29 = count > 1
	local v30

	if v15 then
		local createElement = React.createElement

		local clockBinding = props.clockBinding
		local assistantTakingLonger

		if FFlagBuildExperiencePromptStallMessage and segment.isWaitingForLocalTool ~= true then
			assistantTakingLonger = v9.assistantTakingLonger
		else
			assistantTakingLonger = nil
		end

		if v20 then
			v14 = clockBinding:map(function(startedAt)
				if not current.isThinking then
					return assistantLoading
				end

				if current.startedAt == nil then
					current.startedAt = startedAt
				end

				local v35 = math.max(0, startedAt - current.startedAt)

				if FFlagBuildExperiencePromptStallMessage and v21 ~= nil and assistantTakingLonger ~= nil then
					local lastProgressAt = v21.lastProgressAt or startedAt
					v21.lastProgressAt = lastProgressAt

					if startedAt - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
						return assistantTakingLonger
					end
				end

				local ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS = chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
				local v36 = assistantLoading

				if chatConstants.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= v35 then
					v36 = v10:Format(LocalizationStrings.CHAT_THINKING_SECONDS, {
						SECONDS = math.max(0, (math.floor(v35)))
					})
				end

				if math.floor(v35 / ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2 == 0 then
					return v36
				end

				return assistantStillWorking
			end)
		end

		v30 = createElement(view, {
			LayoutOrder = 2,
			tag = "col fill gap-xxsmall auto-y"
		}, {
			CurrentAction = createActivitySummaryActionText(
				v14,
				1,
				props.clockBinding,
				segment.isWaitingForLocalTool ~= true
			)
		})
	else
		v30 = React.createElement(text, {
			LayoutOrder = 2,
			Text = v14,
			tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
		})
	end

	local createElement = React.createElement
	local v32 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-xsmall size-full-0 auto-y",
		testId = "TurnActivitySummary"
	}

	local createElement2 = React.createElement
	local v35 = {
		LayoutOrder = 1,
		ref = ref2,
		onActivated = nil,
		stateLayer = 0,
		tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
		testId = "TurnActivitySummary.Summary"
	}

	if not v29 then
		v22 = nil
	end

	v35.onActivated = v22
	v35.stateLayer = { affordance = stateLayerAffordance.None }
	local v37

	if v29 then
		local createElement3 = React.createElement

		local v40 = if state then iconName.ChevronLargeDown else iconName.ChevronLargeRight
		v37 = createElement3(icon, {
			LayoutOrder = 1,
			name = v40,
			size = iconSize.XSmall,
			style = v19.Color.Content.Muted,
			testId = "TurnActivitySummary.Chevron"
		})
	end

	local v33 = {
		ActivitySummary = createElement2(view, v35, { Chevron = v37, Label = v30 }),
		ActivityHistory = 0
	}
	local v38

	if state and v28 and v29 then
		v38 = React.createElement(scrollView, {
			LayoutOrder = 2,
			Size = v16:map(function(value)
				return UDim2.new(1, 0, 0, (math.clamp(value, 24, 220)))
			end),
			scrollingFrameRef = v24,
			onAbsoluteCanvasSizeChanged = v25,
			onAbsoluteWindowSizeChanged = v26,
			tag = "size-full-0 clip",
			testId = "TurnActivitySummary.ActivityHistory",
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(1, 0, 0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y
			}
		}, {
			ActivityColumn = React.createElement(
				view,
				{ tag = "col gap-xsmall size-full-0 auto-y padding-left-large" },
				v27
			)
		})
	end

	v33.ActivityHistory = v38
	return createElement(view, v32, v33)
end

return TurnActivitySummary
