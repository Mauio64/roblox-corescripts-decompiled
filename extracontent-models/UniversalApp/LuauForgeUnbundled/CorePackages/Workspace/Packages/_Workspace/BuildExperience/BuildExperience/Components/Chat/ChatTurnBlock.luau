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

local FFlagBuildExperienceTurnWorkAnimation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceTurnWorkAnimation")
local v8 = FFlagBuildExperienceStepList and FFlagBuildExperienceTurnWorkAnimation
local v9 = if v8 then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/HeightReveal") else nil

local v10 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnWorkHeaderContainer") else nil

local v11 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnNamedStep") else nil
local v12 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useStepRows") else nil
local v13 = if v6 then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnStepCounter") else nil
local v14 = if v6 then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useTurnWorkTelemetry") else nil
local TurnWorkTelemetryContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/TurnWorkTelemetryContext")
local stepSentences = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/stepSentences")
local turnProjection = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/turnProjection")

local FFlagBuildExperienceChatAccordionScrollAnchor = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatAccordionScrollAnchor")
local FFlagBuildExperienceManageDevProduct = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceManageDevProduct")
local FFlagBuildAgentAdCampaignCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAgentAdCampaignCard")

local FFlagBuildAgentAdCampaignRefreshEligibility = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAgentAdCampaignRefreshEligibility")

local FFlagBuildExperiencePlaytestCardPublishCta = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePlaytestCardPublishCta")
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
local reportTurnActivityGap = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/reportTurnActivityGap")
local getMarkdownRendererProps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getMarkdownRendererProps")

local FFlagBuildExperienceMarkdownCommonMarkProfile = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMarkdownCommonMarkProfile")
local AgentPlanCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/AgentPlanCard")

local v15 = if FFlagBuildExperienceManageDevProduct then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/AgentDevProductCard") else nil

local AnswerStack = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AnswerStack/AnswerStack")
local OptionSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AnswerStack/OptionSelector")
local AgentTurnFeedback = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/AgentTurnFeedback")
local ChatUserMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatUserMessage")
local PlaytestCompletedCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/PlaytestCompletedCard")

local v16 = if FFlagBuildExperiencePlaytestCardPublishCta then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useIsPlaceVersionLive") else nil

local v17 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/AdUpsellCard") else nil

local v18 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/AdCampaignIsActiveCard") else nil

local v19 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useAgentAdCampaignTurnCards") else nil

local TurnActivitySummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/TurnActivitySummary")

local icon = Foundation.Icon
local text = Foundation.Text
local view = Foundation.View

local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local iconVariant = Foundation.Enums.IconVariant
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance
local markdownViewer = module3.Components.MarkdownViewer

local v20 = {}
local v21 = {}
local v22 = {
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
	local v23 = React.useCallback(function(callback2)
		if typeof(callback) == "function" then
			return callback(callback2)
		end

		if typeof(callback2) == "function" then
			callback2(constantSource)
		end

		return callback
	end, { callback })

	return SignalsReact.useSignalState(v23)
end

local function useIsChatReadOnly(): boolean
	if not FFlagBuildCheckGamePermissions then
		return false
	end

	local v23 = React.useContext(ChatPermissionsContext)
	return v23 ~= nil and not v23.canEditOnBuild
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
	local v23 = useLocalization({
		customAnswer = LocalizationStrings.ANSWER_STACK_CUSTOM_ANSWER,
		next = LocalizationStrings.ANSWER_STACK_NEXT,
		submit = LocalizationStrings.ANSWER_STACK_SUBMIT
	})
	local v24

	if FFlagBuildCheckGamePermissions then
		local v25 = React.useContext(ChatPermissionsContext)
		v24 = not (v25 == nil) and not v25.canEditOnBuild
	else
		v24 = false
	end

	local prompt = props.prompt
	local question = prompt.question
	local customResponseText = prompt.customResponseText
	local v25 = props.isActive == true and not v24
	local onAnswerSelected = if not v24 then props.onAnswerSelected else nil
	local v26 = question.responseType == "multi_select"
	local v27 = if prompt.isLastQuestion == false then v23.next else v23.submit
	local createElement = React.createElement
	local v29 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-medium size-full-0 auto-y",
		testId = `ChatTurnBlock.AnswerStack.{question.id}`
	}
	local v30 = {
		Question = React.createElement(text, {
			LayoutOrder = 1,
			Text = question.question,
			tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis"
		}),
		Answers = 0
	}
	local v31

	if customResponseText == nil then
		if #question.options > 0 then
			local createElement2 = React.createElement
			local v33 = {
				LayoutOrder = 2,
				options = question.options,
				selectedOptionId = prompt.selectedOptionId,
				selectionMode = v26 and "multi" or "single",
				confirmLabel = v27,
				isConfirmDisabled = 0,
				onConfirm = 0,
				testId = 0,
				onOptionSelected = 0
			}

			local selectedOptionId = prompt.selectedOptionId
			local v34

			if typeof(selectedOptionId) == "string" then
				v34 = true
			else
				v34 = typeof(selectedOptionId) == "table" and #selectedOptionId > 0
			end

			v33.isConfirmDisabled = not v34
			local v35 = if v26 and v25 then props.onAnswerConfirmed else nil
			v33.onConfirm = v35
			v33.testId = `AnswerStack.{question.id}`
			function v33.onOptionSelected(p2)
				if onAnswerSelected == nil then
					return
				end

				if v26 then
					if v25 then
						onAnswerSelected(question, p2)
					end
				elseif prompt.selectedOptionId == nil then
					onAnswerSelected(question, p2)
				end
			end

			v31 = createElement2(AnswerStack, v33)
		end
	else
		v31 = React.createElement(OptionSelector, {
			LayoutOrder = 2,
			title = v23.customAnswer,
			description = customResponseText,
			isSelected = true,
			testId = `AnswerStack.{question.id}.CustomAnswer`,
			onActivated = function() end
		})
	end

	v30.Answers = v31
	return createElement(view, v29, v30)
end

local function PlanProposalSection(props)
	local v23

	if FFlagBuildCheckGamePermissions then
		local v24 = React.useContext(ChatPermissionsContext)
		v23 = not (v24 == nil) and not v24.canEditOnBuild
	else
		v23 = false
	end

	local planProposal = props.planProposal
	local v24 = not (planProposal.isAccepted == true) and planProposal.feedbackText == nil

	if FFlagBuildExperienceStepList and not v24 then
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
			isBuildDisabled = not v24 or v23,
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
			{
				LayoutOrder = props.LayoutOrder,
				tag = "col gap-medium size-full-0 auto-y"
			},
			{
				Plan = element,
				Feedback = React.createElement(ChatUserMessage, {
					LayoutOrder = 2,
					message = {
						kind = "user_message",
						text = planProposal.feedbackText
					}
				})
			}
		)
	end
end

local function AgentMessageSegment(props)
	local v23 = useReactiveValue(props.segment.text)

	local v24 = useLocalization({
		assistantResponseFailed = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED,
		assistantStopped = LocalizationStrings.CHAT_ASSISTANT_STOPPED
	})

	local v25 = React.useContext(localizationRoactContext)

	if v23 == LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED then
		v23 = v24.assistantResponseFailed
	elseif v23 == LocalizationStrings.CHAT_ASSISTANT_STOPPED then
		v23 = v24.assistantStopped
	end

	if props.segment.errorCode ~= nil then
		v23 = v25:Format(LocalizationStrings.CHAT_ERROR_CODE_TEXT, {
			ERROR_CODE = props.segment.errorCode,
			ERROR_TEXT = v23
		})
	end

	local v26 = Foundation.Hooks.useTokens()
	local v27 = React.useMemo(function()
		return getMarkdownRendererProps(v26, props.markdownTextStyle)
	end, { v26, props.markdownTextStyle })

	if v23 == "" then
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
					style = v26.Color.System.Alert,
					testId = "ChatTurnBlock.ErrorMessage.Icon"
				}),
				Text = React.createElement(text, {
					LayoutOrder = 2,
					Text = v23,
					tag = "fill text-body-medium text-wrap text-align-x-left content-emphasis"
				})
			}
		)
	end

	return React.createElement(markdownViewer, {
		Markdown = v23,
		WrapperProps = {
			LayoutOrder = props.LayoutOrder,
			tag = "size-full-0 auto-y text-body-medium content-emphasis"
		},
		MarkdownRendererProps = v27,
		ParserProfile = FFlagBuildExperienceMarkdownCommonMarkProfile and "CommonMark" or nil
	})
end

local function PlaytestCardSection(props)
	local v24 = if props.onPublish ~= nil then props.placeId else nil
	local v25 = v16(v24, props.publishedVersionNumber)
	return React.createElement(PlaytestCompletedCard, {
		LayoutOrder = props.LayoutOrder,
		onPlaytest = props.onPlaytest,
		onPublish = props.onPublish,
		isPublishDisabled = v25 or props.isPublishDisabled == true,
		isPlaytestDisabled = props.isPlaytestDisabled,
		isLoading = props.isLoading
	})
end

local function DevProductProposalSection(props)
	local v23

	if FFlagBuildCheckGamePermissions then
		local v24 = React.useContext(ChatPermissionsContext)
		v23 = not (v24 == nil) and not v24.canEditOnBuild
	else
		v23 = false
	end

	local devProductProposal = props.devProductProposal
	local v24 = not (devProductProposal.isApproved == true) and devProductProposal.isRejected ~= true
	return React.createElement(
		view,
		{ LayoutOrder = props.LayoutOrder, tag = "col gap-medium size-full-0 auto-y" },
		{
			DevProduct = React.createElement(v15, {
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
				isActionDisabled = not v24,
				isReadOnly = v23,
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
			local v24 = {
				LayoutOrder = p2,
				devProductProposal = props.devProductProposal,
				onApprove = 0,
				onReject = 0
			}
			local v25 = if props.isActive then props2.onDevProductApprovedByToolCallId[props.toolCallId] else nil
			v24.onApprove = v25

			local v26 = if props.isActive then props2.onDevProductRejectedByToolCallId[props.toolCallId] else nil
			v24.onReject = v26
			return createElement(DevProductProposalSection, v24)
		else
			local createElement = React.createElement
			local v24 = {
				LayoutOrder = p2,
				planProposal = props.planProposal,
				onPlanAccepted = 0
			}
			local v25 = if props.isActive then props2.onPlanAcceptedByToolCallId[props.toolCallId] else nil
			v24.onPlanAccepted = v25
			return createElement(PlanProposalSection, v24)
		end
	else
		local createElement = React.createElement
		local v24 = {
			LayoutOrder = p2,
			prompt = props.answerStackPrompt,
			isActive = props.isActive,
			onAnswerSelected = 0,
			onAnswerConfirmed = 0
		}
		local v25 = if props.isActive then props2.onAnswerSelectedByToolCallId[props.toolCallId] else nil
		v24.onAnswerSelected = v25

		local v26 = if props.isActive then props2.onAnswerConfirmedByToolCallId[props.toolCallId] else nil
		v24.onAnswerConfirmed = v26
		return createElement(AnswerStackSection, v24)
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

		local v25 = if props ~= nil then props.startIndex else nil
		local v24 = {
			LayoutOrder = p3,
			segment = p2,
			startIndex = v25,
			isLastList = props == nil or props.isLastList,
			onRowCount = 0,
			openRows = 0,
			autoOpenRowId = 0,
			loadingRowId = 0,
			onToggleRow = 0,
			onNewestSummary = 0
		}
		local v26 = if props ~= nil then props.onRowCount else nil
		v24.onRowCount = v26
		local v27 = if props ~= nil then props.openRows else nil
		v24.openRows = v27
		local v28 = if props ~= nil then props.autoOpenRowId else nil
		v24.autoOpenRowId = v28
		local v29 = if props ~= nil then props.loadingRowId else nil
		v24.loadingRowId = v29
		local v30 = if props ~= nil then props.onToggleRow else nil
		v24.onToggleRow = v30
		local v31 = if props ~= nil then props.onNewestSummary else nil
		v24.onNewestSummary = v31
		return createElement(v7, v24)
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
			children[item.key] = React.createElement(v13, { segment = item })
		end
	end

	return React.createElement(React.Fragment, nil, children)
end

local function renderNamedSteps(items, onNamedStep)
	local children = {}

	for k, item in items do
		if item.kind == "activity_summary" then
			children[item.key] = React.createElement(v11, {
				segment = item,
				onNamedStep = onNamedStep
			})
		end
	end

	return React.createElement(React.Fragment, nil, children)
end

local function useStepListState(items, isDone)
	local state, setState = React.useState(nil)

	local isOpen = if not (state == nil or state.wasDone ~= isDone) then state.isOpen else nil
	local v23 = React.useCallback(function(p2)
		setState({ isOpen = p2, wasDone = isDone })
	end, { isDone })
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState({})
	local state4, setState4 = React.useState({})
	local state5, setState5 = React.useState({})
	local state6, setState6 = React.useState({})
	local v24 = React.useCallback(function(p2, p3)
		setState5(function(p4)
			local clone = table.clone(p4)
			clone[p2] = p3
			return clone
		end)
	end, {})
	local v25 = React.useCallback(function(p2, p3)
		setState6(function(p4)
			if p4[p2] == p3 then
				return p4
			end

			local clone = table.clone(p4)

			if p3 == nil then
				clone[p2] = nil

				return clone
			end

			clone[p2] = p3
			return clone
		end)
	end, {})
	local v26 = React.useCallback(function(p2, p3)
		setState3(function(p4)
			if p4[p2] == p3 then
				return p4
			end

			local clone = table.clone(p4)
			clone[p2] = p3
			return clone
		end)
	end, {})

	local v27 = React.useCallback(function(p2, data)
		setState4(function(p3)
			local v28 = p3[p2]

			if
				v28 == data
				or v28 ~= nil
				and data ~= nil
				and v28.key == data.key
				and v28.title == data.title
				and v28.isRunning == data.isRunning
				and v28.isFailed == data.isFailed
			then
				return p3
			end

			local clone = table.clone(p3)

			if data == nil then
				clone[p2] = nil

				return clone
			end

			clone[p2] = data
			return clone
		end)
	end, {})
	local count = 0
	local v28 = false
	local v29 = nil
	local v30 = {}
	local total = 0
	local v31 = nil
	local v32 = nil
	local v33 = 0
	local key = nil
	local v34 = nil

	for k, item in items do
		if item.kind == "agent_message" then
			count += 1
		elseif item.kind == "activity_summary" then
			v28 = v28 or item.summaryKind == "completed"

			local v35 = state4[item.key]

			if v35 == nil or not v35.isRunning and v29 ~= nil and v29.isRunning then
				v35 = v29
			end

			v30[item.key] = total
			local v36 = state6[item.key]

			if v36 ~= nil then
				v34 = `{item.key}:{v36}`
			end

			local v37 = state3[item.key] or 0

			if v37 > 0 then
				total += v37
				key = item.key
			end

			v33 = count
			v32 = v29
			v29 = v35
			v31 = item
		end
	end

	local v36 = if v31 == nil then v21 else v31.activityItems
	local v37 = useReactiveValue(v36)
	local v38 = v28 or stepSentences.hasSteps(v37)
	React.useLayoutEffect(function(): nil
		if v38 then
			setState2(true)
		end

		return nil
	end, { v38 })

	local v40 = not (v31 == nil) and (v31.isLoading or false)
	local v41 = useReactiveValue(v40)
	local v42 = nil

	if v31 ~= nil and not isDone then
		local headerStep = v12.getHeaderStep(v31, v41, state4[v31.key], v32)

		if headerStep ~= nil then
			v42 = `{headerStep.segmentKey}:{headerStep.key}`
		end
	end

	if isDone then
		v34 = nil
	end

	local v43 = if isOpen == nil then not isDone and state2 else isOpen

	return {
		headerSegment = v31,
		agentMessagesBeforeHeader = v33,
		otherStep = v32,
		onNamedStep = v27,
		userChoice = isOpen,
		setUserChoice = v23,
		isExpanded = v43,
		onRowCount = v26,
		startIndexByKey = v30,
		lastListKey = key,
		openRows = state5,
		autoOpenRowId = v34,
		loadingRowId = v42,
		onToggleRow = v24,
		onNewestSummary = v25
	}
end

local function buildWorkChildren(items, p2, props, props2)
	local v23 = 1
	local workChildren = {}

	for k, item in items do
		if not (not p2 or item.kind == "client_tool" and item.isActive) then
			continue
		end

		local v24 = renderWorkSegment(
			item,
			v23,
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

		if v24 == nil then
			continue
		end

		if FFlagBuildExperienceChatCardEmphasis then
			v24 = React.createElement(ChatCardEmphasisPositionProvider, { childOrder = v23 }, v24)
		end

		workChildren[item.key] = v24
		v23 += 1
	end

	return workChildren
end

local function renderWorkColumn(p2, p3)
	return {
		Work = React.createElement(view, {
			tag = {
				["col gap-xlarge size-full-0 auto-y"] = true,
				["padding-top-small"] = p3
			},
			testId = "ChatTurnBlock.TurnWork.Content"
		}, p2)
	}
end

local function TurnWorkSegment(props)
	local v23 = useReactiveValue(props.segment.label or "")
	local workedDurationSeconds = props.segment.workedDurationSeconds
	local v24

	if workedDurationSeconds ~= nil then
		v24 = math.max(0, (math.floor(workedDurationSeconds + 0.5)))
	end

	local actionCount = props.segment.actionCount or 0
	local v27

	if v24 == nil or not (v24 < 60) then
		if v24 == nil then
			if actionCount == 1 then
				v27 = LocalizationStrings.CHAT_ONE_TASK_COMPLETED
			else
				v27 = actionCount > 1 and {
					LocalizationStrings.CHAT_TASKS_COMPLETED,
					NUM_COMPLETED_TASKS = actionCount
				} or nil
			end
		else
			v27 = {
				LocalizationStrings.CHAT_WORKED_MINUTES_SECONDS,
				MINUTES = math.floor(v24 / 60),
				REM_SECONDS = v24 % 60
			}
		end
	else
		v27 = {
			LocalizationStrings.CHAT_WORKED_SECONDS,
			SECONDS = v24
		}
	end

	local v28 = useLocalization({
		summary = v27,
		turnActivity = LocalizationStrings.CHAT_TURN_ACTIVITY
	})

	if v24 == nil and not (actionCount > 0) then
		if v23 == LocalizationStrings.CHAT_TURN_ACTIVITY then
			v23 = v28.turnActivity
		end
	else
		v23 = v28.summary
	end

	local v29 = useReactiveValue(props.segment.segments)
	local state, setState = React.useState(false)
	local ref, v30

	if FFlagBuildExperienceChatAccordionScrollAnchor then
		ref = React.useRef(nil)
		v30 = React.useContext(ChatScrollAnchorContext)
	else
		v30 = nil
		ref = nil
	end

	local v31 = Foundation.Hooks.useTokens()

	local v32 = if FFlagBuildExperienceStepList then useStepListState(v29, props.isDone) else nil
	local headerSegment = if v32 ~= nil then v32.headerSegment else nil
	local v33

	if v32 == nil or headerSegment == nil then
		v33 = false
	else
		v33 = not v32.isExpanded and (props.isDone or v32.userChoice ~= nil)
	end

	local v34 = not v33
	local v35 = props.isDone and not FFlagBuildExperienceStepList
	local v36 = not props.isDone or state or FFlagBuildExperienceStepList

	local v37 = if v6 then React.useContext(TurnWorkTelemetryContext) else nil
	local setUserChoice = if v32 ~= nil then v32.setUserChoice else nil
	local useCallback = React.useCallback
	local function fn()
		if FFlagBuildExperienceChatAccordionScrollAnchor and v30 ~= nil and ref ~= nil then
			v30(ref.current)
		end

		if setUserChoice == nil then
			setState(function(p2): boolean
				return not p2
			end)

			return
		end

		if v37 ~= nil then
			v37.recordHeaderToggle(not v34)
		end

		setUserChoice(not v34)
	end

	local v40 = if FFlagBuildExperienceStepList then v34 else nil
	local v42 = useCallback(fn, {
		v30,
		setUserChoice,
		v40,
		if v6 then v37 else nil
	})

	if v6 then
		React.useEffect(function(): nil
			if v37 == nil or props.isDone then
				return nil
			end

			v37.setHeaderExpanded(headerSegment ~= nil and v34)

			return nil
		end, {
			v37,
			headerSegment ~= nil,
			v34,
			props.isDone
		})

		local v43 = not (headerSegment == nil) and v34

		React.useEffect(function()
			if v37 == nil or not v43 then
				return nil
			end

			v37.openHeaderSpan()
			return function()
				v37.closeHeaderSpan()
			end
		end, { v37, v43 })
	end

	local v43 = (v8 or not v36) and {} or buildWorkChildren(v29, v33, v32, props)

	local v44 = if v8 then buildWorkChildren(v29, false, v32, props) else nil
	local v45 = if v8 then buildWorkChildren(v29, true, v32, props) else nil
	local v46 = if v8 then next(v45) ~= nil else false

	local createElement = React.createElement
	local v48 = {
		LayoutOrder = props.LayoutOrder,
		tag = {
			["col size-full-0 auto-y"] = true,
			["gap-small"] = FFlagBuildExperienceStepList and not v8,
			["gap-medium"] = not FFlagBuildExperienceStepList
		},
		testId = "ChatTurnBlock.TurnWork"
	}
	local v50

	if v35 then
		local createElement2 = React.createElement
		local v52 = {
			LayoutOrder = 1,
			ref = ref,
			onActivated = v42,
			stateLayer = { affordance = stateLayerAffordance.None },
			tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
			testId = "ChatTurnBlock.TurnWork.Summary"
		}

		local createElement3 = React.createElement

		local v55 = if state then iconName.ChevronLargeDown else iconName.ChevronLargeRight
		v50 = createElement2(view, v52, {
			Chevron = createElement3(icon, {
				LayoutOrder = 1,
				name = v55,
				size = iconSize.XSmall,
				style = v31.Color.Content.Muted
			}),
			Label = React.createElement(text, {
				LayoutOrder = 2,
				Text = v23,
				tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
			})
		})
	end

	local v51

	if headerSegment ~= nil then
		local createElement2 = React.createElement
		local v53 = {
			LayoutOrder = 1,
			segment = headerSegment,
			isDone = props.isDone,
			doneText = v23,
			agentMessageCount = v32 == nil and 0 or v32.agentMessagesBeforeHeader,
			otherStep = 0,
			isExpanded = 0,
			onActivated = 0,
			summaryRef = 0,
			clockBinding = 0
		}
		local v54 = if v32 ~= nil then v32.otherStep else nil
		v53.otherStep = v54
		v53.isExpanded = v34
		v53.onActivated = v42
		v53.summaryRef = ref
		v53.clockBinding = props.clockBinding
		v51 = createElement2(v10, v53)
	end

	local v52

	if v8 then
		local createElement2 = React.createElement

		local v54 = {
			LayoutOrder = headerSegment == nil and 1 or 2,
			isOpen = not v33,
			isHeldOpen = v46,
			testId = "ChatTurnBlock.TurnWork.Reveal"
		}

		if v33 then
			if not v46 then
				v45 = v44
			end
		else
			v45 = v44
		end

		v52 = createElement2(v9, v54, renderWorkColumn(v45, headerSegment ~= nil))
	end

	local v53 = if not (v8 or not v36) and (not v33 or next(v43) ~= nil) then React.createElement(view, {
		LayoutOrder = (v35 or headerSegment ~= nil) and 2 or 1,
		tag = {
			["col gap-xlarge size-full-0 auto-y padding-left-large"] = v35,
			["col gap-xlarge size-full-0 auto-y"] = not v35
		},
		testId = "ChatTurnBlock.TurnWork.Content"
	}, v43) else nil

	local v54 = if FFlagBuildExperienceStepList and v32 ~= nil and not props.isDone then renderNamedSteps(v29, v32.onNamedStep) else nil

	local v55 = if v37 ~= nil then renderStepCounters(v29) else nil
	return createElement(view, v48, {
		Summary = v50,
		Header = v51,
		AnimatedWork = v52,
		Work = v53,
		NamedSteps = v54,
		StepCounters = v55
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

	local v23 = React.useMemo(function()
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
		local v24 = ref.current == nil
		local v25 = ref.current == nil and 0 or (now - ref.current) * 1000
		reportTurnActivityGap.log(v25, v24, universeId)
		ref.current = now
	end, { isDone, v23, universeId })

	local v24 = useReactiveValue(turn.turnFeedbackIds or v20)

	local v25 = not FFlagBuildAgentAdCampaignCard and {} or v19({
		segments = v23,
		sessionId = sessionId,
		universeId = universeId,
		isPageVisible = props.isPageVisible,
		scrollingFrameRef = props.scrollingFrameRef,
		getCardState = props.getAgentAdCampaignCardState,
		isCreateDisabled = props.isAgentAdCampaignCreateDisabled,
		onOfferSelected = props.onAgentAdCampaignOfferSelected
	})
	local localToolActions = props.localToolActions or v22
	local emphasis = Foundation.Hooks.useTokens().Color.Content.Emphasis

	local v26 = if turnState ~= nil then turnProjection.getFinalAssistantMessageText(turnState) else nil

	local v27 = if FFlagBuildCheckGamePermissions then React.useContext(ChatPermissionsContext) else nil
	local v28 = not (v27 == nil) and not v27.canEdit
	local v29 = not (v27 == nil) and not v27.canPublish

	local onPlaytest = props.onPlaytest
	local v30 = React.useCallback(function()
		sendBuildExperienceEvent(
			"PLAYTEST_CLICK",
			{
				universeId = v24.universeId,
				placeId = v24.placeId,
				conversationId = v24.sessionId,
				messageId = v24.sequenceId
			},
			{ context = "chat_widget" }
		)

		if onPlaytest ~= nil then
			onPlaytest()
		end
	end, { onPlaytest, v24 })

	local ref2 = React.useRef(false)
	React.useEffect(function()
		if ref2.current or onPlaytest == nil then
			return
		end

		local v31 = false

		for k, v33 in v23 do
			if v33.kind == "playtest_cta" then
				v31 = true
				break
			end
		end

		if not v31 then
			return
		end

		ref2.current = true
		sendBuildExperienceEvent("PLAYTEST_IMPRESSION", {
			universeId = v24.universeId,
			placeId = v24.placeId,
			conversationId = v24.sessionId,
			messageId = v24.sequenceId
		})
	end, { v23, onPlaytest, v24 })

	local v31 = nil

	if v6 and turnState ~= nil then
		v31 = (turnState.status == "failed" or turnState.stopReason == "error") and "failed"
			or (turnState.status == "cancelled" or turnState.stopReason == "cancelled") and "stopped"
			or v31
	end

	local v32

	if v6 then
		local v34 = not (turnState == nil) and not isDone
		v32 = v14(isDone, v34, {
			universeId = v24.universeId,
			placeId = v24.placeId,
			conversationId = v24.sessionId,
			messageId = v24.sequenceId,
			turnId = v24.turnId
		}, v31)
	else
		v32 = nil
	end

	if v6 then
		local v33 = false

		for k, v34 in v23 do
			if v34.kind == "turn_work" then
				v33 = true
			end
		end

		React.useLayoutEffect(function(): nil
			if v32 ~= nil and not v33 then
				v32.setHeaderExpanded(false)
			end

			return nil
		end, { v32, v33 })
	end

	local v33 = 1
	local v34 = {}

	for k, v35 in v23 do
		local v36 = nil

		if v35.kind == "agent_message" or v35.kind == "activity_summary" or v35.kind == "client_tool" then
			v36 = renderWorkSegment(v35, v33, emphasis, props.clockBinding, localToolActions)
		elseif v35.kind == "turn_work" then
			v36 = React.createElement(TurnWorkSegment, {
				LayoutOrder = v33,
				segment = v35,
				isDone = isDone,
				markdownTextStyle = emphasis,
				clockBinding = props.clockBinding,
				localToolActions = localToolActions
			})
		elseif v35.kind == "playtest_cta" and onPlaytest ~= nil then
			if FFlagBuildExperiencePlaytestCardPublishCta then
				v36 = React.createElement(PlaytestCardSection, {
					LayoutOrder = v33,
					onPlaytest = v30,
					onPublish = props.onPublish,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = v28,
					isPublishDisabled = v29,
					placeId = v24.placeId,
					publishedVersionNumber = v24.publishedVersionNumber
				})
			else
				v36 = React.createElement(PlaytestCompletedCard, {
					LayoutOrder = v33,
					onPlaytest = v30,
					isLoading = props.isPlaytestLoading,
					isPlaytestDisabled = v28
				})
			end
		elseif v35.kind == "agent_ad_campaign_card" and FFlagBuildAgentAdCampaignCard then
			local v37 = v25[v35.toolCallId]
			local state = v37.state

			local v38 = if not (FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.campaignId == nil) then state else nil

			if v38 == nil then
				if v35.offers ~= nil and not v37.isPending then
					local createElement = React.createElement
					local v40 = {
						LayoutOrder = v33,
						freePromotionsRemaining = v35.availableCreditsSnapshot,
						isCreatePending = 0,
						eligibilityError = 0,
						fundingType = 0,
						containerRef = 0,
						isCreateDisabled = 0,
						onCreate = 0
					}

					local v41 = if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil then state.eligibilityStatus == "loading" else nil
					v40.isCreatePending = v41

					local v42 = if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.eligibilityStatus ~= "loading" then state.eligibilityStatus else nil
					v40.eligibilityError = v42

					v40.fundingType = v37.fundingType
					v40.containerRef = v37.cardRef
					v40.isCreateDisabled = v37.isCreateDisabled
					v40.onCreate = v37.onCreate
					v36 = createElement(v17, v40)
				end
			else
				local v39 = FFlagBuildExperienceAdsAndRobuxTelemetry and {
					context = "agent_card",
					isInExperience = game.GameId == 0 and "false" or "true",
					toolCallId = v35.toolCallId,
					state = v38.variant or "active"
				} or nil

				v36 = React.createElement(v18, {
					LayoutOrder = v33,
					variant = v38.variant,
					campaignStartDate = v38.campaignStartDate,
					campaignEndDate = v38.campaignEndDate,
					isDisabled = props.onAgentAdCampaignActive == nil,
					onActivated = function()
						if FFlagBuildExperienceAdsAndRobuxTelemetry and v39 ~= nil then
							sendBuildExperienceEvent(
								"AD_CAMPAIGN_VIEW_CLICK",
								{ universeId = universeId, conversationId = sessionId },
								v39
							)
						end

						if props.onAgentAdCampaignActive ~= nil then
							props.onAgentAdCampaignActive()
						end
					end
				})
			end
		end

		if v36 == nil then
			continue
		end

		if FFlagBuildExperienceChatCardEmphasis then
			v36 = React.createElement(ChatCardEmphasisPositionProvider, {
				messageOrder = props.LayoutOrder or 0,
				segmentOrder = v33
			}, v36)
		end

		v34[v35.key] = v36
		v33 += 1
	end

	local createElement = React.createElement
	local v36 = {
		LayoutOrder = props.LayoutOrder,
		tag = "row gap-small size-full-0 auto-y"
	}

	local createElement2 = React.createElement

	local v40 = {
		Content = React.createElement(
			view,
			{
				LayoutOrder = 1,
				tag = "col gap-xlarge size-full-0 auto-y",
				testId = "ChatTurnBlock.Message.Content"
			},
			v34
		),
		Feedback = 0
	}

	local v41 = if isDone then React.createElement(AgentTurnFeedback, {
		LayoutOrder = 2,
		messageText = v26,
		turnFeedbackIds = v24,
		testId = "ChatTurnBlock.UserFeedback"
	}) else nil
	v40.Feedback = v41
	local element = createElement(view, v36, {
		Message = createElement2(
			view,
			{
				LayoutOrder = 1,
				tag = "col gap-xsmall size-full-0 auto-y",
				testId = "ChatTurnBlock.Message"
			},
			v40
		)
	})

	if v32 == nil or turnState == nil then
		return element
	end

	return React.createElement(TurnWorkTelemetryContext.Provider, { value = v32 }, element)
end

return React.memo(ChatTurnBlock)
