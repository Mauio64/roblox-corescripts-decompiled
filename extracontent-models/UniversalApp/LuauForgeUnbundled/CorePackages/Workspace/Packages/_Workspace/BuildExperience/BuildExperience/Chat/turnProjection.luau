local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local FFlagBuildExperienceAnswerForm = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAnswerForm")
local turnDisplay = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/turnDisplay")
local FFlagBuildExperienceManageDevProduct = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceManageDevProduct")
local FFlagBuildAgentAdCampaignCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAgentAdCampaignCard")
local FFlagBuildExperienceToolDisplaySummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceToolDisplaySummary")
local getToolDisplaySummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/toolDisplaySummary").getToolDisplaySummary
local FFlagBuildExperienceStepList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceStepList")
local v5 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/stepSentences") else nil
local fFlagBuildExperienceThoughtStatus = CreatorAgentChat.FFlagBuildExperienceThoughtStatus
local getThoughtHeading = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/thoughtHeading").getThoughtHeading
local splitThought = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/thoughtHeading").splitThought

local publishToolUtils = CreatorAgentChat.PublishToolUtils

local v6 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/adCampaignEligibilityTool") else nil

local studioAskUserTool = CreatorAgentChat.StudioAskUserTool
local studioProposePlanTool = CreatorAgentChat.StudioProposePlanTool

local ASSISTANT_STOPPED_TEXT = turnDisplay.ASSISTANT_STOPPED_TEXT
local countToolCalls = turnDisplay.countToolCalls
local getAskUserActivityLabel = turnDisplay.getAskUserActivityLabel
local getLocalToolWaitSeconds = turnDisplay.getLocalToolWaitSeconds
local getSummaryToolActivity = turnDisplay.getSummaryToolActivity

local v7 = {
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {},
	devProductByToolCallId = {}
}

local function contentBlocksToText(items)
	local texts = {}

	for k, item in items do
		if item.type == "text" and typeof(item.text) == "string" then
			table.insert(texts, item.text)
		end
	end

	return table.concat(texts)
end

local function getAssistantMessageTexts(p2)
	local assistantMessageTexts = {}

	for k, v8 in p2.assistantMessageOrder do
		local assistantMessage = p2.assistantMessages[v8]

		if assistantMessage == nil then
			continue
		end

		local v9 = contentBlocksToText(assistantMessage)

		if v9 ~= "" then
			table.insert(assistantMessageTexts, v9)
		end
	end

	return assistantMessageTexts
end

local function makeTurnKey(p2, data)
	if data.turnKey ~= nil then
		return data.turnKey
	end

	local sessionId = data.sessionId or p2 == nil and "pending-session" or p2.sessionId
	local sequenceId

	if not (data.turnFeedbackIds == nil or typeof(data.turnFeedbackIds) == "function") then
		sequenceId = data.turnFeedbackIds.sequenceId
	end

	if sequenceId == nil then
		return sessionId
	end

	return `{sessionId}:{sequenceId}`
end

local function makeSegmentKey(p2, ...)
	local v8 = { p2 }

	for k, v9 in { ... } do
		table.insert(v8, (tostring(v9)))
	end

	return table.concat(v8, ":")
end

local function getSortedActivitySlotIndexes(p2)
	local sortedActivitySlotIndexes = {}

	for k in p2.activitySlots do
		table.insert(sortedActivitySlotIndexes, k)
	end

	table.sort(sortedActivitySlotIndexes)
	return sortedActivitySlotIndexes
end

local function makeTurnActivityItem(data, activitySlot)
	if fFlagBuildExperienceThoughtStatus and activitySlot.kind == "thought" then
		return { kind = "thought", text = activitySlot.text }
	end

	if activitySlot.kind ~= "tool_call" then
		return nil
	end

	local toolCall = data.toolCalls[activitySlot.toolCallId]
	local v8 = {
		kind = "tool_call",
		toolCallId = activitySlot.toolCallId,
		title = 0,
		status = 0,
		displaySummary = 0
	}
	local v9 = if toolCall then toolCall.title else nil
	v8.title = v9
	local v10 = if toolCall then toolCall.status else nil
	v8.status = v10

	local v11 = if FFlagBuildExperienceToolDisplaySummary and toolCall then getToolDisplaySummary(toolCall.title, toolCall.rawInput) else nil
	v8.displaySummary = v11
	return v8
end

local function makeAgentMessageSegment(p2, p3, p4, p5)
	if p3 == "" then
		return nil
	end

	return {
		kind = "agent_message",
		key = p2,
		text = p3,
		isError = p4,
		errorCode = p5
	}
end

local function hasHeadedThought(items): boolean
	for k, item in items do
		if item.kind == "thought" and splitThought(item.text).title ~= nil then
			return true
		end
	end

	return false
end

local function makeCompletedActivitySummary(turnActivityItems, segmentKey)
	if
		#turnActivityItems == 0
		or fFlagBuildExperienceThoughtStatus
		and countToolCalls(turnActivityItems) == 0
		and not (FFlagBuildExperienceStepList and hasHeadedThought(turnActivityItems))
	then
		return nil
	end

	return {
		kind = "activity_summary",
		key = segmentKey,
		summaryKind = "completed",
		summaryToolActivity = getSummaryToolActivity(turnActivityItems, "completed"),
		activityItems = turnActivityItems,
		actionCount = countToolCalls(turnActivityItems),
		isLoading = false
	}
end

local function getLatestThoughtHeading(turnActivityItems)
	for i = #turnActivityItems, 1, -1 do
		local item = turnActivityItems[i]

		if item.kind == "thought" then
			return getThoughtHeading(item.text)
		end
	end

	return nil
end

local function getRunningThoughtHeading(turnActivityItems)
	for i = #turnActivityItems, 1, -1 do
		local item = turnActivityItems[i]

		if item.kind == "tool_call" then
			if not v5.isActiveCall(item) then
				return nil
			end
		elseif item.kind == "thought" then
			local title = splitThought(item.text).title

			if title ~= nil then
				return title
			end
		end
	end

	return nil
end

local function makeActiveActivitySummary(list, p2, p3, p4, p5, p6, p7)
	if #list == 0 and not p2 then
		return nil
	end

	if p4 == nil then
		local summaryToolActivity = getSummaryToolActivity(list, "active")

		if FFlagBuildExperienceStepList and summaryToolActivity == nil then
			if p5 ~= true then
				p7 = nil
			end
		else
			p7 = summaryToolActivity
		end
	else
		p7 = nil
	end

	local v8 = FFlagBuildExperienceToolDisplaySummary

	if v8 then
		v8 = not (p7 == nil or p7.kind ~= "tool_call") and p7.displaySummary ~= nil
	end

	if fFlagBuildExperienceThoughtStatus and p4 == nil and p6 ~= nil and not v8 then
		p7 = nil
	else
		p6 = p4
	end

	if p6 == nil and p7 == nil then
		p6 = LocalizationStrings.CHAT_ASSISTANT_LOADING
	end

	return {
		kind = "activity_summary",
		key = p3,
		summaryKind = "active",
		label = p6,
		summaryToolActivity = p7,
		activityItems = list,
		isLoading = p2,
		isWaitingForLocalTool = p5
	}
end

local function countActionsInSegments(items)
	local total = 0

	for k, item in items do
		if item.kind == "activity_summary" then
			total += item.actionCount or countToolCalls(item.activityItems)
		end
	end

	return total
end

local function getAnsweredPromptsByToolCallId(data)
	local answeredPrompts = {}

	for k, v8 in studioAskUserTool.getAnsweredPromptsFromTurnState(data) do
		if v8.toolCallId == nil then
			continue
		end

		local toolCallId = v8.toolCallId

		if answeredPrompts[toolCallId] == nil then
			answeredPrompts[toolCallId] = {}
		end

		table.insert(answeredPrompts[toolCallId], v8)
	end

	return answeredPrompts
end

local function getCompletedPlansByToolCallId(data)
	local completedPlans = {}

	for k, v8 in studioProposePlanTool.getCompletedPlansFromTurnState(data) do
		if v8.toolCallId ~= nil then
			completedPlans[v8.toolCallId] = v8
		end
	end

	return completedPlans
end

local function makeClientToolSegment(p2, p3, p4, p5, p6, p7, p8, p9)
	return {
		kind = "client_tool",
		key = makeSegmentKey(p2, "client-tool", p3, p5),
		toolCallId = p3,
		callOrder = p4,
		isActive = p6,
		answerStackPrompt = p7,
		planProposal = p8,
		devProductProposal = p9
	}
end

local function makeAnswersSegment(p2, p3, answeredPrompts)
	local callOrder = answeredPrompts[1].callOrder or 0
	local answersSegment = {
		kind = "client_tool",
		key = makeSegmentKey(p2, "client-tool", p3, 1),
		toolCallId = p3,
		callOrder = callOrder,
		isActive = false,
		answerStackPrompt = nil,
		planProposal = nil,
		devProductProposal = nil
	}

	answersSegment.answeredPrompts = answeredPrompts
	return answersSegment
end

local function projectAskUserSegments(p2, p3, toolCallId, p4, p5)
	local toolCall = p2.toolCalls[toolCallId]

	if toolCall == nil then
		return {}
	end

	local result = {}
	local v8 = p4[toolCallId]

	if v8 == nil or not (#v8 > 0) then
		local questionsFromToolCall = studioAskUserTool.extractQuestionsFromToolCall(toolCall)
		local v9 = p5.askUserByToolCallId[toolCallId]

		if questionsFromToolCall == nil or v9 == nil then
			return result
		end

		for k, v10 in questionsFromToolCall do
			local selection = v9.selections[k]
			local v11 = k == v9.currentIndex and not p5.submittedToolCallIds[toolCallId]

			if v11 then
				local callOrder = v9.callOrder

				local v13 = if selection ~= nil then selection.selectedOptionId else nil
				local v14 = if selection ~= nil then selection.customResponseText else nil
				local v12 = {
					question = v10,
					selectedOptionId = v13,
					customResponseText = v14,
					toolCallId = toolCallId,
					callOrder = v9.callOrder,
					isLastQuestion = #questionsFromToolCall <= k
				}
				table.insert(result, {
					kind = "client_tool",
					key = makeSegmentKey(p3, "client-tool", toolCallId, k),
					toolCallId = toolCallId,
					callOrder = callOrder,
					isActive = true,
					answerStackPrompt = v12,
					planProposal = nil,
					devProductProposal = nil
				})
				break
			else
				if selection == nil then
					break
				end

				local callOrder = v9.callOrder
				local v12 = {
					question = v10,
					selectedOptionId = selection.selectedOptionId,
					customResponseText = selection.customResponseText,
					toolCallId = toolCallId,
					callOrder = v9.callOrder,
					isLastQuestion = #questionsFromToolCall <= k
				}
				table.insert(result, {
					kind = "client_tool",
					key = makeSegmentKey(p3, "client-tool", toolCallId, k),
					toolCallId = toolCallId,
					callOrder = callOrder,
					isActive = false,
					answerStackPrompt = v12,
					planProposal = nil,
					devProductProposal = nil
				})
			end
		end

		if
			not FFlagBuildExperienceAnswerForm
			or not p5.submittedToolCallIds[toolCallId]
			or v9.isSubmitting
			or not (#result > 0)
		then
			return result
		end

		local answerStackPrompts = {}

		for k, v10 in result do
			table.insert(answerStackPrompts, v10.answerStackPrompt)
		end

		local callOrder = answerStackPrompts[1].callOrder or 0
		local v10 = {
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", toolCallId, 1),
			toolCallId = toolCallId,
			callOrder = callOrder,
			isActive = false,
			answerStackPrompt = nil,
			planProposal = nil,
			devProductProposal = nil
		}

		v10.answeredPrompts = answerStackPrompts
		return { v10 }
	elseif FFlagBuildExperienceAnswerForm then
		local callOrder = v8[1].callOrder or 0
		local v9 = {
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", toolCallId, 1),
			toolCallId = toolCallId,
			callOrder = callOrder,
			isActive = false,
			answerStackPrompt = nil,
			planProposal = nil,
			devProductProposal = nil
		}

		v9.answeredPrompts = v8
		return { v9 }
	else
		for k, v9 in v8 do
			local callOrder = v9.callOrder or k
			table.insert(result, {
				kind = "client_tool",
				key = makeSegmentKey(p3, "client-tool", toolCallId, k),
				toolCallId = toolCallId,
				callOrder = callOrder,
				isActive = false,
				answerStackPrompt = v9,
				planProposal = nil,
				devProductProposal = nil
			})
		end

		return result
	end
end

local function projectPlanSegments(p2, p3, p4, p5, p6)
	local toolCall = p2.toolCalls[p4]

	if toolCall == nil then
		return {}
	end

	local v8 = p5[p4]

	if v8 ~= nil then
		local callOrder = v8.callOrder or 0
		return {
			{
				kind = "client_tool",
				key = makeSegmentKey(p3, "client-tool", p4, 1),
				toolCallId = p4,
				callOrder = callOrder,
				isActive = false,
				answerStackPrompt = nil,
				planProposal = v8,
				devProductProposal = nil
			}
		}
	end

	local v9 = p6.planByToolCallId[p4]
	local planFromToolCall = studioProposePlanTool.extractPlanFromToolCall(toolCall)

	if planFromToolCall == nil or v9 == nil then
		return {}
	end

	local v10 = {
		title = planFromToolCall.title,
		textContent = planFromToolCall.textContent,
		summary = planFromToolCall.summary,
		toolCallId = p4,
		callOrder = v9.callOrder,
		isAccepted = v9.isAccepted,
		feedbackText = v9.feedbackText
	}

	local v11 = not (v9.isAccepted == true or v9.feedbackText ~= nil) and not p6.submittedToolCallIds[p4]

	local callOrder = v9.callOrder
	return {
		{
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", p4, 1),
			toolCallId = p4,
			callOrder = callOrder,
			isActive = v11,
			answerStackPrompt = nil,
			planProposal = v10,
			devProductProposal = nil
		}
	}
end

local function projectDevProductSegments(p2, p3, p4, p5)
	if p2.toolCalls[p4] == nil then
		return {}
	end

	local v8 = p5.devProductByToolCallId[p4]

	if v8 == nil then
		return {}
	end

	local v9 = not (v8.isApproved == true or v8.isRejected == true) and not p5.submittedToolCallIds[p4]

	local callOrder = v8.callOrder
	return {
		{
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", p4, 1),
			toolCallId = p4,
			callOrder = callOrder,
			isActive = v9,
			answerStackPrompt = nil,
			planProposal = nil,
			devProductProposal = v8
		}
	}
end

local function projectLocalToolSegments(data, p2, toolCallId, answeredPromptsByToolCallId, completedPlansByToolCallId, p3)
	local v8 = projectAskUserSegments(data, p2, toolCallId, answeredPromptsByToolCallId, p3)

	if #v8 > 0 then
		return v8
	end

	local v9 = projectPlanSegments(data, p2, toolCallId, completedPlansByToolCallId, p3)

	if #v9 > 0 then
		return v9
	end

	if FFlagBuildExperienceManageDevProduct then
		return projectDevProductSegments(data, p2, toolCallId, p3)
	end

	return {}
end

local function getActiveAskUserActivityLabel(data, toolCallId, p2)
	local v8 = p2.askUserByToolCallId[toolCallId]
	local toolCall = data.toolCalls[toolCallId]

	if v8 == nil or toolCall == nil then
		return nil
	end

	if p2.submittedToolCallIds[toolCallId] then
		return LocalizationStrings.CHAT_ASSISTANT_LOADING
	end

	local questionsFromToolCall = studioAskUserTool.extractQuestionsFromToolCall(toolCall)

	if questionsFromToolCall == nil then
		return nil
	end

	local v9 = questionsFromToolCall[v8.currentIndex]
	local v10 = v9 ~= nil and #v9.options or nil
	return getAskUserActivityLabel(#questionsFromToolCall, v10)
end

local function projectWorkSegments(data, p2, p3, p4)
	local result = {}
	local turnActivityItems = {}
	local v8 = nil
	local v9 = false

	local v10 = nil
	local answeredPromptsByToolCallId = getAnsweredPromptsByToolCallId(data)
	local completedPlansByToolCallId = getCompletedPlansByToolCallId(data)

	local v11 = nil

	local function flushActivity(p5, p6)
		local v12 = if FFlagBuildExperienceStepList then v11 else nil
		local segmentKey = makeSegmentKey(
			p2,
			v12 == nil and p5 and "activity-trailing" or "activity",
			v12 or p6 or #result + 1
		)
		local v13

		if p4 and p5 then
			local v15 = turnActivityItems

			local v17 = v8
			local v18 = v9
			local v19

			if FFlagBuildExperienceStepList then
				v19 = getRunningThoughtHeading(turnActivityItems)
			elseif fFlagBuildExperienceThoughtStatus then
				v19 = getLatestThoughtHeading(turnActivityItems)
			end

			v13 = makeActiveActivitySummary(v15, true, segmentKey, v17, v18, v19, v10)
		else
			v13 = makeCompletedActivitySummary(turnActivityItems, segmentKey)
		end

		if v13 ~= nil then
			table.insert(result, v13)
		end

		turnActivityItems = {}
		v11 = nil
		v8 = nil
		v9 = false
		v10 = nil
	end

	local v12 = contentBlocksToText(data.pendingAgentMessageContent)
	local v13 = false
	local function emitPendingAgentMessage()
		v13 = true

		if v12 == "" then
			return
		end

		flushActivity(false, data.pendingAgentMessageSequenceIndex)
		local v14

		if data.pendingAgentMessageSequenceIndex == nil then
			v14 = makeSegmentKey(p2, "pending-agent-message")
		else
			v14 = makeSegmentKey(p2, "agent-message", data.pendingAgentMessageSequenceIndex)
		end

		local v16 = v12 ~= "" and {
			kind = "agent_message",
			key = v14,
			text = v12,
			isError = nil,
			errorCode = nil
		} or nil

		if v16 ~= nil then
			table.insert(result, v16)
		end
	end

	local v14 = {}

	for k in data.activitySlots do
		table.insert(v14, k)
	end

	table.sort(v14)

	for k, v15 in v14 do
		local pendingAgentMessageSequenceIndex = data.pendingAgentMessageSequenceIndex

		if
			fFlagBuildExperienceThoughtStatus
			and not v13
			and pendingAgentMessageSequenceIndex ~= nil
			and pendingAgentMessageSequenceIndex < v15
		then
			emitPendingAgentMessage()
		end

		local activitySlot = data.activitySlots[v15]

		if activitySlot.kind == "agent_message" then
			flushActivity(false, v15)

			local segmentKey = makeSegmentKey(p2, "agent-message", v15)
			local text = activitySlot.text
			local v16 = text ~= "" and {
				kind = "agent_message",
				key = segmentKey,
				text = text,
				isError = nil,
				errorCode = nil
			} or nil

			if v16 ~= nil then
				table.insert(result, v16)
			end
		elseif fFlagBuildExperienceThoughtStatus and activitySlot.kind == "thought" then
			local turnActivityItem = makeTurnActivityItem(data, activitySlot)

			if turnActivityItem ~= nil then
				table.insert(turnActivityItems, turnActivityItem)
				v11 = v11 or v15
			end
		elseif activitySlot.kind == "tool_call" then
			local v16 = projectLocalToolSegments(
				data,
				p2,
				activitySlot.toolCallId,
				answeredPromptsByToolCallId,
				completedPlansByToolCallId,
				p3
			)

			if #v16 > 0 then
				flushActivity(false, v15)

				for k2, v17 in v16 do
					table.insert(result, v17)

					if v17.isActive then
						v9 = true
					end
				end

				if p4 then
					local turnActivityItem = makeTurnActivityItem(data, activitySlot)

					if FFlagBuildExperienceStepList then
						v10 = turnActivityItem
					elseif turnActivityItem ~= nil then
						table.insert(turnActivityItems, turnActivityItem)
					end

					v8 = getActiveAskUserActivityLabel(data, activitySlot.toolCallId, p3)
				end
			else
				local turnActivityItem = makeTurnActivityItem(data, activitySlot)

				if turnActivityItem ~= nil then
					table.insert(turnActivityItems, turnActivityItem)
					v11 = v11 or v15
				end
			end
		end
	end

	if not (fFlagBuildExperienceThoughtStatus and v13) then
		emitPendingAgentMessage()
	end

	flushActivity(true, nil)
	return result
end

local function makeTurnWorkSegment(p2, list, eventMetaBySequenceId, startSequenceId, endSequenceId, localToolWaitSeconds)
	if #list == 0 then
		return nil
	end

	local v8 = countActionsInSegments(list)
	local CHAT_TURN_ACTIVITY = nil
	local v9 = nil

	if eventMetaBySequenceId ~= nil and startSequenceId ~= nil and endSequenceId ~= nil then
		local v10 = eventMetaBySequenceId[startSequenceId]
		local v11 = eventMetaBySequenceId[endSequenceId]
		local emittedTime = if v10 ~= nil then v10.emittedTime else nil
		local emittedTime2 = if v11 ~= nil then v11.emittedTime else nil
		local dateTime

		if not (emittedTime == nil or emittedTime == "") then
			dateTime = DateTime.fromIsoDate(emittedTime)
		end

		local dateTime2

		if not (emittedTime2 == nil or emittedTime2 == "") then
			dateTime2 = DateTime.fromIsoDate(emittedTime2)
		end

		if dateTime ~= nil and dateTime2 ~= nil then
			v9 = (dateTime2.UnixTimestampMillis - dateTime.UnixTimestampMillis) / 1000

			if localToolWaitSeconds ~= nil then
				v9 = math.max(0, v9 - localToolWaitSeconds)
			end
		end
	end

	if v9 == nil and v8 == 0 then
		CHAT_TURN_ACTIVITY = LocalizationStrings.CHAT_TURN_ACTIVITY
	end

	return {
		kind = "turn_work",
		key = makeSegmentKey(p2, "work"),
		label = CHAT_TURN_ACTIVITY,
		segments = list,
		actionCount = v8,
		workedDurationSeconds = v9
	}
end

local function addTerminalAssistantMessageSegments(list, data, p2)
	for k, v8 in getAssistantMessageTexts(data) do
		local segmentKey = makeSegmentKey(p2, "terminal-agent-message", k)
		local v9 = v8 ~= "" and {
			kind = "agent_message",
			key = segmentKey,
			text = v8,
			isError = nil,
			errorCode = nil
		} or nil

		if v9 ~= nil then
			table.insert(list, v9)
		end
	end
end

local function addAgentAdCampaignCardSegments(list, data, p2)
	local v8 = {}

	local toolCallIdSet = {}

	for k in data.activitySlots do
		table.insert(v8, k)
	end

	table.sort(v8)

	for k, v9 in v8 do
		local activitySlot = data.activitySlots[v9]

		if activitySlot.kind ~= "tool_call" then
			continue
		end

		local toolCall = data.toolCalls[activitySlot.toolCallId]

		if not v6.isCompletedEligibilityToolCall(toolCall) or toolCallIdSet[toolCall.toolCallId] then
			continue
		end

		toolCallIdSet[toolCall.toolCallId] = true
		local decodeCompletedEligibility = v6.decodeCompletedEligibility(toolCall)
		local cardOffers = v6.getCardOffers(decodeCompletedEligibility)

		table.insert(list, {
			kind = "agent_ad_campaign_card",
			key = makeSegmentKey(p2, "ad-campaign", toolCall.toolCallId),
			toolCallId = toolCall.toolCallId,
			availableCreditsSnapshot = decodeCompletedEligibility == nil and 0 or decodeCompletedEligibility.freeCreditsRemaining,
			offers = cardOffers,
			shouldCheckCampaignStatus = decodeCompletedEligibility == nil or cardOffers ~= nil
		})
	end
end

local function projectTurnSegments(data, data2, p2)
	local v8

	if data2.turnKey == nil then
		v8 = data2.sessionId or data == nil and "pending-session" or data.sessionId
		local sequenceId

		if not (data2.turnFeedbackIds == nil or typeof(data2.turnFeedbackIds) == "function") then
			sequenceId = data2.turnFeedbackIds.sequenceId
		end

		if sequenceId ~= nil then
			v8 = `{v8}:{sequenceId}`
		end
	else
		v8 = data2.turnKey
	end

	local v9 = {}
	local v10 = projectWorkSegments(data, v8, p2, not data.isDone)
	local localToolWaitSeconds = getLocalToolWaitSeconds(data)
	local turnWorkSegment = makeTurnWorkSegment(
		v8,
		v10,
		data.eventMetaBySequenceId,
		data2.startSequenceId,
		data2.endSequenceId,
		localToolWaitSeconds
	)

	if turnWorkSegment ~= nil then
		table.insert(v9, turnWorkSegment)
	end

	addTerminalAssistantMessageSegments(v9, data, v8)

	if FFlagBuildAgentAdCampaignCard then
		addAgentAdCampaignCardSegments(v9, data, v8)
	end

	if data.status == "failed" or data.stopReason == "error" then
		local CHAT_ASSISTANT_RESPONSE_FAILED = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED
		local errorCode = data.errorCode
		local segmentKey = makeSegmentKey(v8, "failure")
		local v11 = CHAT_ASSISTANT_RESPONSE_FAILED ~= "" and {
			kind = "agent_message",
			key = segmentKey,
			text = CHAT_ASSISTANT_RESPONSE_FAILED,
			isError = true,
			errorCode = errorCode
		} or nil

		if v11 ~= nil then
			table.insert(v9, v11)
		end
	elseif data.status == "cancelled" or data.stopReason == "cancelled" then
		local segmentKey = makeSegmentKey(v8, "cancelled")
		local v12 = ASSISTANT_STOPPED_TEXT ~= "" and {
			kind = "agent_message",
			key = segmentKey,
			text = ASSISTANT_STOPPED_TEXT,
			isError = nil,
			errorCode = nil
		} or nil

		if v12 ~= nil then
			table.insert(v9, v12)
		end
	end

	if
		data.isDone
		and publishToolUtils.includesPublishPlaceTool(data)
		and data2.showPlaytestCta == true
	then
		table.insert(v9, {
			kind = "playtest_cta",
			key = makeSegmentKey(v8, "playtest-cta")
		})
	end

	return v9
end

return {
	getFinalAssistantMessageText = function(p2)
		local assistantMessageTexts = getAssistantMessageTexts(p2)
		return assistantMessageTexts[#assistantMessageTexts]
	end,
	projectActiveTurnSegments = function(p2, options)
		local v10 = if options and options.optimisticLocalTools then options.optimisticLocalTools else v7
		return projectTurnSegments(p2, options or {}, v10)
	end,
	projectLoadingTurnSegments = function(data)
		local v8

		if data == nil then
			v8 = "loading"
		elseif data.turnKey == nil then
			v8 = data.sessionId or "pending-session"
			local sequenceId

			if not (data.turnFeedbackIds == nil or typeof(data.turnFeedbackIds) == "function") then
				sequenceId = data.turnFeedbackIds.sequenceId
			end

			if sequenceId ~= nil then
				v8 = `{v8}:{sequenceId}`
			end
		else
			v8 = data.turnKey
		end

		local activeActivitySummary = makeActiveActivitySummary(
			{},
			true,
			makeSegmentKey(v8, "activity-trailing"),
			nil
		)
		local activeActivitySummaries = {}

		if activeActivitySummary ~= nil then
			table.insert(activeActivitySummaries, activeActivitySummary)
		end

		local v9

		if #activeActivitySummaries ~= 0 then
			local v10 = countActionsInSegments(activeActivitySummaries)

			local v11 = nil

			local v12 = if v11 == nil and v10 == 0 then LocalizationStrings.CHAT_TURN_ACTIVITY else nil

			v9 = {
				kind = "turn_work",
				key = makeSegmentKey(v8, "work"),
				label = v12,
				segments = activeActivitySummaries,
				actionCount = v10,
				workedDurationSeconds = v11
			}
		end

		if v9 == nil then
			return {}
		end

		return { v9 }
	end,
	projectSetupErrorSegments = function(p2, data)
		local v8

		if data == nil then
			v8 = "setup-error"
		elseif data.turnKey == nil then
			v8 = data.sessionId or "pending-session"
			local sequenceId

			if not (data.turnFeedbackIds == nil or typeof(data.turnFeedbackIds) == "function") then
				sequenceId = data.turnFeedbackIds.sequenceId
			end

			if sequenceId ~= nil then
				v8 = `{v8}:{sequenceId}`
			end
		else
			v8 = data.turnKey
		end

		return {
			{
				kind = "agent_message",
				key = makeSegmentKey(v8, "setup-error"),
				text = p2
			}
		}
	end
}
