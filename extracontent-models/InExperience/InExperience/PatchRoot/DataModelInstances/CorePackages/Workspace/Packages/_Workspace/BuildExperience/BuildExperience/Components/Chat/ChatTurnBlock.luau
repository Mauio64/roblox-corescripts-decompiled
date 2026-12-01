local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local Markdown = require(parent.Markdown)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationRoactContext = Localization.LocalizationRoactContext
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local ChatPermissionsContext = require(BuildExperience.Chat.ChatPermissionsContext)
local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local ChatCardEmphasisPositionProvider = require(script.Parent.ChatCardEmphasis.ChatCardEmphasisPositionProvider)
local FFlagBuildExperienceChatCardEmphasis = require(BuildExperience.Flags.FFlagBuildExperienceChatCardEmphasis)
require(BuildExperience.Chat.chatTypes)
local FFlagBuildExperienceAnswerForm = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local AnswersCardContainer

if FFlagBuildExperienceAnswerForm then
	AnswersCardContainer = require(script.Parent.AnswersCardContainer)
else
	AnswersCardContainer = nil
end

local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
local v = FFlagBuildExperienceStepList and FFlagBuildExperienceTurnWorkTelemetry
local TurnStepListContainer

if FFlagBuildExperienceStepList then
	TurnStepListContainer = require(script.Parent.TurnStepListContainer)
else
	TurnStepListContainer = nil
end

local TurnWorkHeaderContainer

if FFlagBuildExperienceStepList then
	TurnWorkHeaderContainer = require(script.Parent.TurnWorkHeaderContainer)
else
	TurnWorkHeaderContainer = nil
end

local TurnStepCounter

if v then
	TurnStepCounter = require(script.Parent.TurnStepCounter)
else
	TurnStepCounter = nil
end

local useTurnWorkTelemetry

if v then
	useTurnWorkTelemetry = require(script.Parent.useTurnWorkTelemetry)
else
	useTurnWorkTelemetry = nil
end

local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local stepSentences = require(BuildExperience.Chat.stepSentences)
local turnProjection = require(BuildExperience.Chat.turnProjection)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)

local FFlagBuildAgentAdCampaignRefreshEligibility = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignRefreshEligibility)
local FFlagBuildEventsUpdate1 = require(BuildExperience.Flags.FFlagBuildEventsUpdate1)

local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local reportTurnActivityGap = require(BuildExperience.Telemetry.reportTurnActivityGap)
local getMarkdownRendererProps = require(BuildExperience.utils.getMarkdownRendererProps)
local AgentPlanCard = require(BuildExperience.Components.AgentCard.AgentPlanCard)
local AgentDevProductCard

if FFlagBuildExperienceManageDevProduct then
	AgentDevProductCard = require(BuildExperience.Components.AgentCard.AgentDevProductCard)
else
	AgentDevProductCard = nil
end

local AnswerStack = require(BuildExperience.Components.AnswerStack.AnswerStack)
local OptionSelector = require(BuildExperience.Components.AnswerStack.OptionSelector)
local AgentTurnFeedback = require(script.Parent.AgentTurnFeedback)
local ChatUserMessage = require(script.Parent.ChatUserMessage)
local PlaytestCompletedCard = require(script.Parent.PlaytestCompletedCard)
local useIsPlaceVersionLive

if FFlagBuildExperiencePlaytestCardPublishCta then
	useIsPlaceVersionLive = require(script.Parent.useIsPlaceVersionLive)
else
	useIsPlaceVersionLive = nil
end

local AdUpsellCard

if FFlagBuildAgentAdCampaignCard then
	AdUpsellCard = require(BuildExperience.Components.Ads.AdUpsellCard)
else
	AdUpsellCard = nil
end

local AdCampaignIsActiveCard

if FFlagBuildAgentAdCampaignCard then
	AdCampaignIsActiveCard = require(BuildExperience.Components.Ads.AdCampaignIsActiveCard)
else
	AdCampaignIsActiveCard = nil
end

local useAgentAdCampaignTurnCards

if FFlagBuildAgentAdCampaignCard then
	useAgentAdCampaignTurnCards = require(script.Parent.useAgentAdCampaignTurnCards)
else
	useAgentAdCampaignTurnCards = nil
end

local TurnActivitySummary = require(script.Parent.TurnActivitySummary)

local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local MarkdownViewer = Markdown.Components.MarkdownViewer

local v2 = {}
local v3 = {}
local v4 = {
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
	local v5 = React.useCallback(function(callback2)
		if typeof(callback) == "function" then
			return (callback(callback2))
		end

		if typeof(callback2) == "function" then
			callback2(constantSource)
		end

		return callback
	end, { callback })

	return (SignalsReact.useSignalState(v5))
end

local function useIsChatReadOnly(): boolean -- 3 equivalent calls inferred from this helper
	if not FFlagBuildCheckGamePermissions then
		return false
	end

	local v5 = React.useContext(ChatPermissionsContext)
	return v5 ~= nil and not v5.canEditOnBuild
end

local function hasSelectedOptions(selectedOptionId): boolean -- 1 equivalent call inferred from this helper
	if typeof(selectedOptionId) == "string" then
		return true
	end

	return typeof(selectedOptionId) == "table" and #selectedOptionId > 0
end

local function AnswerStackSection(props)
	local v5 = useLocalization({
		customAnswer = LocalizationStrings.ANSWER_STACK_CUSTOM_ANSWER,
		next = LocalizationStrings.ANSWER_STACK_NEXT,
		submit = LocalizationStrings.ANSWER_STACK_SUBMIT
	})
	local v6 = useIsChatReadOnly() -- inferred equivalent call
	local prompt = props.prompt
	local question = prompt.question
	local customResponseText = prompt.customResponseText
	local v7

	if props.isActive == true then
		v7 = not v6
	else
		v7 = false
	end

	local onAnswerSelected

	if v6 then
		onAnswerSelected = nil
	else
		onAnswerSelected = props.onAnswerSelected
	end

	local v8 = question.responseType == "multi_select"
	local confirmLabel

	if prompt.isLastQuestion == false then
		confirmLabel = v5.next
	else
		confirmLabel = v5.submit
	end

	local createElement = React.createElement
	local v9 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-medium size-full-0 auto-y",
		testId = `ChatTurnBlock.AnswerStack.{question.id}`
	}
	local v10 = {
		Question = React.createElement(Text, {
			LayoutOrder = 1,
			Text = question.question,
			tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis"
		}),
		Answers = 0
	}
	local answers

	if customResponseText == nil then
		if #question.options > 0 then
			local createElement2 = React.createElement
			local v11 = {
				LayoutOrder = 2,
				options = question.options,
				selectedOptionId = prompt.selectedOptionId,
				selectionMode = v8 and "multi" or "single",
				confirmLabel = confirmLabel,
				isConfirmDisabled = not hasSelectedOptions(prompt.selectedOptionId), -- inferred equivalent call
				onConfirm = 0,
				testId = 0,
				onOptionSelected = 0
			}
			local onConfirm

			if v8 and v7 then
				onConfirm = props.onAnswerConfirmed
			end

			v11.onConfirm = onConfirm
			v11.testId = `AnswerStack.{question.id}`
			function v11.onOptionSelected(p)
				if onAnswerSelected == nil then
					return
				end

				if v8 then
					if v7 then
						onAnswerSelected(question, p)
					end
				elseif prompt.selectedOptionId == nil then
					onAnswerSelected(question, p)
				end
			end

			answers = createElement2(AnswerStack, v11)
		end
	else
		answers = React.createElement(OptionSelector, {
			LayoutOrder = 2,
			title = v5.customAnswer,
			description = customResponseText,
			isSelected = true,
			testId = `AnswerStack.{question.id}.CustomAnswer`,
			onActivated = function() end
		})
	end

	v10.Answers = answers
	return createElement(View, v9, v10)
end

local function PlanProposalSection(props)
	local v5 = useIsChatReadOnly() -- inferred equivalent call
	local planProposal = props.planProposal
	local v6

	if planProposal.isAccepted == true then
		v6 = false
	else
		v6 = planProposal.feedbackText == nil
	end

	local element = React.createElement(AgentPlanCard, {
		layoutOrder = 1,
		title = planProposal.title,
		textContent = planProposal.textContent,
		summary = planProposal.summary,
		onBuild = props.onPlanAccepted or function() end,
		isBuildDisabled = not v6 or v5,
		testId = "ChatTurnBlock.PlanProposal"
	})

	if planProposal.feedbackText == nil then
		return React.createElement(
			View,
			{ LayoutOrder = props.LayoutOrder, tag = "col gap-medium size-full-0 auto-y" },
			{ Plan = element }
		)
	end

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-medium size-full-0 auto-y"
	}, {
		Plan = element,
		Feedback = React.createElement(ChatUserMessage, {
			LayoutOrder = 2,
			message = { kind = "user_message", text = planProposal.feedbackText }
		})
	})
end

local function AgentMessageSegment(props)
	local v5 = useReactiveValue(props.segment.text)

	local v6 = useLocalization({
		assistantResponseFailed = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED,
		assistantStopped = LocalizationStrings.CHAT_ASSISTANT_STOPPED
	})

	local v7 = React.useContext(LocalizationRoactContext)

	if v5 == LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED then
		v5 = v6.assistantResponseFailed
	elseif v5 == LocalizationStrings.CHAT_ASSISTANT_STOPPED then
		v5 = v6.assistantStopped
	end

	if props.segment.errorCode ~= nil then
		v5 = v7:Format(LocalizationStrings.CHAT_ERROR_CODE_TEXT, {
			ERROR_CODE = props.segment.errorCode,
			ERROR_TEXT = v5
		})
	end

	local v8 = Foundation.Hooks.useTokens()
	local markdownRendererProps = React.useMemo(function()
		return getMarkdownRendererProps(v8, props.markdownTextStyle)
	end, { v8, props.markdownTextStyle })

	if v5 == "" then
		return nil
	end

	if props.segment.isError then
		return React.createElement(
			View,
			{
				LayoutOrder = props.LayoutOrder,
				tag = "row align-y-center gap-xsmall size-full-0 auto-y",
				testId = "ChatTurnBlock.ErrorMessage"
			},
			{
				Icon = React.createElement(Icon, {
					LayoutOrder = 1,
					name = IconName.CircleX,
					variant = IconVariant.Filled,
					size = IconSize.Small,
					style = v8.Color.System.Alert,
					testId = "ChatTurnBlock.ErrorMessage.Icon"
				}),
				Text = React.createElement(Text, {
					LayoutOrder = 2,
					Text = v5,
					tag = "fill text-body-medium text-wrap text-align-x-left content-emphasis"
				})
			}
		)
	end

	return React.createElement(MarkdownViewer, {
		Markdown = v5,
		WrapperProps = {
			LayoutOrder = props.LayoutOrder,
			tag = "size-full-0 auto-y text-body-medium content-emphasis"
		},
		MarkdownRendererProps = markdownRendererProps
	})
end

local function PlaytestCardSection(props)
	local v5

	if props.onPublish ~= nil then
		v5 = props.placeId
	end

	local v6 = useIsPlaceVersionLive(v5, props.publishedVersionNumber)
	return React.createElement(PlaytestCompletedCard, {
		LayoutOrder = props.LayoutOrder,
		onPlaytest = props.onPlaytest,
		onPublish = props.onPublish,
		isPublishDisabled = v6 or props.isPublishDisabled == true,
		isPlaytestDisabled = props.isPlaytestDisabled,
		isLoading = props.isLoading
	})
end

local function DevProductProposalSection(props)
	local isReadOnly = useIsChatReadOnly() -- inferred equivalent call
	local devProductProposal = props.devProductProposal
	local v5

	if devProductProposal.isApproved == true then
		v5 = false
	else
		v5 = devProductProposal.isRejected ~= true
	end

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-medium size-full-0 auto-y"
	}, {
		DevProduct = React.createElement(AgentDevProductCard, {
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
			isActionDisabled = not v5,
			isReadOnly = isReadOnly,
			isPending = devProductProposal.isPending,
			hasError = devProductProposal.hasError,
			errorCause = devProductProposal.errorCause,
			canRetry = devProductProposal.canRetry,
			testId = "ChatTurnBlock.DevProductProposal"
		})
	})
end

local function renderClientToolSegment(props, layoutOrder: number, props2)
	if FFlagBuildExperienceAnswerForm and props.answeredPrompts ~= nil then
		return React.createElement(AnswersCardContainer, {
			LayoutOrder = layoutOrder,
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
			local v5 = {
				LayoutOrder = layoutOrder,
				devProductProposal = props.devProductProposal,
				onApprove = 0,
				onReject = 0
			}
			local onApprove

			if props.isActive then
				onApprove = props2.onDevProductApprovedByToolCallId[props.toolCallId]
			end

			v5.onApprove = onApprove
			local onReject

			if props.isActive then
				onReject = props2.onDevProductRejectedByToolCallId[props.toolCallId]
			end

			v5.onReject = onReject
			return createElement(DevProductProposalSection, v5)
		else
			local createElement = React.createElement
			local v5 = {
				LayoutOrder = layoutOrder,
				planProposal = props.planProposal,
				onPlanAccepted = 0
			}
			local onPlanAccepted

			if props.isActive then
				onPlanAccepted = props2.onPlanAcceptedByToolCallId[props.toolCallId]
			end

			v5.onPlanAccepted = onPlanAccepted
			return createElement(PlanProposalSection, v5)
		end
	else
		local createElement = React.createElement
		local v5 = {
			LayoutOrder = layoutOrder,
			prompt = props.answerStackPrompt,
			isActive = props.isActive,
			onAnswerSelected = 0,
			onAnswerConfirmed = 0
		}
		local onAnswerSelected

		if props.isActive then
			onAnswerSelected = props2.onAnswerSelectedByToolCallId[props.toolCallId]
		end

		v5.onAnswerSelected = onAnswerSelected
		local onAnswerConfirmed

		if props.isActive then
			onAnswerConfirmed = props2.onAnswerConfirmedByToolCallId[props.toolCallId]
		end

		v5.onAnswerConfirmed = onAnswerConfirmed
		return createElement(AnswerStackSection, v5)
	end
end

local function renderWorkSegment(segment, layoutOrder: number, markdownTextStyle, clockBinding, localToolActions, props)
	if segment.kind == "agent_message" then
		return React.createElement(AgentMessageSegment, {
			LayoutOrder = layoutOrder,
			segment = segment,
			markdownTextStyle = markdownTextStyle
		})
	end

	if segment.kind == "activity_summary" then
		if not FFlagBuildExperienceStepList then
			return React.createElement(TurnActivitySummary, {
				LayoutOrder = layoutOrder,
				segment = segment,
				clockBinding = clockBinding
			})
		end

		local createElement = React.createElement
		local startIndex

		if props ~= nil then
			startIndex = props.startIndex
		end

		local v5 = {
			LayoutOrder = layoutOrder,
			segment = segment,
			startIndex = startIndex,
			isLastList = props == nil or props.isLastList,
			onRowCount = 0,
			openRows = 0,
			onToggleRow = 0
		}
		local onRowCount

		if props ~= nil then
			onRowCount = props.onRowCount
		end

		v5.onRowCount = onRowCount
		local openRows

		if props ~= nil then
			openRows = props.openRows
		end

		v5.openRows = openRows
		local onToggleRow

		if props ~= nil then
			onToggleRow = props.onToggleRow
		end

		v5.onToggleRow = onToggleRow
		return createElement(TurnStepListContainer, v5)
	elseif segment.kind == "client_tool" then
		return renderClientToolSegment(segment, layoutOrder, localToolActions)
	else
		return nil
	end
end

local function renderStepCounters(items)
	local children = {}

	for _, item in items do
		if item.kind == "activity_summary" then
			children[item.key] = React.createElement(TurnStepCounter, { segment = item })
		end
	end

	return React.createElement(React.Fragment, nil, children)
end

local function useStepListState(items)
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState({})
	local state4, setState4 = React.useState({})
	local onToggleRow = React.useCallback(function(p: string)
		setState4(function(p2)
			local clone = table.clone(p2)
			clone[p] = p2[p] ~= true
			return clone
		end)
	end, {})
	local onRowCount = React.useCallback(function(p: string, p2: number)
		setState3(function(p3)
			if p3[p] == p2 then
				return p3
			end

			local clone = table.clone(p3)
			clone[p] = p2
			return clone
		end)
	end, {})
	local count = 0
	local v5 = false
	local startIndexByKey = {}
	local total = 0
	local headerSegment = nil
	local agentMessagesBeforeHeader = 0
	local key = nil

	for _, item in items do
		if item.kind == "agent_message" then
			count += 1
		elseif item.kind == "activity_summary" then
			v5 = v5 or item.summaryKind == "completed"
			startIndexByKey[item.key] = total
			local v6 = state3[item.key] or 0

			if v6 > 0 then
				total += v6
				key = item.key
			end

			agentMessagesBeforeHeader = count
			headerSegment = item
		end
	end

	local v6

	if headerSegment == nil then
		v6 = v3
	else
		v6 = headerSegment.activityItems
	end

	local v7 = useReactiveValue(v6)
	local v8 = v5 or stepSentences.hasSteps(v7)
	React.useLayoutEffect(function(): nil
		if v8 then
			setState2(true)
		end

		return nil
	end, { v8 })
	local isExpanded = state2 or v and v8

	if state ~= nil then
		isExpanded = state
	end

	return {
		headerSegment = headerSegment,
		agentMessagesBeforeHeader = agentMessagesBeforeHeader,
		userChoice = state,
		setUserChoice = setState,
		isExpanded = isExpanded,
		onRowCount = onRowCount,
		startIndexByKey = startIndexByKey,
		lastListKey = key,
		openRows = state4,
		onToggleRow = onToggleRow
	}
end

local function TurnWorkSegment(props)
	local v5 = useReactiveValue(props.segment.label or "")
	local workedDurationSeconds = props.segment.workedDurationSeconds
	local seconds

	if workedDurationSeconds ~= nil then
		seconds = math.max(0, (math.floor(workedDurationSeconds + 0.5)))
	end

	local actionCount = props.segment.actionCount or 0
	local summary

	if seconds == nil or not (seconds < 60) then
		if seconds == nil then
			if actionCount == 1 then
				summary = LocalizationStrings.CHAT_ONE_TASK_COMPLETED
			else
				summary = actionCount > 1 and {
					LocalizationStrings.CHAT_TASKS_COMPLETED,
					NUM_COMPLETED_TASKS = actionCount
				} or nil
			end
		else
			summary = {
				LocalizationStrings.CHAT_WORKED_MINUTES_SECONDS,
				MINUTES = math.floor(seconds / 60),
				REM_SECONDS = seconds % 60
			}
		end
	else
		summary = {
			LocalizationStrings.CHAT_WORKED_SECONDS,
			SECONDS = seconds
		}
	end

	local v6 = useLocalization({
		summary = summary,
		turnActivity = LocalizationStrings.CHAT_TURN_ACTIVITY
	})

	if seconds == nil and not (actionCount > 0) then
		if v5 == LocalizationStrings.CHAT_TURN_ACTIVITY then
			v5 = v6.turnActivity
		end
	else
		v5 = v6.summary
	end

	local v7 = useReactiveValue(props.segment.segments)
	local state, setState = React.useState(false)
	local ref, v8

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		ref = React.useRef(nil)
		v8 = React.useContext(ChatScrollAnchorContext)
	else
		v8 = nil
		ref = nil
	end

	local v9 = Foundation.Hooks.useTokens()
	local v10

	if FFlagBuildExperienceStepList then
		v10 = useStepListState(v7)
	end

	local headerSegment

	if v10 == nil then
		headerSegment = nil
	else
		headerSegment = v10.headerSegment
	end

	local v11

	if v10 == nil or headerSegment == nil then
		v11 = false
	else
		v11 = not v10.isExpanded and (props.isDone or v10.userChoice ~= nil)
	end

	local isExpanded = not v11
	local colgapxlargesizefull0autoypaddingleftlarge = props.isDone and not FFlagBuildExperienceStepList
	local v12 = not props.isDone or state or FFlagBuildExperienceStepList
	local v13

	if v then
		v13 = React.useContext(TurnWorkTelemetryContext)
	else
		v13 = nil
	end

	local setUserChoice

	if v10 == nil then
		setUserChoice = nil
	else
		setUserChoice = v10.setUserChoice
	end

	local useCallback = React.useCallback
	local function fn()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v8 ~= nil and ref ~= nil then
			v8(ref.current)
		end

		if setUserChoice == nil then
			setState(function(flag: boolean): boolean
				return not flag
			end)

			return
		end

		if v13 ~= nil then
			v13.recordHeaderToggle(not isExpanded)
		end

		setUserChoice(not isExpanded)
	end

	local v14

	if FFlagBuildExperienceStepList then
		v14 = isExpanded
	end

	local v15

	if v then
		v15 = v13
	end

	local onActivated = useCallback(fn, { v8, setUserChoice, v14, v15 })

	if v then
		React.useEffect(function(): nil
			if v13 == nil then
				return nil
			end

			v13.setHeaderExpanded(headerSegment ~= nil and isExpanded)

			return nil
		end, { v13, headerSegment ~= nil, isExpanded })
	end

	local v16 = {}

	if v12 then
		local childOrder = 1

		for _, v17 in v7 do
			if not (not v11 or v17.kind == "client_tool" and v17.isActive) then
				continue
			end

			local v18 = renderWorkSegment(
				v17,
				childOrder,
				props.markdownTextStyle,
				props.clockBinding,
				props.localToolActions,
				v10 ~= nil and {
					startIndex = v10.startIndexByKey[v17.key] or 0,
					isLastList = v17.key == v10.lastListKey,
					onRowCount = v10.onRowCount,
					openRows = v10.openRows,
					onToggleRow = v10.onToggleRow
				} or nil
			)

			if v18 == nil then
				continue
			end

			if FFlagBuildExperienceChatCardEmphasis then
				v18 = React.createElement(ChatCardEmphasisPositionProvider, {
					childOrder = childOrder
				}, v18)
			end

			v16[v17.key] = v18
			childOrder += 1
		end
	end

	local createElement = React.createElement
	local v17 = {
		LayoutOrder = props.LayoutOrder,
		tag = FFlagBuildExperienceStepList and "col gap-small size-full-0 auto-y" or "col gap-medium size-full-0 auto-y",
		testId = "ChatTurnBlock.TurnWork"
	}
	local summary2

	if colgapxlargesizefull0autoypaddingleftlarge then
		local createElement2 = React.createElement
		local v18 = {
			LayoutOrder = 1,
			ref = ref,
			onActivated = onActivated,
			stateLayer = { affordance = StateLayerAffordance.None },
			tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
			testId = "ChatTurnBlock.TurnWork.Summary"
		}

		local createElement3 = React.createElement
		local name

		if state then
			name = IconName.ChevronLargeDown
		else
			name = IconName.ChevronLargeRight
		end

		summary2 = createElement2(View, v18, {
			Chevron = createElement3(Icon, {
				LayoutOrder = 1,
				name = name,
				size = IconSize.XSmall,
				style = v9.Color.Content.Muted
			}),
			Label = React.createElement(Text, {
				LayoutOrder = 2,
				Text = v5,
				tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
			})
		})
	end

	local header

	if headerSegment ~= nil then
		header = React.createElement(TurnWorkHeaderContainer, {
			LayoutOrder = 1,
			segment = headerSegment,
			isDone = props.isDone,
			doneText = v5,
			agentMessageCount = v10 == nil and 0 or v10.agentMessagesBeforeHeader,
			isExpanded = isExpanded,
			onActivated = onActivated,
			summaryRef = ref,
			clockBinding = props.clockBinding
		})
	end

	local work

	if v12 and (not v11 or next(v16) ~= nil) then
		work = React.createElement(View, {
			LayoutOrder = (colgapxlargesizefull0autoypaddingleftlarge or headerSegment ~= nil) and 2 or 1,
			tag = {
				["col gap-xlarge size-full-0 auto-y padding-left-large"] = colgapxlargesizefull0autoypaddingleftlarge,
				["col gap-xlarge size-full-0 auto-y"] = not colgapxlargesizefull0autoypaddingleftlarge
			},
			testId = "ChatTurnBlock.TurnWork.Content"
		}, v16)
	end

	local stepCounters

	if v13 ~= nil then
		stepCounters = renderStepCounters(v7)
	end

	return createElement(View, v17, {
		Summary = summary2,
		Header = header,
		Work = work,
		StepCounters = stepCounters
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

	local segments = React.useMemo(function()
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
		local v5 = ref.current == nil
		local v6 = ref.current == nil and 0 or (now - ref.current) * 1000
		reportTurnActivityGap.log(v6, v5, universeId)
		ref.current = now
	end, { isDone, segments, universeId })

	local turnFeedbackIds = useReactiveValue(turn.turnFeedbackIds or v2)

	local v5 = not FFlagBuildAgentAdCampaignCard and {} or useAgentAdCampaignTurnCards({
		segments = segments,
		sessionId = sessionId,
		universeId = universeId,
		isPageVisible = props.isPageVisible,
		scrollingFrameRef = props.scrollingFrameRef,
		getCardState = props.getAgentAdCampaignCardState,
		isCreateDisabled = props.isAgentAdCampaignCreateDisabled,
		onOfferSelected = props.onAgentAdCampaignOfferSelected
	})
	local localToolActions = props.localToolActions or v4
	local emphasis = Foundation.Hooks.useTokens().Color.Content.Emphasis
	local messageText

	if turnState ~= nil then
		messageText = turnProjection.getFinalAssistantMessageText(turnState)
	end

	local v6

	if FFlagBuildCheckGamePermissions then
		v6 = React.useContext(ChatPermissionsContext)
	end

	local isPlaytestDisabled

	if v6 == nil then
		isPlaytestDisabled = false
	else
		isPlaytestDisabled = not v6.canEdit
	end

	local isPublishDisabled

	if v6 == nil then
		isPublishDisabled = false
	else
		isPublishDisabled = not v6.canPublish
	end

	local onPlaytest = props.onPlaytest
	local onPlaytest2 = React.useCallback(function()
		sendBuildExperienceEvent(
			"PLAYTEST_CLICK",
			{
				universeId = turnFeedbackIds.universeId,
				placeId = turnFeedbackIds.placeId,
				conversationId = turnFeedbackIds.sessionId,
				messageId = turnFeedbackIds.sequenceId
			},
			FFlagBuildEventsUpdate1 and { context = "chat_widget" } or nil
		)

		if onPlaytest ~= nil then
			onPlaytest()
		end
	end, { onPlaytest, turnFeedbackIds })

	local ref2 = React.useRef(false)
	React.useEffect(function()
		if ref2.current or onPlaytest == nil then
			return
		end

		local v7 = false

		for _, v8 in segments do
			if v8.kind == "playtest_cta" then
				v7 = true
				break
			end
		end

		if not v7 then
			return
		end

		ref2.current = true
		sendBuildExperienceEvent("PLAYTEST_IMPRESSION", {
			universeId = turnFeedbackIds.universeId,
			placeId = turnFeedbackIds.placeId,
			conversationId = turnFeedbackIds.sessionId,
			messageId = turnFeedbackIds.sequenceId
		})
	end, { segments, onPlaytest, turnFeedbackIds })

	local v7 = nil

	if v and turnState ~= nil then
		v7 = (turnState.status == "failed" or turnState.stopReason == "error") and "failed"
			or (turnState.status == "cancelled" or turnState.stopReason == "cancelled") and "stopped"
			or v7
	end

	local v8

	if v then
		local v9

		if turnState == nil then
			v9 = false
		else
			v9 = not isDone
		end

		v8 = useTurnWorkTelemetry(isDone, v9, {
			universeId = turnFeedbackIds.universeId,
			placeId = turnFeedbackIds.placeId,
			conversationId = turnFeedbackIds.sessionId,
			messageId = turnFeedbackIds.sequenceId,
			turnId = turnFeedbackIds.turnId
		}, v7)
	else
		v8 = nil
	end

	if v then
		local v9 = false

		for _, v10 in segments do
			if v10.kind == "turn_work" then
				v9 = true
			end
		end

		React.useLayoutEffect(function(): nil
			if v8 ~= nil and not v9 then
				v8.setHeaderExpanded(false)
			end

			return nil
		end, { v8, v9 })
	end

	local v9 = 1
	local v10 = {}

	for _, segment in segments do
		local v11 = nil

		if segment.kind == "agent_message" or segment.kind == "activity_summary" or segment.kind == "client_tool" then
			v11 = renderWorkSegment(segment, v9, emphasis, props.clockBinding, localToolActions)
		elseif segment.kind == "turn_work" then
			v11 = React.createElement(TurnWorkSegment, {
				LayoutOrder = v9,
				segment = segment,
				isDone = isDone,
				markdownTextStyle = emphasis,
				clockBinding = props.clockBinding,
				localToolActions = localToolActions
			})
		elseif segment.kind == "playtest_cta" and onPlaytest ~= nil then
			if FFlagBuildExperiencePlaytestCardPublishCta then
				v11 = React.createElement(PlaytestCardSection, {
					LayoutOrder = v9,
					onPlaytest = onPlaytest2,
					onPublish = props.onPublish,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = isPlaytestDisabled,
					isPublishDisabled = isPublishDisabled,
					placeId = turnFeedbackIds.placeId,
					publishedVersionNumber = turnFeedbackIds.publishedVersionNumber
				})
			else
				v11 = React.createElement(PlaytestCompletedCard, {
					LayoutOrder = v9,
					onPlaytest = onPlaytest2,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = isPlaytestDisabled
				})
			end
		elseif segment.kind == "agent_ad_campaign_card" and FFlagBuildAgentAdCampaignCard then
			local v12 = v5[segment.toolCallId]
			local state = v12.state
			local v13

			if not (FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.campaignId == nil) then
				v13 = state
			end

			if v13 == nil then
				if segment.offers ~= nil and not v12.isPending then
					local createElement = React.createElement
					local v14 = {
						LayoutOrder = v9,
						freePromotionsRemaining = segment.availableCreditsSnapshot,
						isCreatePending = 0,
						eligibilityError = 0,
						fundingType = 0,
						containerRef = 0,
						isCreateDisabled = 0,
						onCreate = 0
					}
					local isCreatePending

					if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil then
						isCreatePending = state.eligibilityStatus == "loading"
					end

					v14.isCreatePending = isCreatePending
					local eligibilityError

					if
						FFlagBuildAgentAdCampaignRefreshEligibility
						and state ~= nil
						and state.eligibilityStatus ~= "loading"
					then
						eligibilityError = state.eligibilityStatus
					end

					v14.eligibilityError = eligibilityError

					v14.fundingType = v12.fundingType
					v14.containerRef = v12.cardRef
					v14.isCreateDisabled = v12.isCreateDisabled
					v14.onCreate = v12.onCreate
					v11 = createElement(AdUpsellCard, v14)
				end
			else
				local v14 = FFlagBuildExperienceAdsAndRobuxTelemetry and {
					context = "agent_card",
					toolCallId = segment.toolCallId,
					state = v13.variant or "active"
				} or nil

				v11 = React.createElement(AdCampaignIsActiveCard, {
					LayoutOrder = v9,
					variant = v13.variant,
					campaignStartDate = v13.campaignStartDate,
					campaignEndDate = v13.campaignEndDate,
					isDisabled = props.onAgentAdCampaignActive == nil,
					onActivated = function()
						if FFlagBuildExperienceAdsAndRobuxTelemetry and v14 ~= nil then
							sendBuildExperienceEvent(
								"AD_CAMPAIGN_VIEW_CLICK",
								{ universeId = universeId, conversationId = sessionId },
								v14
							)
						end

						if props.onAgentAdCampaignActive ~= nil then
							props.onAgentAdCampaignActive()
						end
					end
				})
			end
		end

		if v11 == nil then
			continue
		end

		if FFlagBuildExperienceChatCardEmphasis then
			v11 = React.createElement(ChatCardEmphasisPositionProvider, {
				messageOrder = props.LayoutOrder or 0,
				segmentOrder = v9
			}, v11)
		end

		v10[segment.key] = v11
		v9 += 1
	end

	local createElement = React.createElement
	local v11 = { LayoutOrder = props.LayoutOrder, tag = "row gap-small size-full-0 auto-y" }

	local createElement2 = React.createElement

	local v12 = {
		Content = React.createElement(
			View,
			{
				LayoutOrder = 1,
				tag = "col gap-xlarge size-full-0 auto-y",
				testId = "ChatTurnBlock.Message.Content"
			},
			v10
		),
		Feedback = 0
	}
	local feedback

	if isDone then
		feedback = React.createElement(AgentTurnFeedback, {
			LayoutOrder = 2,
			messageText = messageText,
			turnFeedbackIds = turnFeedbackIds,
			testId = "ChatTurnBlock.UserFeedback"
		})
	end

	v12.Feedback = feedback
	local element = createElement(View, v11, {
		Message = createElement2(
			View,
			{
				LayoutOrder = 1,
				tag = "col gap-xsmall size-full-0 auto-y",
				testId = "ChatTurnBlock.Message"
			},
			v12
		)
	})

	if v8 == nil or turnState == nil then
		return element
	end

	return React.createElement(TurnWorkTelemetryContext.Provider, { value = v8 }, element)
end

return React.memo(ChatTurnBlock)
