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

local FFlagBuildExperienceTurnWorkAnimation = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkAnimation)
local v2 = FFlagBuildExperienceStepList and FFlagBuildExperienceTurnWorkAnimation
local HeightReveal

if v2 then
	HeightReveal = require(script.Parent.HeightReveal)
else
	HeightReveal = nil
end

local TurnWorkHeaderContainer

if FFlagBuildExperienceStepList then
	TurnWorkHeaderContainer = require(script.Parent.TurnWorkHeaderContainer)
else
	TurnWorkHeaderContainer = nil
end

local TurnNamedStep

if FFlagBuildExperienceStepList then
	TurnNamedStep = require(script.Parent.TurnNamedStep)
else
	TurnNamedStep = nil
end

local useStepRows

if FFlagBuildExperienceStepList then
	useStepRows = require(script.Parent.useStepRows)
else
	useStepRows = nil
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

local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local reportTurnActivityGap = require(BuildExperience.Telemetry.reportTurnActivityGap)
local getMarkdownRendererProps = require(BuildExperience.utils.getMarkdownRendererProps)

local FFlagBuildExperienceMarkdownCommonMarkProfile = require(BuildExperience.Flags.FFlagBuildExperienceMarkdownCommonMarkProfile)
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

local v3 = {}
local v4 = {}
local v5 = {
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
	local v6 = React.useCallback(function(callback2)
		if typeof(callback) == "function" then
			return (callback(callback2))
		end

		if typeof(callback2) == "function" then
			callback2(constantSource)
		end

		return callback
	end, { callback })

	return (SignalsReact.useSignalState(v6))
end

local function useIsChatReadOnly(): boolean -- 3 equivalent calls inferred from this helper
	if not FFlagBuildCheckGamePermissions then
		return false
	end

	local v6 = React.useContext(ChatPermissionsContext)
	return v6 ~= nil and not v6.canEditOnBuild
end

local function hasSelectedOptions(selectedOptionId): boolean -- 1 equivalent call inferred from this helper
	if typeof(selectedOptionId) == "string" then
		return true
	end

	return typeof(selectedOptionId) == "table" and #selectedOptionId > 0
end

local function AnswerStackSection(props)
	local v6 = useLocalization({
		customAnswer = LocalizationStrings.ANSWER_STACK_CUSTOM_ANSWER,
		next = LocalizationStrings.ANSWER_STACK_NEXT,
		submit = LocalizationStrings.ANSWER_STACK_SUBMIT
	})
	local v7 = useIsChatReadOnly() -- inferred equivalent call
	local prompt = props.prompt
	local question = prompt.question
	local customResponseText = prompt.customResponseText
	local v8

	if props.isActive == true then
		v8 = not v7
	else
		v8 = false
	end

	local onAnswerSelected

	if v7 then
		onAnswerSelected = nil
	else
		onAnswerSelected = props.onAnswerSelected
	end

	local v9 = question.responseType == "multi_select"
	local confirmLabel

	if prompt.isLastQuestion == false then
		confirmLabel = v6.next
	else
		confirmLabel = v6.submit
	end

	local createElement = React.createElement
	local v10 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-medium size-full-0 auto-y",
		testId = `ChatTurnBlock.AnswerStack.{question.id}`
	}
	local v11 = {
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
			local v12 = {
				LayoutOrder = 2,
				options = question.options,
				selectedOptionId = prompt.selectedOptionId,
				selectionMode = v9 and "multi" or "single",
				confirmLabel = confirmLabel,
				isConfirmDisabled = not hasSelectedOptions(prompt.selectedOptionId), -- inferred equivalent call
				onConfirm = 0,
				testId = 0,
				onOptionSelected = 0
			}
			local onConfirm

			if v9 and v8 then
				onConfirm = props.onAnswerConfirmed
			end

			v12.onConfirm = onConfirm
			v12.testId = `AnswerStack.{question.id}`
			function v12.onOptionSelected(p)
				if onAnswerSelected == nil then
					return
				end

				if v9 then
					if v8 then
						onAnswerSelected(question, p)
					end
				elseif prompt.selectedOptionId == nil then
					onAnswerSelected(question, p)
				end
			end

			answers = createElement2(AnswerStack, v12)
		end
	else
		answers = React.createElement(OptionSelector, {
			LayoutOrder = 2,
			title = v6.customAnswer,
			description = customResponseText,
			isSelected = true,
			testId = `AnswerStack.{question.id}.CustomAnswer`,
			onActivated = function() end
		})
	end

	v11.Answers = answers
	return createElement(View, v10, v11)
end

local function PlanProposalSection(props)
	local v6 = useIsChatReadOnly() -- inferred equivalent call
	local planProposal = props.planProposal
	local v7

	if planProposal.isAccepted == true then
		v7 = false
	else
		v7 = planProposal.feedbackText == nil
	end

	if FFlagBuildExperienceStepList and not v7 then
		if planProposal.feedbackText == nil then
			return nil
		end

		return React.createElement(ChatUserMessage, {
			LayoutOrder = props.LayoutOrder,
			message = { kind = "user_message", text = planProposal.feedbackText }
		})
	else
		local element = React.createElement(AgentPlanCard, {
			layoutOrder = 1,
			title = planProposal.title,
			textContent = planProposal.textContent,
			summary = planProposal.summary,
			onBuild = props.onPlanAccepted or function() end,
			isBuildDisabled = not v7 or v6,
			testId = "ChatTurnBlock.PlanProposal"
		})

		if planProposal.feedbackText == nil then
			return React.createElement(
				View,
				{ LayoutOrder = props.LayoutOrder, tag = "col gap-medium size-full-0 auto-y" },
				{ Plan = element }
			)
		end

		return React.createElement(
			View,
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
end

local function AgentMessageSegment(props)
	local v6 = useReactiveValue(props.segment.text)

	local v7 = useLocalization({
		assistantResponseFailed = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED,
		assistantStopped = LocalizationStrings.CHAT_ASSISTANT_STOPPED
	})

	local v8 = React.useContext(LocalizationRoactContext)

	if v6 == LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED then
		v6 = v7.assistantResponseFailed
	elseif v6 == LocalizationStrings.CHAT_ASSISTANT_STOPPED then
		v6 = v7.assistantStopped
	end

	if props.segment.errorCode ~= nil then
		v6 = v8:Format(LocalizationStrings.CHAT_ERROR_CODE_TEXT, {
			ERROR_CODE = props.segment.errorCode,
			ERROR_TEXT = v6
		})
	end

	local v9 = Foundation.Hooks.useTokens()
	local markdownRendererProps = React.useMemo(function()
		return getMarkdownRendererProps(v9, props.markdownTextStyle)
	end, { v9, props.markdownTextStyle })

	if v6 == "" then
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
					style = v9.Color.System.Alert,
					testId = "ChatTurnBlock.ErrorMessage.Icon"
				}),
				Text = React.createElement(Text, {
					LayoutOrder = 2,
					Text = v6,
					tag = "fill text-body-medium text-wrap text-align-x-left content-emphasis"
				})
			}
		)
	end

	return React.createElement(MarkdownViewer, {
		Markdown = v6,
		WrapperProps = {
			LayoutOrder = props.LayoutOrder,
			tag = "size-full-0 auto-y text-body-medium content-emphasis"
		},
		MarkdownRendererProps = markdownRendererProps,
		ParserProfile = FFlagBuildExperienceMarkdownCommonMarkProfile and "CommonMark" or nil
	})
end

local function PlaytestCardSection(props)
	local v6

	if props.onPublish ~= nil then
		v6 = props.placeId
	end

	local v7 = useIsPlaceVersionLive(v6, props.publishedVersionNumber)
	return React.createElement(PlaytestCompletedCard, {
		LayoutOrder = props.LayoutOrder,
		onPlaytest = props.onPlaytest,
		onPublish = props.onPublish,
		isPublishDisabled = v7 or props.isPublishDisabled == true,
		isPlaytestDisabled = props.isPlaytestDisabled,
		isLoading = props.isLoading
	})
end

local function DevProductProposalSection(props)
	local isReadOnly = useIsChatReadOnly() -- inferred equivalent call
	local devProductProposal = props.devProductProposal
	local v6

	if devProductProposal.isApproved == true then
		v6 = false
	else
		v6 = devProductProposal.isRejected ~= true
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
			isActionDisabled = not v6,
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
			local v6 = {
				LayoutOrder = layoutOrder,
				devProductProposal = props.devProductProposal,
				onApprove = 0,
				onReject = 0
			}
			local onApprove

			if props.isActive then
				onApprove = props2.onDevProductApprovedByToolCallId[props.toolCallId]
			end

			v6.onApprove = onApprove
			local onReject

			if props.isActive then
				onReject = props2.onDevProductRejectedByToolCallId[props.toolCallId]
			end

			v6.onReject = onReject
			return createElement(DevProductProposalSection, v6)
		else
			local createElement = React.createElement
			local v6 = {
				LayoutOrder = layoutOrder,
				planProposal = props.planProposal,
				onPlanAccepted = 0
			}
			local onPlanAccepted

			if props.isActive then
				onPlanAccepted = props2.onPlanAcceptedByToolCallId[props.toolCallId]
			end

			v6.onPlanAccepted = onPlanAccepted
			return createElement(PlanProposalSection, v6)
		end
	else
		local createElement = React.createElement
		local v6 = {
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

		v6.onAnswerSelected = onAnswerSelected
		local onAnswerConfirmed

		if props.isActive then
			onAnswerConfirmed = props2.onAnswerConfirmedByToolCallId[props.toolCallId]
		end

		v6.onAnswerConfirmed = onAnswerConfirmed
		return createElement(AnswerStackSection, v6)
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

		local v6 = {
			LayoutOrder = layoutOrder,
			segment = segment,
			startIndex = startIndex,
			isLastList = props == nil or props.isLastList,
			onRowCount = 0,
			openRows = 0,
			autoOpenRowId = 0,
			loadingRowId = 0,
			onToggleRow = 0,
			onNewestSummary = 0
		}
		local onRowCount

		if props ~= nil then
			onRowCount = props.onRowCount
		end

		v6.onRowCount = onRowCount
		local openRows

		if props ~= nil then
			openRows = props.openRows
		end

		v6.openRows = openRows
		local autoOpenRowId

		if props ~= nil then
			autoOpenRowId = props.autoOpenRowId
		end

		v6.autoOpenRowId = autoOpenRowId
		local loadingRowId

		if props ~= nil then
			loadingRowId = props.loadingRowId
		end

		v6.loadingRowId = loadingRowId
		local onToggleRow

		if props ~= nil then
			onToggleRow = props.onToggleRow
		end

		v6.onToggleRow = onToggleRow
		local onNewestSummary

		if props ~= nil then
			onNewestSummary = props.onNewestSummary
		end

		v6.onNewestSummary = onNewestSummary
		return createElement(TurnStepListContainer, v6)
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

local function renderNamedSteps(items, onNamedStep)
	local children = {}

	for _, item in items do
		if item.kind == "activity_summary" then
			children[item.key] = React.createElement(TurnNamedStep, {
				segment = item,
				onNamedStep = onNamedStep
			})
		end
	end

	return React.createElement(React.Fragment, nil, children)
end

local function useStepListState(items, isDone: boolean)
	local state, setState = React.useState(nil)
	local isOpen

	if not (state == nil or state.wasDone ~= isDone) then
		isOpen = state.isOpen
	end

	local setUserChoice = React.useCallback(function(isOpen2: boolean)
		setState({ isOpen = isOpen2, wasDone = isDone })
	end, { isDone })
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState({})
	local state4, setState4 = React.useState({})
	local state5, setState5 = React.useState({})
	local state6, setState6 = React.useState({})
	local onToggleRow = React.useCallback(function(p: string, flag: boolean)
		setState5(function(p2)
			local clone = table.clone(p2)
			clone[p] = flag
			return clone
		end)
	end, {})
	local onNewestSummary = React.useCallback(function(p: string, p2: string?)
		setState6(function(p3)
			if p3[p] == p2 then
				return p3
			end

			local clone = table.clone(p3)

			if p2 == nil then
				clone[p] = nil

				return clone
			end

			clone[p] = p2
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

	local onNamedStep = React.useCallback(function(p: string, data)
		setState4(function(p2)
			local v6 = p2[p]

			if
				v6 == data
				or v6 ~= nil
				and data ~= nil
				and v6.key == data.key
				and v6.title == data.title
				and v6.isRunning == data.isRunning
				and v6.isFailed == data.isFailed
			then
				return p2
			end

			local clone = table.clone(p2)

			if data == nil then
				clone[p] = nil

				return clone
			end

			clone[p] = data
			return clone
		end)
	end, {})
	local count = 0
	local v6 = false
	local v7 = nil
	local startIndexByKey = {}
	local total = 0
	local headerSegment = nil
	local otherStep = nil
	local agentMessagesBeforeHeader = 0
	local key = nil
	local autoOpenRowId = nil

	for _, item in items do
		if item.kind == "agent_message" then
			count += 1
		elseif item.kind == "activity_summary" then
			v6 = v6 or item.summaryKind == "completed"

			local v8 = state4[item.key]

			if v8 == nil or not v8.isRunning and v7 ~= nil and v7.isRunning then
				v8 = v7
			end

			startIndexByKey[item.key] = total
			local v9 = state6[item.key]

			if v9 ~= nil then
				autoOpenRowId = `{item.key}:{v9}`
			end

			local v10 = state3[item.key] or 0

			if v10 > 0 then
				total += v10
				key = item.key
			end

			agentMessagesBeforeHeader = count
			otherStep = v7
			v7 = v8
			headerSegment = item
		end
	end

	local v8

	if headerSegment == nil then
		v8 = v4
	else
		v8 = headerSegment.activityItems
	end

	local v9 = useReactiveValue(v8)
	local v10 = v6 or stepSentences.hasSteps(v9)
	React.useLayoutEffect(function(): nil
		if v10 then
			setState2(true)
		end

		return nil
	end, { v10 })
	local v11

	if headerSegment == nil then
		v11 = false
	else
		v11 = headerSegment.isLoading or false
	end

	local v12 = useReactiveValue(v11)
	local loadingRowId = nil

	if headerSegment ~= nil and not isDone then
		local headerStep = useStepRows.getHeaderStep(headerSegment, v12, state4[headerSegment.key], otherStep)

		if headerStep ~= nil then
			loadingRowId = `{headerStep.segmentKey}:{headerStep.key}`
		end
	end

	if isDone then
		autoOpenRowId = nil
	end

	local isExpanded

	if isOpen == nil then
		isExpanded = not isDone and state2
	else
		isExpanded = isOpen
	end

	return {
		headerSegment = headerSegment,
		agentMessagesBeforeHeader = agentMessagesBeforeHeader,
		otherStep = otherStep,
		onNamedStep = onNamedStep,
		userChoice = isOpen,
		setUserChoice = setUserChoice,
		isExpanded = isExpanded,
		onRowCount = onRowCount,
		startIndexByKey = startIndexByKey,
		lastListKey = key,
		openRows = state5,
		autoOpenRowId = autoOpenRowId,
		loadingRowId = loadingRowId,
		onToggleRow = onToggleRow,
		onNewestSummary = onNewestSummary
	}
end

local function buildWorkChildren(items, flag: boolean, props, props2)
	local childOrder = 1
	local workChildren = {}

	for _, item in items do
		if not (not flag or item.kind == "client_tool" and item.isActive) then
			continue
		end

		local v6 = renderWorkSegment(
			item,
			childOrder,
			props2.markdownTextStyle,
			props2.clockBinding,
			props2.localToolActions,
			props ~= nil and {
				startIndex = props.startIndexByKey[item.key] or 0,
				isLastList = item.key == props.lastListKey,
				onRowCount = props.onRowCount,
				openRows = props.openRows,
				autoOpenRowId = props.autoOpenRowId,
				loadingRowId = props.loadingRowId,
				onToggleRow = props.onToggleRow,
				onNewestSummary = props.onNewestSummary
			} or nil
		)

		if v6 == nil then
			continue
		end

		if FFlagBuildExperienceChatCardEmphasis then
			v6 = React.createElement(ChatCardEmphasisPositionProvider, { childOrder = childOrder }, v6)
		end

		workChildren[item.key] = v6
		childOrder += 1
	end

	return workChildren
end

local function renderWorkColumn(p, paddingtopsmall: boolean)
	return {
		Work = React.createElement(View, {
			tag = {
				["col gap-xlarge size-full-0 auto-y"] = true,
				["padding-top-small"] = paddingtopsmall
			},
			testId = "ChatTurnBlock.TurnWork.Content"
		}, p)
	}
end

local function TurnWorkSegment(props)
	local v6 = useReactiveValue(props.segment.label or "")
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

	local v7 = useLocalization({
		summary = summary,
		turnActivity = LocalizationStrings.CHAT_TURN_ACTIVITY
	})

	if seconds == nil and not (actionCount > 0) then
		if v6 == LocalizationStrings.CHAT_TURN_ACTIVITY then
			v6 = v7.turnActivity
		end
	else
		v6 = v7.summary
	end

	local v8 = useReactiveValue(props.segment.segments)
	local state, setState = React.useState(false)
	local ref, v9

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		ref = React.useRef(nil)
		v9 = React.useContext(ChatScrollAnchorContext)
	else
		v9 = nil
		ref = nil
	end

	local v10 = Foundation.Hooks.useTokens()
	local v11

	if FFlagBuildExperienceStepList then
		v11 = useStepListState(v8, props.isDone)
	end

	local headerSegment

	if v11 == nil then
		headerSegment = nil
	else
		headerSegment = v11.headerSegment
	end

	local v12

	if v11 == nil or headerSegment == nil then
		v12 = false
	else
		v12 = not v11.isExpanded and (props.isDone or v11.userChoice ~= nil)
	end

	local isExpanded = not v12
	local colgapxlargesizefull0autoypaddingleftlarge = props.isDone and not FFlagBuildExperienceStepList
	local v13 = not props.isDone or state or FFlagBuildExperienceStepList
	local v14

	if v then
		v14 = React.useContext(TurnWorkTelemetryContext)
	else
		v14 = nil
	end

	local setUserChoice

	if v11 == nil then
		setUserChoice = nil
	else
		setUserChoice = v11.setUserChoice
	end

	local useCallback = React.useCallback
	local function fn()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v9 ~= nil and ref ~= nil then
			v9(ref.current)
		end

		if setUserChoice == nil then
			setState(function(flag: boolean): boolean
				return not flag
			end)

			return
		end

		if v14 ~= nil then
			v14.recordHeaderToggle(not isExpanded)
		end

		setUserChoice(not isExpanded)
	end

	local v15

	if FFlagBuildExperienceStepList then
		v15 = isExpanded
	end

	local v16

	if v then
		v16 = v14
	end

	local onActivated = useCallback(fn, { v9, setUserChoice, v15, v16 })

	if v then
		React.useEffect(function(): nil
			if v14 == nil or props.isDone then
				return nil
			end

			v14.setHeaderExpanded(headerSegment ~= nil and isExpanded)

			return nil
		end, {
			v14,
			headerSegment ~= nil,
			isExpanded,
			props.isDone
		})
		local v17

		if headerSegment == nil then
			v17 = false
		else
			v17 = isExpanded
		end

		React.useEffect(function()
			if v14 == nil or not v17 then
				return nil
			end

			v14.openHeaderSpan()
			return function()
				v14.closeHeaderSpan()
			end
		end, { v14, v17 })
	end

	local v17 = (v2 or not v13) and {} or buildWorkChildren(v8, v12, v11, props)
	local v18

	if v2 then
		v18 = buildWorkChildren(v8, false, v11, props)
	end

	local v19

	if v2 then
		v19 = buildWorkChildren(v8, true, v11, props)
	end

	local isHeldOpen

	if v2 then
		isHeldOpen = next(v19) ~= nil
	else
		isHeldOpen = false
	end

	local createElement = React.createElement
	local v20 = {
		LayoutOrder = props.LayoutOrder,
		tag = {
			["col size-full-0 auto-y"] = true,
			["gap-small"] = FFlagBuildExperienceStepList and not v2,
			["gap-medium"] = not FFlagBuildExperienceStepList
		},
		testId = "ChatTurnBlock.TurnWork"
	}
	local summary2

	if colgapxlargesizefull0autoypaddingleftlarge then
		local createElement2 = React.createElement
		local v21 = {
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

		summary2 = createElement2(View, v21, {
			Chevron = createElement3(Icon, {
				LayoutOrder = 1,
				name = name,
				size = IconSize.XSmall,
				style = v10.Color.Content.Muted
			}),
			Label = React.createElement(Text, {
				LayoutOrder = 2,
				Text = v6,
				tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
			})
		})
	end

	local header

	if headerSegment ~= nil then
		local createElement2 = React.createElement
		local v21 = {
			LayoutOrder = 1,
			segment = headerSegment,
			isDone = props.isDone,
			doneText = v6,
			agentMessageCount = v11 == nil and 0 or v11.agentMessagesBeforeHeader,
			otherStep = 0,
			isExpanded = 0,
			onActivated = 0,
			summaryRef = 0,
			clockBinding = 0
		}
		local otherStep

		if v11 ~= nil then
			otherStep = v11.otherStep
		end

		v21.otherStep = otherStep
		v21.isExpanded = isExpanded
		v21.onActivated = onActivated
		v21.summaryRef = ref
		v21.clockBinding = props.clockBinding
		header = createElement2(TurnWorkHeaderContainer, v21)
	end

	local animatedWork

	if v2 then
		local createElement2 = React.createElement

		local v21 = {
			LayoutOrder = headerSegment == nil and 1 or 2,
			isOpen = not v12,
			isHeldOpen = isHeldOpen,
			testId = "ChatTurnBlock.TurnWork.Reveal"
		}

		if v12 then
			if not isHeldOpen then
				v19 = v18
			end
		else
			v19 = v18
		end

		animatedWork = createElement2(HeightReveal, v21, renderWorkColumn(v19, headerSegment ~= nil))
	end

	local work

	if not (v2 or not v13 or v12 and next(v17) == nil) then
		work = React.createElement(View, {
			LayoutOrder = (colgapxlargesizefull0autoypaddingleftlarge or headerSegment ~= nil) and 2 or 1,
			tag = {
				["col gap-xlarge size-full-0 auto-y padding-left-large"] = colgapxlargesizefull0autoypaddingleftlarge,
				["col gap-xlarge size-full-0 auto-y"] = not colgapxlargesizefull0autoypaddingleftlarge
			},
			testId = "ChatTurnBlock.TurnWork.Content"
		}, v17)
	end

	local namedSteps

	if FFlagBuildExperienceStepList and v11 ~= nil and not props.isDone then
		namedSteps = renderNamedSteps(v8, v11.onNamedStep)
	end

	local stepCounters

	if v14 ~= nil then
		stepCounters = renderStepCounters(v8)
	end

	return createElement(View, v20, {
		Summary = summary2,
		Header = header,
		AnimatedWork = animatedWork,
		Work = work,
		NamedSteps = namedSteps,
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
		local v6 = ref.current == nil
		local v7 = ref.current == nil and 0 or (now - ref.current) * 1000
		reportTurnActivityGap.log(v7, v6, universeId)
		ref.current = now
	end, { isDone, segments, universeId })

	local turnFeedbackIds = useReactiveValue(turn.turnFeedbackIds or v3)

	local v6 = not FFlagBuildAgentAdCampaignCard and {} or useAgentAdCampaignTurnCards({
		segments = segments,
		sessionId = sessionId,
		universeId = universeId,
		isPageVisible = props.isPageVisible,
		scrollingFrameRef = props.scrollingFrameRef,
		getCardState = props.getAgentAdCampaignCardState,
		isCreateDisabled = props.isAgentAdCampaignCreateDisabled,
		onOfferSelected = props.onAgentAdCampaignOfferSelected
	})
	local localToolActions = props.localToolActions or v5
	local emphasis = Foundation.Hooks.useTokens().Color.Content.Emphasis
	local messageText

	if turnState ~= nil then
		messageText = turnProjection.getFinalAssistantMessageText(turnState)
	end

	local v7

	if FFlagBuildCheckGamePermissions then
		v7 = React.useContext(ChatPermissionsContext)
	end

	local isPlaytestDisabled

	if v7 == nil then
		isPlaytestDisabled = false
	else
		isPlaytestDisabled = not v7.canEdit
	end

	local isPublishDisabled

	if v7 == nil then
		isPublishDisabled = false
	else
		isPublishDisabled = not v7.canPublish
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
			{ context = "chat_widget" }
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

		local v8 = false

		for _, v9 in segments do
			if v9.kind == "playtest_cta" then
				v8 = true
				break
			end
		end

		if not v8 then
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

	local v8 = nil

	if v and turnState ~= nil then
		v8 = (turnState.status == "failed" or turnState.stopReason == "error") and "failed"
			or (turnState.status == "cancelled" or turnState.stopReason == "cancelled") and "stopped"
			or v8
	end

	local v9

	if v then
		local v10

		if turnState == nil then
			v10 = false
		else
			v10 = not isDone
		end

		v9 = useTurnWorkTelemetry(isDone, v10, {
			universeId = turnFeedbackIds.universeId,
			placeId = turnFeedbackIds.placeId,
			conversationId = turnFeedbackIds.sessionId,
			messageId = turnFeedbackIds.sequenceId,
			turnId = turnFeedbackIds.turnId
		}, v8)
	else
		v9 = nil
	end

	if v then
		local v10 = false

		for _, v11 in segments do
			if v11.kind == "turn_work" then
				v10 = true
			end
		end

		React.useLayoutEffect(function(): nil
			if v9 ~= nil and not v10 then
				v9.setHeaderExpanded(false)
			end

			return nil
		end, { v9, v10 })
	end

	local v10 = 1
	local v11 = {}

	for _, segment in segments do
		local v12 = nil

		if segment.kind == "agent_message" or segment.kind == "activity_summary" or segment.kind == "client_tool" then
			v12 = renderWorkSegment(segment, v10, emphasis, props.clockBinding, localToolActions)
		elseif segment.kind == "turn_work" then
			v12 = React.createElement(TurnWorkSegment, {
				LayoutOrder = v10,
				segment = segment,
				isDone = isDone,
				markdownTextStyle = emphasis,
				clockBinding = props.clockBinding,
				localToolActions = localToolActions
			})
		elseif segment.kind == "playtest_cta" and onPlaytest ~= nil then
			if FFlagBuildExperiencePlaytestCardPublishCta then
				v12 = React.createElement(PlaytestCardSection, {
					LayoutOrder = v10,
					onPlaytest = onPlaytest2,
					onPublish = props.onPublish,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = isPlaytestDisabled,
					isPublishDisabled = isPublishDisabled,
					placeId = turnFeedbackIds.placeId,
					publishedVersionNumber = turnFeedbackIds.publishedVersionNumber
				})
			else
				v12 = React.createElement(PlaytestCompletedCard, {
					LayoutOrder = v10,
					onPlaytest = onPlaytest2,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = isPlaytestDisabled
				})
			end
		elseif segment.kind == "agent_ad_campaign_card" and FFlagBuildAgentAdCampaignCard then
			local v13 = v6[segment.toolCallId]
			local state = v13.state
			local v14

			if not (FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.campaignId == nil) then
				v14 = state
			end

			if v14 == nil then
				if segment.offers ~= nil and not v13.isPending then
					local createElement = React.createElement
					local v15 = {
						LayoutOrder = v10,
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

					v15.isCreatePending = isCreatePending
					local eligibilityError

					if
						FFlagBuildAgentAdCampaignRefreshEligibility
						and state ~= nil
						and state.eligibilityStatus ~= "loading"
					then
						eligibilityError = state.eligibilityStatus
					end

					v15.eligibilityError = eligibilityError

					v15.fundingType = v13.fundingType
					v15.containerRef = v13.cardRef
					v15.isCreateDisabled = v13.isCreateDisabled
					v15.onCreate = v13.onCreate
					v12 = createElement(AdUpsellCard, v15)
				end
			else
				local v15 = FFlagBuildExperienceAdsAndRobuxTelemetry and {
					context = "agent_card",
					isInExperience = game.GameId == 0 and "false" or "true",
					toolCallId = segment.toolCallId,
					state = v14.variant or "active"
				} or nil

				v12 = React.createElement(AdCampaignIsActiveCard, {
					LayoutOrder = v10,
					variant = v14.variant,
					campaignStartDate = v14.campaignStartDate,
					campaignEndDate = v14.campaignEndDate,
					isDisabled = props.onAgentAdCampaignActive == nil,
					onActivated = function()
						if FFlagBuildExperienceAdsAndRobuxTelemetry and v15 ~= nil then
							sendBuildExperienceEvent(
								"AD_CAMPAIGN_VIEW_CLICK",
								{ universeId = universeId, conversationId = sessionId },
								v15
							)
						end

						if props.onAgentAdCampaignActive ~= nil then
							props.onAgentAdCampaignActive()
						end
					end
				})
			end
		end

		if v12 == nil then
			continue
		end

		if FFlagBuildExperienceChatCardEmphasis then
			v12 = React.createElement(ChatCardEmphasisPositionProvider, {
				messageOrder = props.LayoutOrder or 0,
				segmentOrder = v10
			}, v12)
		end

		v11[segment.key] = v12
		v10 += 1
	end

	local createElement = React.createElement
	local v12 = { LayoutOrder = props.LayoutOrder, tag = "row gap-small size-full-0 auto-y" }

	local createElement2 = React.createElement

	local v13 = {
		Content = React.createElement(
			View,
			{
				LayoutOrder = 1,
				tag = "col gap-xlarge size-full-0 auto-y",
				testId = "ChatTurnBlock.Message.Content"
			},
			v11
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

	v13.Feedback = feedback
	local element = createElement(View, v12, {
		Message = createElement2(
			View,
			{
				LayoutOrder = 1,
				tag = "col gap-xsmall size-full-0 auto-y",
				testId = "ChatTurnBlock.Message"
			},
			v13
		)
	})

	if v9 == nil or turnState == nil then
		return element
	end

	return React.createElement(TurnWorkTelemetryContext.Provider, { value = v9 }, element)
end

return React.memo(ChatTurnBlock)
