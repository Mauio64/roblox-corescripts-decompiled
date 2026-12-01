local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization")
local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Markdown")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")
local useLocalization = Localization.Hooks.useLocalization
local localizationRoactContext = Localization.LocalizationRoactContext
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")

local ChatPermissionsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/ChatPermissionsContext")
local ChatScrollAnchorContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/ChatScrollAnchorContext")
local FFlagBuildCheckGamePermissions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildCheckGamePermissions")
local ChatCardEmphasisPositionProvider = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatCardEmphasis/ChatCardEmphasisPositionProvider")
local FFlagBuildExperienceChatCardEmphasis = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatCardEmphasis")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local FFlagBuildExperienceAnswerForm = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAnswerForm")

local v5 = if FFlagBuildExperienceAnswerForm then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/AnswersCardContainer") else nil

local FFlagBuildExperienceStepList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceStepList")
local FFlagBuildExperienceTurnWorkTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceTurnWorkTelemetry")
local v6 = FFlagBuildExperienceStepList and FFlagBuildExperienceTurnWorkTelemetry

local v7 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnStepListContainer") else nil

local v8 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnWorkHeaderContainer") else nil

local v9 = if v6 then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnStepCounter") else nil
local v10 = if v6 then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useTurnWorkTelemetry") else nil
local TurnWorkTelemetryContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/TurnWorkTelemetryContext")
local stepSentences = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/stepSentences")
local turnProjection = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/turnProjection")

local FFlagBuildExperienceChatAccordionScrollAnchor = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatAccordionScrollAnchor")
local FFlagBuildExperienceManageDevProduct = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceManageDevProduct")
local FFlagBuildAgentAdCampaignCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAgentAdCampaignCard")

local FFlagBuildAgentAdCampaignRefreshEligibility = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAgentAdCampaignRefreshEligibility")
local FFlagBuildEventsUpdate1 = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildEventsUpdate1")

local FFlagBuildExperiencePlaytestCardPublishCta = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePlaytestCardPublishCta")
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
local reportTurnActivityGap = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/reportTurnActivityGap")
local getMarkdownRendererProps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getMarkdownRendererProps")
local AgentPlanCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/AgentPlanCard")

local v11 = if FFlagBuildExperienceManageDevProduct then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/AgentDevProductCard") else nil

local AnswerStack = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AnswerStack/AnswerStack")
local OptionSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AnswerStack/OptionSelector")
local AgentTurnFeedback = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/AgentTurnFeedback")
local ChatUserMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatUserMessage")
local PlaytestCompletedCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/PlaytestCompletedCard")

local v12 = if FFlagBuildExperiencePlaytestCardPublishCta then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useIsPlaceVersionLive") else nil

local v13 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/AdUpsellCard") else nil

local v14 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/AdCampaignIsActiveCard") else nil

local v15 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useAgentAdCampaignTurnCards") else nil

local TurnActivitySummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnActivitySummary")

local icon = Foundation.Icon
local text = Foundation.Text
local view = Foundation.View

local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local iconVariant = Foundation.Enums.IconVariant
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance
local markdownViewer = module3.Components.MarkdownViewer

local v16 = {}
local v17 = {}
local v18 = {
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onPlanAcceptedByToolCallId = {},
	onDevProductApprovedByToolCallId = {},
	onDevProductRejectedByToolCallId = {}
}

local function constantSource(): number
	return 0
end

local function useReactiveValue(callback)
	local v19 = React.useCallback(function(callback2)
		if typeof(callback) == "function" then
			return callback(callback2)
		end

		if typeof(callback2) == "function" then
			callback2(constantSource)
		end

		return callback
	end, { callback })

	return SignalsReact.useSignalState(v19)
end

local function useIsChatReadOnly(): boolean
	if not FFlagBuildCheckGamePermissions then
		return false
	end

	local v19 = React.useContext(ChatPermissionsContext)
	return v19 ~= nil and not v19.canEditOnBuild
end

local function hasSelectedOptions(value): boolean
	if typeof(value) == "string" then
		return true
	end

	if typeof(value) == "table" then
		return #value > 0
	end

	return false
end

local function AnswerStackSection(props)
	local v19 = useLocalization({
		customAnswer = LocalizationStrings.ANSWER_STACK_CUSTOM_ANSWER,
		next = LocalizationStrings.ANSWER_STACK_NEXT,
		submit = LocalizationStrings.ANSWER_STACK_SUBMIT
	})
	local v20

	if FFlagBuildCheckGamePermissions then
		local v21 = React.useContext(ChatPermissionsContext)
		v20 = not (v21 == nil) and not v21.canEditOnBuild
	else
		v20 = false
	end

	local prompt = props.prompt
	local question = prompt.question
	local customResponseText = prompt.customResponseText
	local v21 = props.isActive == true and not v20
	local onAnswerSelected = if not v20 then props.onAnswerSelected else nil
	local v22 = question.responseType == "multi_select"
	local v23 = if prompt.isLastQuestion == false then v19.next else v19.submit
	local createElement = React.createElement
	local v25 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-medium size-full-0 auto-y",
		testId = `ChatTurnBlock.AnswerStack.{question.id}`
	}
	local v26 = {
		Question = React.createElement(text, {
			LayoutOrder = 1,
			Text = question.question,
			tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis"
		}),
		Answers = 0
	}
	local v27

	if customResponseText == nil then
		if #question.options > 0 then
			local createElement2 = React.createElement
			local v29 = {
				LayoutOrder = 2,
				options = question.options,
				selectedOptionId = prompt.selectedOptionId,
				selectionMode = v22 and "multi" or "single",
				confirmLabel = v23,
				isConfirmDisabled = 0,
				onConfirm = 0,
				testId = 0,
				onOptionSelected = 0
			}

			local selectedOptionId = prompt.selectedOptionId
			local v30

			if typeof(selectedOptionId) == "string" then
				v30 = true
			else
				v30 = typeof(selectedOptionId) == "table" and #selectedOptionId > 0
			end

			v29.isConfirmDisabled = not v30
			local v31 = if v22 and v21 then props.onAnswerConfirmed else nil
			v29.onConfirm = v31
			v29.testId = `AnswerStack.{question.id}`
			function v29.onOptionSelected(p2)
				if onAnswerSelected == nil then
					return
				end

				if v22 then
					if v21 then
						onAnswerSelected(question, p2)
					end
				elseif prompt.selectedOptionId == nil then
					onAnswerSelected(question, p2)
				end
			end

			v27 = createElement2(AnswerStack, v29)
		end
	else
		v27 = React.createElement(OptionSelector, {
			LayoutOrder = 2,
			title = v19.customAnswer,
			description = customResponseText,
			isSelected = true,
			testId = `AnswerStack.{question.id}.CustomAnswer`,
			onActivated = function() end
		})
	end

	v26.Answers = v27
	return createElement(view, v25, v26)
end

local function PlanProposalSection(props)
	local v19

	if FFlagBuildCheckGamePermissions then
		local v20 = React.useContext(ChatPermissionsContext)
		v19 = not (v20 == nil) and not v20.canEditOnBuild
	else
		v19 = false
	end

	local planProposal = props.planProposal
	local v20 = not (planProposal.isAccepted == true) and planProposal.feedbackText == nil
	local element = React.createElement(AgentPlanCard, {
		layoutOrder = 1,
		title = planProposal.title,
		textContent = planProposal.textContent,
		summary = planProposal.summary,
		onBuild = props.onPlanAccepted or function() end,
		isBuildDisabled = not v20 or v19,
		testId = "ChatTurnBlock.PlanProposal"
	})

	if planProposal.feedbackText == nil then
		return React.createElement(
			view,
			{
				LayoutOrder = props.LayoutOrder,
				tag = "col gap-medium size-full-0 auto-y"
			},
			{ Plan = element }
		)
	end

	return React.createElement(
		view,
		{ LayoutOrder = props.LayoutOrder, tag = "col gap-medium size-full-0 auto-y" },
		{
			Plan = element,
			Feedback = React.createElement(ChatUserMessage, {
				LayoutOrder = 2,
				message = { kind = "user_message", text = planProposal.feedbackText }
			})
		}
	)
end

local function AgentMessageSegment(props)
	local v19 = useReactiveValue(props.segment.text)

	local v20 = useLocalization({
		assistantResponseFailed = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED,
		assistantStopped = LocalizationStrings.CHAT_ASSISTANT_STOPPED
	})

	local v21 = React.useContext(localizationRoactContext)

	if v19 == LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED then
		v19 = v20.assistantResponseFailed
	elseif v19 == LocalizationStrings.CHAT_ASSISTANT_STOPPED then
		v19 = v20.assistantStopped
	end

	if props.segment.errorCode ~= nil then
		v19 = v21:Format(LocalizationStrings.CHAT_ERROR_CODE_TEXT, {
			ERROR_CODE = props.segment.errorCode,
			ERROR_TEXT = v19
		})
	end

	local v22 = Foundation.Hooks.useTokens()
	local v23 = React.useMemo(function()
		return getMarkdownRendererProps(v22, props.markdownTextStyle)
	end, { v22, props.markdownTextStyle })

	if v19 == "" then
		return nil
	end

	if props.segment.isError then
		return React.createElement(
			view,
			{
				LayoutOrder = props.LayoutOrder,
				tag = "row align-y-center gap-xsmall size-full-0 auto-y",
				testId = "ChatTurnBlock.ErrorMessage"
			},
			{
				Icon = React.createElement(icon, {
					LayoutOrder = 1,
					name = iconName.CircleX,
					variant = iconVariant.Filled,
					size = iconSize.Small,
					style = v22.Color.System.Alert,
					testId = "ChatTurnBlock.ErrorMessage.Icon"
				}),
				Text = React.createElement(text, {
					LayoutOrder = 2,
					Text = v19,
					tag = "fill text-body-medium text-wrap text-align-x-left content-emphasis"
				})
			}
		)
	end

	return React.createElement(markdownViewer, {
		Markdown = v19,
		WrapperProps = {
			LayoutOrder = props.LayoutOrder,
			tag = "size-full-0 auto-y text-body-medium content-emphasis"
		},
		MarkdownRendererProps = v23
	})
end

local function PlaytestCardSection(props)
	local v20 = if props.onPublish ~= nil then props.placeId else nil
	local v21 = v12(v20, props.publishedVersionNumber)
	return React.createElement(PlaytestCompletedCard, {
		LayoutOrder = props.LayoutOrder,
		onPlaytest = props.onPlaytest,
		onPublish = props.onPublish,
		isPublishDisabled = v21 or props.isPublishDisabled == true,
		isPlaytestDisabled = props.isPlaytestDisabled,
		isLoading = props.isLoading
	})
end

local function DevProductProposalSection(props)
	local v19

	if FFlagBuildCheckGamePermissions then
		local v20 = React.useContext(ChatPermissionsContext)
		v19 = not (v20 == nil) and not v20.canEditOnBuild
	else
		v19 = false
	end

	local devProductProposal = props.devProductProposal
	local v20 = not (devProductProposal.isApproved == true) and devProductProposal.isRejected ~= true
	return React.createElement(
		view,
		{ LayoutOrder = props.LayoutOrder, tag = "col gap-medium size-full-0 auto-y" },
		{
			DevProduct = React.createElement(v11, {
				layoutOrder = 1,
				action = devProductProposal.action,
				name = devProductProposal.name,
				description = devProductProposal.description,
				priceInRobux = devProductProposal.priceInRobux,
				productId = devProductProposal.productId,
				imageAssetId = devProductProposal.imageAssetId,
				productType = devProductProposal.productType,
				itemKind = devProductProposal.itemKind,
				itemId = devProductProposal.itemId,
				cancelRenewals = devProductProposal.cancelRenewals,
				onApprove = props.onApprove or function() end,
				onReject = props.onReject or function() end,
				isActionDisabled = not v20,
				isReadOnly = v19,
				isPending = devProductProposal.isPending,
				hasError = devProductProposal.hasError,
				errorCause = devProductProposal.errorCause,
				canRetry = devProductProposal.canRetry,
				testId = "ChatTurnBlock.DevProductProposal"
			})
		}
	)
end

local function renderClientToolSegment(props, p2, props2)
	if FFlagBuildExperienceAnswerForm and props.answeredPrompts ~= nil then
		return React.createElement(v5, {
			LayoutOrder = p2,
			prompts = props.answeredPrompts
		})
	end

	if FFlagBuildExperienceAnswerForm and props.answerStackPrompt ~= nil then
		return nil
	end

	if props.answerStackPrompt == nil then
		if props.planProposal == nil then
			if not FFlagBuildExperienceManageDevProduct or props.devProductProposal == nil then
				return nil
			end

			local createElement = React.createElement
			local v20 = {
				LayoutOrder = p2,
				devProductProposal = props.devProductProposal,
				onApprove = 0,
				onReject = 0
			}
			local v21 = if props.isActive then props2.onDevProductApprovedByToolCallId[props.toolCallId] else nil
			v20.onApprove = v21

			local v22 = if props.isActive then props2.onDevProductRejectedByToolCallId[props.toolCallId] else nil
			v20.onReject = v22
			return createElement(DevProductProposalSection, v20)
		else
			local createElement = React.createElement
			local v20 = {
				LayoutOrder = p2,
				planProposal = props.planProposal,
				onPlanAccepted = 0
			}
			local v21 = if props.isActive then props2.onPlanAcceptedByToolCallId[props.toolCallId] else nil
			v20.onPlanAccepted = v21
			return createElement(PlanProposalSection, v20)
		end
	else
		local createElement = React.createElement
		local v20 = {
			LayoutOrder = p2,
			prompt = props.answerStackPrompt,
			isActive = props.isActive,
			onAnswerSelected = 0,
			onAnswerConfirmed = 0
		}
		local v21 = if props.isActive then props2.onAnswerSelectedByToolCallId[props.toolCallId] else nil
		v20.onAnswerSelected = v21

		local v22 = if props.isActive then props2.onAnswerConfirmedByToolCallId[props.toolCallId] else nil
		v20.onAnswerConfirmed = v22
		return createElement(AnswerStackSection, v20)
	end
end

local function renderWorkSegment(p2, p3, p4, clockBinding, localToolActions, props)
	if p2.kind == "agent_message" then
		return React.createElement(AgentMessageSegment, {
			LayoutOrder = p3,
			segment = p2,
			markdownTextStyle = p4
		})
	end

	if p2.kind == "activity_summary" then
		if not FFlagBuildExperienceStepList then
			return React.createElement(TurnActivitySummary, {
				LayoutOrder = p3,
				segment = p2,
				clockBinding = clockBinding
			})
		end

		local createElement = React.createElement

		local v21 = if props ~= nil then props.startIndex else nil
		local v20 = {
			LayoutOrder = p3,
			segment = p2,
			startIndex = v21,
			isLastList = props == nil or props.isLastList,
			onRowCount = 0,
			openRows = 0,
			onToggleRow = 0
		}
		local v22 = if props ~= nil then props.onRowCount else nil
		v20.onRowCount = v22
		local v23 = if props ~= nil then props.openRows else nil
		v20.openRows = v23
		local v24 = if props ~= nil then props.onToggleRow else nil
		v20.onToggleRow = v24
		return createElement(v7, v20)
	elseif p2.kind == "client_tool" then
		return renderClientToolSegment(p2, p3, localToolActions)
	else
		return nil
	end
end

local function renderStepCounters(items)
	local children = {}

	for k, item in items do
		if item.kind == "activity_summary" then
			children[item.key] = React.createElement(v9, { segment = item })
		end
	end

	return React.createElement(React.Fragment, nil, children)
end

local function useStepListState(items)
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState({})
	local state4, setState4 = React.useState({})
	local v19 = React.useCallback(function(p2)
		setState4(function(p3)
			local clone = table.clone(p3)
			clone[p2] = p3[p2] ~= true
			return clone
		end)
	end, {})
	local v20 = React.useCallback(function(p2, p3)
		setState3(function(p4)
			if p4[p2] == p3 then
				return p4
			end

			local clone = table.clone(p4)
			clone[p2] = p3
			return clone
		end)
	end, {})
	local count = 0
	local v21 = false
	local v22 = {}
	local total = 0
	local v23 = nil
	local v24 = 0
	local key = nil

	for k, item in items do
		if item.kind == "agent_message" then
			count += 1
		elseif item.kind == "activity_summary" then
			v21 = v21 or item.summaryKind == "completed"
			v22[item.key] = total
			local v25 = state3[item.key] or 0

			if v25 > 0 then
				total += v25
				key = item.key
			end

			v24 = count
			v23 = item
		end
	end

	local v26 = if v23 == nil then v17 else v23.activityItems
	local v27 = useReactiveValue(v26)
	local v28 = v21 or stepSentences.hasSteps(v27)
	React.useLayoutEffect(function(): nil
		if v28 then
			setState2(true)
		end

		return nil
	end, { v28 })
	local v29 = state2 or v6 and v28

	if state ~= nil then
		v29 = state
	end

	return {
		headerSegment = v23,
		agentMessagesBeforeHeader = v24,
		userChoice = state,
		setUserChoice = setState,
		isExpanded = v29,
		onRowCount = v20,
		startIndexByKey = v22,
		lastListKey = key,
		openRows = state4,
		onToggleRow = v19
	}
end

local function TurnWorkSegment(props)
	local v19 = useReactiveValue(props.segment.label or "")
	local workedDurationSeconds = props.segment.workedDurationSeconds
	local v20

	if workedDurationSeconds ~= nil then
		v20 = math.max(0, (math.floor(workedDurationSeconds + 0.5)))
	end

	local actionCount = props.segment.actionCount or 0
	local v23

	if v20 == nil or not (v20 < 60) then
		if v20 == nil then
			if actionCount == 1 then
				v23 = LocalizationStrings.CHAT_ONE_TASK_COMPLETED
			else
				v23 = actionCount > 1 and {
					LocalizationStrings.CHAT_TASKS_COMPLETED,
					NUM_COMPLETED_TASKS = actionCount
				} or nil
			end
		else
			v23 = {
				LocalizationStrings.CHAT_WORKED_MINUTES_SECONDS,
				MINUTES = math.floor(v20 / 60),
				REM_SECONDS = v20 % 60
			}
		end
	else
		v23 = {
			LocalizationStrings.CHAT_WORKED_SECONDS,
			SECONDS = v20
		}
	end

	local v24 = useLocalization({
		summary = v23,
		turnActivity = LocalizationStrings.CHAT_TURN_ACTIVITY
	})

	if v20 == nil and not (actionCount > 0) then
		if v19 == LocalizationStrings.CHAT_TURN_ACTIVITY then
			v19 = v24.turnActivity
		end
	else
		v19 = v24.summary
	end

	local v25 = useReactiveValue(props.segment.segments)
	local state, setState = React.useState(false)
	local ref, v26

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		ref = React.useRef(nil)
		v26 = React.useContext(ChatScrollAnchorContext)
	else
		v26 = nil
		ref = nil
	end

	local v27 = Foundation.Hooks.useTokens()

	local v28 = if FFlagBuildExperienceStepList then useStepListState(v25) else nil
	local headerSegment = if v28 ~= nil then v28.headerSegment else nil
	local v29

	if v28 == nil or headerSegment == nil then
		v29 = false
	else
		v29 = not v28.isExpanded and (props.isDone or v28.userChoice ~= nil)
	end

	local v30 = not v29
	local v31 = props.isDone and not FFlagBuildExperienceStepList
	local v32 = not props.isDone or state or FFlagBuildExperienceStepList

	local v33 = if v6 then React.useContext(TurnWorkTelemetryContext) else nil
	local setUserChoice = if v28 ~= nil then v28.setUserChoice else nil
	local useCallback = React.useCallback
	local function fn()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v26 ~= nil and ref ~= nil then
			v26(ref.current)
		end

		if setUserChoice == nil then
			setState(function(p2): boolean
				return not p2
			end)

			return
		end

		if v33 ~= nil then
			v33.recordHeaderToggle(not v30)
		end

		setUserChoice(not v30)
	end

	local v36 = if FFlagBuildExperienceStepList then v30 else nil
	local v38 = useCallback(fn, {
		v26,
		setUserChoice,
		v36,
		if v6 then v33 else nil
	})

	if v6 then
		React.useEffect(function(): nil
			if v33 == nil then
				return nil
			end

			v33.setHeaderExpanded(headerSegment ~= nil and v30)

			return nil
		end, { v33, headerSegment ~= nil, v30 })
	end

	local v39 = {}

	if v32 then
		local v40 = 1

		for k, v41 in v25 do
			if not (not v29 or v41.kind == "client_tool" and v41.isActive) then
				continue
			end

			local v42 = renderWorkSegment(
				v41,
				v40,
				props.markdownTextStyle,
				props.clockBinding,
				props.localToolActions,
				v28 ~= nil and {
					startIndex = v28.startIndexByKey[v41.key] or 0,
					isLastList = v41.key == v28.lastListKey,
					onRowCount = v28.onRowCount,
					openRows = v28.openRows,
					onToggleRow = v28.onToggleRow
				} or nil
			)

			if v42 == nil then
				continue
			end

			if FFlagBuildExperienceChatCardEmphasis then
				v42 = React.createElement(ChatCardEmphasisPositionProvider, { childOrder = v40 }, v42)
			end

			v39[v41.key] = v42
			v40 += 1
		end
	end

	local createElement = React.createElement
	local v41 = {
		LayoutOrder = props.LayoutOrder,
		tag = FFlagBuildExperienceStepList and "col gap-small size-full-0 auto-y" or "col gap-medium size-full-0 auto-y",
		testId = "ChatTurnBlock.TurnWork"
	}
	local v43

	if v31 then
		local createElement2 = React.createElement
		local v45 = {
			LayoutOrder = 1,
			ref = ref,
			onActivated = v38,
			stateLayer = { affordance = stateLayerAffordance.None },
			tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
			testId = "ChatTurnBlock.TurnWork.Summary"
		}

		local createElement3 = React.createElement

		local v48 = if state then iconName.ChevronLargeDown else iconName.ChevronLargeRight
		v43 = createElement2(view, v45, {
			Chevron = createElement3(icon, {
				LayoutOrder = 1,
				name = v48,
				size = iconSize.XSmall,
				style = v27.Color.Content.Muted
			}),
			Label = React.createElement(text, {
				LayoutOrder = 2,
				Text = v19,
				tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
			})
		})
	end

	local v44 = if headerSegment ~= nil then React.createElement(v8, {
		LayoutOrder = 1,
		segment = headerSegment,
		isDone = props.isDone,
		doneText = v19,
		agentMessageCount = v28 == nil and 0 or v28.agentMessagesBeforeHeader,
		isExpanded = v30,
		onActivated = v38,
		summaryRef = ref,
		clockBinding = props.clockBinding
	}) else nil

	local v45 = if v32 and (not v29 or next(v39) ~= nil) then React.createElement(view, {
		LayoutOrder = (v31 or headerSegment ~= nil) and 2 or 1,
		tag = {
			["col gap-xlarge size-full-0 auto-y padding-left-large"] = v31,
			["col gap-xlarge size-full-0 auto-y"] = not v31
		},
		testId = "ChatTurnBlock.TurnWork.Content"
	}, v39) else nil

	local v46 = if v33 ~= nil then renderStepCounters(v25) else nil
	return createElement(view, v41, {
		Summary = v43,
		Header = v44,
		Work = v45,
		StepCounters = v46
	})
end

local function ChatTurnBlock(props)
	local turn = props.turn
	local turnState = turn.turnState
	local turnKey = turn.turnKey
	local startSequenceId = turn.startSequenceId
	local endSequenceId = turn.endSequenceId
	local optimisticLocalTools = turn.optimisticLocalTools
	local setupErrorText = turn.setupErrorText
	local universeId = turn.universeId
	local sessionId = turn.sessionId
	local isDone = turn.isDone
	local isLatestPublishTurn = turn.isLatestPublishTurn

	local v19 = React.useMemo(function()
		if turnState ~= nil then
			return turnProjection.projectActiveTurnSegments(turnState, {
				turnKey = turnKey,
				universeId = universeId,
				sessionId = sessionId,
				startSequenceId = startSequenceId,
				endSequenceId = endSequenceId,
				optimisticLocalTools = optimisticLocalTools,
				showPlaytestCta = isLatestPublishTurn
			})
		end

		if setupErrorText == nil then
			return turnProjection.projectLoadingTurnSegments({ turnKey = turnKey })
		end

		return turnProjection.projectSetupErrorSegments(setupErrorText, { turnKey = turnKey })
	end, {
		turnState,
		turnKey,
		startSequenceId,
		endSequenceId,
		optimisticLocalTools,
		setupErrorText,
		universeId,
		sessionId,
		isLatestPublishTurn
	})

	local ref = React.useRef(nil)

	React.useEffect(function()
		if isDone then
			ref.current = nil
			return
		end

		local now = os.clock()
		local v20 = ref.current == nil
		local v21 = ref.current == nil and 0 or (now - ref.current) * 1000
		reportTurnActivityGap.log(v21, v20, universeId)
		ref.current = now
	end, { isDone, v19, universeId })

	local v20 = useReactiveValue(turn.turnFeedbackIds or v16)

	local v21 = not FFlagBuildAgentAdCampaignCard and {} or v15({
		segments = v19,
		sessionId = sessionId,
		universeId = universeId,
		isPageVisible = props.isPageVisible,
		scrollingFrameRef = props.scrollingFrameRef,
		getCardState = props.getAgentAdCampaignCardState,
		isCreateDisabled = props.isAgentAdCampaignCreateDisabled,
		onOfferSelected = props.onAgentAdCampaignOfferSelected
	})
	local localToolActions = props.localToolActions or v18
	local emphasis = Foundation.Hooks.useTokens().Color.Content.Emphasis

	local v22 = if turnState ~= nil then turnProjection.getFinalAssistantMessageText(turnState) else nil

	local v23 = if FFlagBuildCheckGamePermissions then React.useContext(ChatPermissionsContext) else nil
	local v24 = not (v23 == nil) and not v23.canEdit
	local v25 = not (v23 == nil) and not v23.canPublish

	local onPlaytest = props.onPlaytest
	local v26 = React.useCallback(function()
		sendBuildExperienceEvent(
			"PLAYTEST_CLICK",
			{
				universeId = v20.universeId,
				placeId = v20.placeId,
				conversationId = v20.sessionId,
				messageId = v20.sequenceId
			},
			FFlagBuildEventsUpdate1 and { context = "chat_widget" } or nil
		)

		if onPlaytest ~= nil then
			onPlaytest()
		end
	end, { onPlaytest, v20 })

	local ref2 = React.useRef(false)
	React.useEffect(function()
		if ref2.current or onPlaytest == nil then
			return
		end

		local v27 = false

		for k, v29 in v19 do
			if v29.kind == "playtest_cta" then
				v27 = true
				break
			end
		end

		if not v27 then
			return
		end

		ref2.current = true
		sendBuildExperienceEvent("PLAYTEST_IMPRESSION", {
			universeId = v20.universeId,
			placeId = v20.placeId,
			conversationId = v20.sessionId,
			messageId = v20.sequenceId
		})
	end, { v19, onPlaytest, v20 })

	local v27 = nil

	if v6 and turnState ~= nil then
		v27 = (turnState.status == "failed" or turnState.stopReason == "error") and "failed"
			or (turnState.status == "cancelled" or turnState.stopReason == "cancelled") and "stopped"
			or v27
	end

	local v28

	if v6 then
		local v30 = not (turnState == nil) and not isDone
		v28 = v10(isDone, v30, {
			universeId = v20.universeId,
			placeId = v20.placeId,
			conversationId = v20.sessionId,
			messageId = v20.sequenceId,
			turnId = v20.turnId
		}, v27)
	else
		v28 = nil
	end

	if v6 then
		local v29 = false

		for k, v30 in v19 do
			if v30.kind == "turn_work" then
				v29 = true
			end
		end

		React.useLayoutEffect(function(): nil
			if v28 ~= nil and not v29 then
				v28.setHeaderExpanded(false)
			end

			return nil
		end, { v28, v29 })
	end

	local v29 = 1
	local v30 = {}

	for k, v31 in v19 do
		local v32 = nil

		if v31.kind == "agent_message" or v31.kind == "activity_summary" or v31.kind == "client_tool" then
			v32 = renderWorkSegment(v31, v29, emphasis, props.clockBinding, localToolActions)
		elseif v31.kind == "turn_work" then
			v32 = React.createElement(TurnWorkSegment, {
				LayoutOrder = v29,
				segment = v31,
				isDone = isDone,
				markdownTextStyle = emphasis,
				clockBinding = props.clockBinding,
				localToolActions = localToolActions
			})
		elseif v31.kind == "playtest_cta" and onPlaytest ~= nil then
			if FFlagBuildExperiencePlaytestCardPublishCta then
				v32 = React.createElement(PlaytestCardSection, {
					LayoutOrder = v29,
					onPlaytest = v26,
					onPublish = props.onPublish,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = v24,
					isPublishDisabled = v25,
					placeId = v20.placeId,
					publishedVersionNumber = v20.publishedVersionNumber
				})
			else
				v32 = React.createElement(PlaytestCompletedCard, {
					LayoutOrder = v29,
					onPlaytest = v26,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = v24
				})
			end
		elseif v31.kind == "agent_ad_campaign_card" and FFlagBuildAgentAdCampaignCard then
			local v33 = v21[v31.toolCallId]
			local state = v33.state

			local v34 = if not (FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.campaignId == nil) then state else nil

			if v34 == nil then
				if v31.offers ~= nil and not v33.isPending then
					local createElement = React.createElement
					local v36 = {
						LayoutOrder = v29,
						freePromotionsRemaining = v31.availableCreditsSnapshot,
						isCreatePending = 0,
						eligibilityError = 0,
						fundingType = 0,
						containerRef = 0,
						isCreateDisabled = 0,
						onCreate = 0
					}

					local v37 = if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil then state.eligibilityStatus == "loading" else nil
					v36.isCreatePending = v37

					local v38 = if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.eligibilityStatus ~= "loading" then state.eligibilityStatus else nil
					v36.eligibilityError = v38

					v36.fundingType = v33.fundingType
					v36.containerRef = v33.cardRef
					v36.isCreateDisabled = v33.isCreateDisabled
					v36.onCreate = v33.onCreate
					v32 = createElement(v13, v36)
				end
			else
				local v35 = FFlagBuildExperienceAdsAndRobuxTelemetry and {
					context = "agent_card",
					toolCallId = v31.toolCallId,
					state = v34.variant or "active"
				} or nil

				v32 = React.createElement(v14, {
					LayoutOrder = v29,
					variant = v34.variant,
					campaignStartDate = v34.campaignStartDate,
					campaignEndDate = v34.campaignEndDate,
					isDisabled = props.onAgentAdCampaignActive == nil,
					onActivated = function()
						if FFlagBuildExperienceAdsAndRobuxTelemetry and v35 ~= nil then
							sendBuildExperienceEvent(
								"AD_CAMPAIGN_VIEW_CLICK",
								{ universeId = universeId, conversationId = sessionId },
								v35
							)
						end

						if props.onAgentAdCampaignActive ~= nil then
							props.onAgentAdCampaignActive()
						end
					end
				})
			end
		end

		if v32 == nil then
			continue
		end

		if FFlagBuildExperienceChatCardEmphasis then
			v32 = React.createElement(ChatCardEmphasisPositionProvider, {
				messageOrder = props.LayoutOrder or 0,
				segmentOrder = v29
			}, v32)
		end

		v30[v31.key] = v32
		v29 += 1
	end

	local createElement = React.createElement
	local v32 = {
		LayoutOrder = props.LayoutOrder,
		tag = "row gap-small size-full-0 auto-y"
	}

	local createElement2 = React.createElement

	local v36 = {
		Content = React.createElement(
			view,
			{
				LayoutOrder = 1,
				tag = "col gap-xlarge size-full-0 auto-y",
				testId = "ChatTurnBlock.Message.Content"
			},
			v30
		),
		Feedback = 0
	}

	local v37 = if isDone then React.createElement(AgentTurnFeedback, {
		LayoutOrder = 2,
		messageText = v22,
		turnFeedbackIds = v20,
		testId = "ChatTurnBlock.UserFeedback"
	}) else nil
	v36.Feedback = v37
	local element = createElement(view, v32, {
		Message = createElement2(
			view,
			{
				LayoutOrder = 1,
				tag = "col gap-xsmall size-full-0 auto-y",
				testId = "ChatTurnBlock.Message"
			},
			v36
		)
	})

	if v28 == nil or turnState == nil then
		return element
	end

	return React.createElement(TurnWorkTelemetryContext.Provider, { value = v28 }, element)
end

return React.memo(ChatTurnBlock)
