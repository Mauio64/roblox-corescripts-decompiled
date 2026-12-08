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
local v6 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/localToolSteps") else nil
local v7 = if FFlagBuildExperienceStepList then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/devProductCall") else nil
local fFlagBuildExperienceThoughtStatus = CreatorAgentChat.FFlagBuildExperienceThoughtStatus
local getThoughtHeading = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/thoughtHeading").getThoughtHeading
local splitThought = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/thoughtHeading").splitThought

local publishToolUtils = CreatorAgentChat.PublishToolUtils

local v8 = if FFlagBuildAgentAdCampaignCard then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/adCampaignEligibilityTool") else nil

local studioAskUserTool = CreatorAgentChat.StudioAskUserTool
local studioProposePlanTool = CreatorAgentChat.StudioProposePlanTool

local ASSISTANT_STOPPED_TEXT = turnDisplay.ASSISTANT_STOPPED_TEXT
local countToolCalls = turnDisplay.countToolCalls
local getAskUserActivityLabel = turnDisplay.getAskUserActivityLabel
local getLocalToolWaitSeconds = turnDisplay.getLocalToolWaitSeconds
local getSummaryToolActivity = turnDisplay.getSummaryToolActivity

local v9 = {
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

	for k, v10 in p2.assistantMessageOrder do
		local assistantMessage = p2.assistantMessages[v10]

		if assistantMessage == nil then
			continue
		end

		local v11 = contentBlocksToText(assistantMessage)

		if v11 ~= "" then
			table.insert(assistantMessageTexts, v11)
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
	local v10 = { p2 }

	for k, v11 in { ... } do
		table.insert(v10, (tostring(v11)))
	end

	return table.concat(v10, ":")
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
	local v10 = {
		kind = "tool_call",
		toolCallId = activitySlot.toolCallId,
		title = 0,
		status = 0,
		displaySummary = 0
	}
	local v11 = if toolCall then toolCall.title else nil
	v10.title = v11
	local v12 = if toolCall then toolCall.status else nil
	v10.status = v12

	local v13 = if FFlagBuildExperienceToolDisplaySummary and toolCall then getToolDisplaySummary(toolCall.title, toolCall.rawInput) else nil
	v10.displaySummary = v13
	return v10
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

local function makeCompletedActivitySummary(list, segmentKey, p2, p3)
	if
		#list == 0
		or fFlagBuildExperienceThoughtStatus
		and countToolCalls(list) == 0
		and not (FFlagBuildExperienceStepList and hasHeadedThought(list))
	then
		return nil
	end

	return {
		kind = "activity_summary",
		key = segmentKey,
		summaryKind = "completed",
		summaryToolActivity = getSummaryToolActivity(list, "completed"),
		activityItems = list,
		actionCount = countToolCalls(list),
		isLoading = FFlagBuildExperienceStepList and p2,
		localToolSteps = p3
	}
end

local function getLatestThoughtHeading(list)
	for i = #list, 1, -1 do
		local item = list[i]

		if item.kind == "thought" then
			return getThoughtHeading(item.text)
		end
	end

	return nil
end

local function getRunningThoughtHeading(list, p2)
	for i = #list, 1, -1 do
		local item = list[i]

		if item.kind == "tool_call" then
			if p2 ~= nil and p2[item.toolCallId] ~= nil or not v5.isActiveCall(item) then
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

local function getItemsNamingTheHeader(items, p2)
	if p2 == nil then
		return items
	end

	local result = {}

	for k, item in items do
		local v10 = if item.kind == "tool_call" then p2[item.toolCallId] else nil

		if v10 == nil or v10.isWaiting then
			table.insert(result, item)
		end
	end

	return result
end

local function makeActiveActivitySummary(list, p2, p3, p4, p5, p6, p7, ignoresEarlierSteps)
	if #list == 0 and not p2 then
		return nil
	end

	local v10 = FFlagBuildExperienceStepList and #getItemsNamingTheHeader(list, p7) > 0

	if v10 and p5 ~= true then
		p4 = nil
	end

	local v11

	if p4 == nil then
		local v13 = if FFlagBuildExperienceStepList then getItemsNamingTheHeader(list, p7) else list
		v11 = getSummaryToolActivity(v13, "active")
	end

	local v12 = FFlagBuildExperienceToolDisplaySummary

	if v12 then
		v12 = not (v11 == nil or v11.kind ~= "tool_call") and v11.displaySummary ~= nil
	end

	if fFlagBuildExperienceThoughtStatus and p4 == nil and p6 ~= nil and not v12 then
		v11 = nil
	else
		p6 = p4
	end

	if p6 == nil and v11 == nil then
		p6 = LocalizationStrings.CHAT_ASSISTANT_LOADING
	end

	local v14 = if FFlagBuildExperienceStepList then not (p4 == nil) or ignoresEarlierSteps == true and not v10 else nil

	if not FFlagBuildExperienceStepList then
		ignoresEarlierSteps = nil
	end

	return {
		kind = "activity_summary",
		key = p3,
		summaryKind = "active",
		label = p6,
		summaryToolActivity = v11,
		activityItems = list,
		isLoading = p2,
		isWaitingForLocalTool = p5,
		localToolSteps = p7,
		hasLabelOverride = v14,
		ignoresEarlierSteps = ignoresEarlierSteps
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

	for k, v10 in studioAskUserTool.getAnsweredPromptsFromTurnState(data) do
		if v10.toolCallId == nil then
			continue
		end

		local toolCallId = v10.toolCallId

		if answeredPrompts[toolCallId] == nil then
			answeredPrompts[toolCallId] = {}
		end

		table.insert(answeredPrompts[toolCallId], v10)
	end

	return answeredPrompts
end

local function getCompletedPlansByToolCallId(data)
	local completedPlans = {}

	for k, v10 in studioProposePlanTool.getCompletedPlansFromTurnState(data) do
		if v10.toolCallId ~= nil then
			completedPlans[v10.toolCallId] = v10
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
	local v10 = p4[toolCallId]

	if v10 == nil or not (#v10 > 0) then
		local questionsFromToolCall = studioAskUserTool.extractQuestionsFromToolCall(toolCall)
		local v11 = p5.askUserByToolCallId[toolCallId]

		if questionsFromToolCall == nil or v11 == nil then
			return result
		end

		for k, v12 in questionsFromToolCall do
			local selection = v11.selections[k]
			local v13 = k == v11.currentIndex and not p5.submittedToolCallIds[toolCallId]

			if v13 then
				local callOrder = v11.callOrder

				local v15 = if selection ~= nil then selection.selectedOptionId else nil
				local v16 = if selection ~= nil then selection.customResponseText else nil
				local v14 = {
					question = v12,
					selectedOptionId = v15,
					customResponseText = v16,
					toolCallId = toolCallId,
					callOrder = v11.callOrder,
					isLastQuestion = #questionsFromToolCall <= k
				}
				table.insert(result, {
					kind = "client_tool",
					key = makeSegmentKey(p3, "client-tool", toolCallId, k),
					toolCallId = toolCallId,
					callOrder = callOrder,
					isActive = true,
					answerStackPrompt = v14,
					planProposal = nil,
					devProductProposal = nil
				})
				break
			else
				if selection == nil then
					break
				end

				local callOrder = v11.callOrder
				local v14 = {
					question = v12,
					selectedOptionId = selection.selectedOptionId,
					customResponseText = selection.customResponseText,
					toolCallId = toolCallId,
					callOrder = v11.callOrder,
					isLastQuestion = #questionsFromToolCall <= k
				}
				table.insert(result, {
					kind = "client_tool",
					key = makeSegmentKey(p3, "client-tool", toolCallId, k),
					toolCallId = toolCallId,
					callOrder = callOrder,
					isActive = false,
					answerStackPrompt = v14,
					planProposal = nil,
					devProductProposal = nil
				})
			end
		end

		if
			not FFlagBuildExperienceAnswerForm
			or not p5.submittedToolCallIds[toolCallId]
			or v11.isSubmitting
			or not (#result > 0)
		then
			return result
		end

		local answerStackPrompts = {}

		for k, v12 in result do
			table.insert(answerStackPrompts, v12.answerStackPrompt)
		end

		local callOrder = answerStackPrompts[1].callOrder or 0
		local v12 = {
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", toolCallId, 1),
			toolCallId = toolCallId,
			callOrder = callOrder,
			isActive = false,
			answerStackPrompt = nil,
			planProposal = nil,
			devProductProposal = nil
		}

		v12.answeredPrompts = answerStackPrompts
		return { v12 }
	elseif FFlagBuildExperienceAnswerForm then
		local callOrder = v10[1].callOrder or 0
		local v11 = {
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", toolCallId, 1),
			toolCallId = toolCallId,
			callOrder = callOrder,
			isActive = false,
			answerStackPrompt = nil,
			planProposal = nil,
			devProductProposal = nil
		}

		v11.answeredPrompts = v10
		return { v11 }
	else
		for k, v11 in v10 do
			local callOrder = v11.callOrder or k
			table.insert(result, {
				kind = "client_tool",
				key = makeSegmentKey(p3, "client-tool", toolCallId, k),
				toolCallId = toolCallId,
				callOrder = callOrder,
				isActive = false,
				answerStackPrompt = v11,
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

	local v10 = p5[p4]

	if v10 ~= nil then
		local callOrder = v10.callOrder or 0
		return {
			{
				kind = "client_tool",
				key = makeSegmentKey(p3, "client-tool", p4, 1),
				toolCallId = p4,
				callOrder = callOrder,
				isActive = false,
				answerStackPrompt = nil,
				planProposal = v10,
				devProductProposal = nil
			}
		}
	end

	local v11 = p6.planByToolCallId[p4]
	local planFromToolCall = studioProposePlanTool.extractPlanFromToolCall(toolCall)

	if planFromToolCall == nil or v11 == nil then
		return {}
	end

	local v12 = {
		title = planFromToolCall.title,
		isDefaultTitle = planFromToolCall.isDefaultTitle,
		textContent = planFromToolCall.textContent,
		summary = planFromToolCall.summary,
		toolCallId = p4,
		callOrder = v11.callOrder,
		isAccepted = v11.isAccepted,
		feedbackText = v11.feedbackText
	}
	local v13

	if v11.isAccepted == true or v11.feedbackText ~= nil then
		v13 = false
	else
		v13 = not p6.submittedToolCallIds[p4]
	end

	local callOrder = v11.callOrder
	return {
		{
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", p4, 1),
			toolCallId = p4,
			callOrder = callOrder,
			isActive = v13,
			answerStackPrompt = nil,
			planProposal = v12,
			devProductProposal = nil
		}
	}
end

local function projectDevProductSegments(p2, p3, p4, p5)
	if p2.toolCalls[p4] == nil then
		return {}
	end

	local v10 = p5.devProductByToolCallId[p4]

	if v10 == nil then
		return {}
	end

	local v11 = not (v10.isApproved == true or v10.isRejected == true) and not p5.submittedToolCallIds[p4]

	local callOrder = v10.callOrder
	return {
		{
			kind = "client_tool",
			key = makeSegmentKey(p3, "client-tool", p4, 1),
			toolCallId = p4,
			callOrder = callOrder,
			isActive = v11,
			answerStackPrompt = nil,
			planProposal = nil,
			devProductProposal = v10
		}
	}
end

local function projectLocalToolSegments(data, p2, toolCallId, answeredPromptsByToolCallId, completedPlansByToolCallId, p3)
	local v10 = projectAskUserSegments(data, p2, toolCallId, answeredPromptsByToolCallId, p3)

	if #v10 > 0 then
		return v10
	end

	local v11 = projectPlanSegments(data, p2, toolCallId, completedPlansByToolCallId, p3)

	if #v11 > 0 then
		return v11
	end

	if FFlagBuildExperienceManageDevProduct then
		return projectDevProductSegments(data, p2, toolCallId, p3)
	end

	return {}
end

local function getActiveAskUserActivityLabel(data, toolCallId, p2)
	local v10 = p2.askUserByToolCallId[toolCallId]
	local toolCall = data.toolCalls[toolCallId]

	if v10 == nil or toolCall == nil then
		return nil
	end

	if p2.submittedToolCallIds[toolCallId] then
		return LocalizationStrings.CHAT_ASSISTANT_LOADING
	end

	local questionsFromToolCall = studioAskUserTool.extractQuestionsFromToolCall(toolCall)

	if questionsFromToolCall == nil then
		return nil
	end

	local v11 = questionsFromToolCall[v10.currentIndex]
	local v12 = v11 ~= nil and #v11.options or nil
	return getAskUserActivityLabel(#questionsFromToolCall, v12)
end

local function isDevProductCall(p2)
	return FFlagBuildExperienceStepList and FFlagBuildExperienceManageDevProduct and v6.getDevProductToolName(p2) ~= nil
end

local function getDevProductStep(p2, p3, p4, p5)
	local fields = v7.getFields(p2)

	if fields == nil and p3 == nil and p2.status == "completed" then
		return { isWaiting = false, isFailed = true }
	end

	return v6.fromDevProduct(fields, p3, p4, p5)
end

local function projectWorkSegments(data, p2, p3, p4)
	local result = {}
	local v10 = {}
	local v11 = nil
	local v12 = false

	local v13 = FFlagBuildExperienceStepList and {} or nil
	local v14 = FFlagBuildExperienceStepList and {} or nil
	local v15 = nil
	local answeredPromptsByToolCallId = getAnsweredPromptsByToolCallId(data)
	local completedPlansByToolCallId = getCompletedPlansByToolCallId(data)

	local v16 = nil

	local function flushActivity(p5, p6)
		local v17 = if FFlagBuildExperienceStepList then v16 else nil
		local segmentKey = makeSegmentKey(
			p2,
			v17 == nil and p5 and "activity-trailing" or "activity",
			v17 or p6 or #result + 1
		)

		local v18 = if FFlagBuildExperienceStepList and v13 ~= nil and next(v13) ~= nil then v13 else nil
		local v19

		if p4 and p5 then
			local v21 = v10

			local v23 = v11
			local v24 = v12
			local v25

			if FFlagBuildExperienceStepList then
				v25 = getRunningThoughtHeading(v10, v18)
			elseif fFlagBuildExperienceThoughtStatus then
				v25 = getLatestThoughtHeading(v10)
			end

			v19 = makeActiveActivitySummary(v21, true, segmentKey, v23, v24, v25, v18, v15)
		else
			v19 = makeCompletedActivitySummary(v10, segmentKey, FFlagBuildExperienceStepList and p4, v18)
		end

		if v19 ~= nil then
			table.insert(result, v19)
		end

		if FFlagBuildExperienceStepList and v14 ~= nil then
			for k, v20 in v14 do
				table.insert(result, v20)
			end

			v14 = {}
			v13 = {}
		end

		if FFlagBuildExperienceStepList and v19 ~= nil and #getItemsNamingTheHeader(v10, v18) > 0 then
			v15 = nil
		end

		v10 = {}
		v16 = nil
		v11 = nil
		v12 = false
	end

	local v17 = contentBlocksToText(data.pendingAgentMessageContent)
	local v18 = false
	local function emitPendingAgentMessage()
		v18 = true

		if v17 == "" then
			return
		end

		flushActivity(false, data.pendingAgentMessageSequenceIndex)
		local v19

		if data.pendingAgentMessageSequenceIndex == nil then
			v19 = makeSegmentKey(p2, "pending-agent-message")
		else
			v19 = makeSegmentKey(p2, "agent-message", data.pendingAgentMessageSequenceIndex)
		end

		local v21 = v17 ~= "" and {
			kind = "agent_message",
			key = v19,
			text = v17,
			isError = nil,
			errorCode = nil
		} or nil

		if v21 ~= nil then
			table.insert(result, v21)
		end
	end

	local v19 = {}

	for k in data.activitySlots do
		table.insert(v19, k)
	end

	table.sort(v19)

	for k, v20 in v19 do
		local pendingAgentMessageSequenceIndex = data.pendingAgentMessageSequenceIndex

		if
			fFlagBuildExperienceThoughtStatus
			and not v18
			and pendingAgentMessageSequenceIndex ~= nil
			and pendingAgentMessageSequenceIndex < v20
		then
			emitPendingAgentMessage()
		end

		local activitySlot = data.activitySlots[v20]

		if activitySlot.kind == "agent_message" then
			flushActivity(false, v20)

			local segmentKey = makeSegmentKey(p2, "agent-message", v20)
			local text = activitySlot.text
			local v21 = text ~= "" and {
				kind = "agent_message",
				key = segmentKey,
				text = text,
				isError = nil,
				errorCode = nil
			} or nil

			if v21 ~= nil then
				table.insert(result, v21)
			end
		elseif fFlagBuildExperienceThoughtStatus and activitySlot.kind == "thought" then
			local turnActivityItem = makeTurnActivityItem(data, activitySlot)

			if turnActivityItem ~= nil then
				table.insert(v10, turnActivityItem)
				v16 = v16 or v20
			end
		elseif activitySlot.kind == "tool_call" then
			local v21 = projectLocalToolSegments(
				data,
				p2,
				activitySlot.toolCallId,
				answeredPromptsByToolCallId,
				completedPlansByToolCallId,
				p3
			)

			local v22 = if FFlagBuildExperienceStepList then data.toolCalls[activitySlot.toolCallId] else nil
			local v23 = FFlagBuildExperienceStepList and FFlagBuildExperienceManageDevProduct and v6.getDevProductToolName(v22) ~= nil

			local v24 = FFlagBuildExperienceStepList

			if v24 then
				v24 = #v21 == 0 and (v23 or v6.getPromptToolName(v22) ~= nil)
			end

			local v25 = if FFlagBuildExperienceStepList and (v24 or #v21 > 0) then makeTurnActivityItem(data, activitySlot) else nil

			if v25 == nil then
				if #v21 > 0 then
					flushActivity(false, v20)

					for k2, v26 in v21 do
						table.insert(result, v26)

						if v26.isActive then
							v12 = true
						end
					end

					if p4 then
						local turnActivityItem = makeTurnActivityItem(data, activitySlot)

						if turnActivityItem ~= nil then
							table.insert(v10, turnActivityItem)
						end

						v11 = getActiveAskUserActivityLabel(data, activitySlot.toolCallId, p3)

						if FFlagBuildExperienceStepList then
							v15 = true
						end
					end
				else
					local turnActivityItem = makeTurnActivityItem(data, activitySlot)

					if turnActivityItem ~= nil then
						table.insert(v10, turnActivityItem)
						v16 = v16 or v20
					end
				end
			else
				local v26 = if v23 then v6.getDevProductToolName(v22) else v6.getPromptToolName(v22)

				if v26 ~= nil and v25.kind == "tool_call" then
					v25.title = v26
				end

				table.insert(v10, v25)
				v16 = v16 or v20

				local v27 = v13
				local v28

				if v23 then
					v28 = getDevProductStep(
						v22,
						v21[1],
						p4 and v5.isActiveCall(v25),
						p3.submittedToolCallIds[activitySlot.toolCallId] == true
					)
				elseif #v21 > 0 then
					v28 = v6.fromSegments(v21)
				else
					v28 = { isWaiting = v5.isActiveCall(v25) }
				end

				v27[activitySlot.toolCallId] = v28

				if v28.isFailed == true and v25.kind == "tool_call" then
					v25.status = "failed"
				end

				local v29 = {}

				for k2, v30 in v21 do
					if v30.isActive then
						v12 = true
					end

					if not v6.keepsCard(v30) then
						continue
					end

					local v31 = if v28.isWaiting then v14 else v29
					table.insert(v31, v30)
				end

				if p4 then
					v11 = getActiveAskUserActivityLabel(data, activitySlot.toolCallId, p3)
					v15 = true
				end

				if #v29 > 0 then
					flushActivity(false, v20)

					for k2, v30 in v29 do
						table.insert(result, v30)
					end
				end
			end
		end
	end

	if not (fFlagBuildExperienceThoughtStatus and v18) then
		emitPendingAgentMessage()
	end

	flushActivity(true, nil)
	return result
end

local function makeTurnWorkSegment(p2, list, eventMetaBySequenceId, startSequenceId, endSequenceId, localToolWaitSeconds)
	if #list == 0 then
		return nil
	end

	local v10 = countActionsInSegments(list)
	local CHAT_TURN_ACTIVITY = nil
	local v11 = nil

	if eventMetaBySequenceId ~= nil and startSequenceId ~= nil and endSequenceId ~= nil then
		local v12 = eventMetaBySequenceId[startSequenceId]
		local v13 = eventMetaBySequenceId[endSequenceId]
		local emittedTime = if v12 ~= nil then v12.emittedTime else nil
		local emittedTime2 = if v13 ~= nil then v13.emittedTime else nil
		local dateTime

		if not (emittedTime == nil or emittedTime == "") then
			dateTime = DateTime.fromIsoDate(emittedTime)
		end

		local dateTime2

		if not (emittedTime2 == nil or emittedTime2 == "") then
			dateTime2 = DateTime.fromIsoDate(emittedTime2)
		end

		if dateTime ~= nil and dateTime2 ~= nil then
			v11 = (dateTime2.UnixTimestampMillis - dateTime.UnixTimestampMillis) / 1000

			if localToolWaitSeconds ~= nil then
				v11 = math.max(0, v11 - localToolWaitSeconds)
			end
		end
	end

	if v11 == nil and v10 == 0 then
		CHAT_TURN_ACTIVITY = LocalizationStrings.CHAT_TURN_ACTIVITY
	end

	return {
		kind = "turn_work",
		key = makeSegmentKey(p2, "work"),
		label = CHAT_TURN_ACTIVITY,
		segments = list,
		actionCount = v10,
		workedDurationSeconds = v11
	}
end

local function addTerminalAssistantMessageSegments(list, data, p2)
	for k, v10 in getAssistantMessageTexts(data) do
		local segmentKey = makeSegmentKey(p2, "terminal-agent-message", k)
		local v11 = v10 ~= "" and {
			kind = "agent_message",
			key = segmentKey,
			text = v10,
			isError = nil,
			errorCode = nil
		} or nil

		if v11 ~= nil then
			table.insert(list, v11)
		end
	end
end

local function addAgentAdCampaignCardSegments(list, data, p2)
	local v10 = {}

	local toolCallIdSet = {}

	for k in data.activitySlots do
		table.insert(v10, k)
	end

	table.sort(v10)

	for k, v11 in v10 do
		local activitySlot = data.activitySlots[v11]

		if activitySlot.kind ~= "tool_call" then
			continue
		end

		local toolCall = data.toolCalls[activitySlot.toolCallId]

		if not v8.isCompletedEligibilityToolCall(toolCall) or toolCallIdSet[toolCall.toolCallId] then
			continue
		end

		toolCallIdSet[toolCall.toolCallId] = true
		local decodeCompletedEligibility = v8.decodeCompletedEligibility(toolCall)
		local cardOffers = v8.getCardOffers(decodeCompletedEligibility)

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
	local v10

	if data2.turnKey == nil then
		v10 = data2.sessionId or data == nil and "pending-session" or data.sessionId
		local sequenceId

		if not (data2.turnFeedbackIds == nil or typeof(data2.turnFeedbackIds) == "function") then
			sequenceId = data2.turnFeedbackIds.sequenceId
		end

		if sequenceId ~= nil then
			v10 = `{v10}:{sequenceId}`
		end
	else
		v10 = data2.turnKey
	end

	local v11 = {}
	local v12 = projectWorkSegments(data, v10, p2, not data.isDone)
	local localToolWaitSeconds = getLocalToolWaitSeconds(data)
	local turnWorkSegment = makeTurnWorkSegment(
		v10,
		v12,
		data.eventMetaBySequenceId,
		data2.startSequenceId,
		data2.endSequenceId,
		localToolWaitSeconds
	)

	if turnWorkSegment ~= nil then
		table.insert(v11, turnWorkSegment)
	end

	addTerminalAssistantMessageSegments(v11, data, v10)

	if FFlagBuildAgentAdCampaignCard then
		addAgentAdCampaignCardSegments(v11, data, v10)
	end

	if data.status == "failed" or data.stopReason == "error" then
		local CHAT_ASSISTANT_RESPONSE_FAILED = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED
		local errorCode = data.errorCode
		local segmentKey = makeSegmentKey(v10, "failure")
		local v13 = CHAT_ASSISTANT_RESPONSE_FAILED ~= "" and {
			kind = "agent_message",
			key = segmentKey,
			text = CHAT_ASSISTANT_RESPONSE_FAILED,
			isError = true,
			errorCode = errorCode
		} or nil

		if v13 ~= nil then
			table.insert(v11, v13)
		end
	elseif data.status == "cancelled" or data.stopReason == "cancelled" then
		local segmentKey = makeSegmentKey(v10, "cancelled")
		local v14 = ASSISTANT_STOPPED_TEXT ~= "" and {
			kind = "agent_message",
			key = segmentKey,
			text = ASSISTANT_STOPPED_TEXT,
			isError = nil,
			errorCode = nil
		} or nil

		if v14 ~= nil then
			table.insert(v11, v14)
		end
	end

	if
		data.isDone
		and publishToolUtils.includesPublishPlaceTool(data)
		and data2.showPlaytestCta == true
	then
		table.insert(v11, {
			kind = "playtest_cta",
			key = makeSegmentKey(v10, "playtest-cta")
		})
	end

	return v11
end

return {
	getFinalAssistantMessageText = function(p2)
		local assistantMessageTexts = getAssistantMessageTexts(p2)
		return assistantMessageTexts[#assistantMessageTexts]
	end,
	projectActiveTurnSegments = function(p2, options)
		local v12 = if options and options.optimisticLocalTools then options.optimisticLocalTools else v9
		return projectTurnSegments(p2, options or {}, v12)
	end,
	projectLoadingTurnSegments = function(data)
		local v10

		if data == nil then
			v10 = "loading"
		elseif data.turnKey == nil then
			v10 = data.sessionId or "pending-session"
			local sequenceId

			if not (data.turnFeedbackIds == nil or typeof(data.turnFeedbackIds) == "function") then
				sequenceId = data.turnFeedbackIds.sequenceId
			end

			if sequenceId ~= nil then
				v10 = `{v10}:{sequenceId}`
			end
		else
			v10 = data.turnKey
		end

		local activeActivitySummary = makeActiveActivitySummary(
			{},
			true,
			makeSegmentKey(v10, "activity-trailing"),
			nil
		)
		local activeActivitySummaries = {}

		if activeActivitySummary ~= nil then
			table.insert(activeActivitySummaries, activeActivitySummary)
		end

		local v11

		if #activeActivitySummaries ~= 0 then
			local v12 = countActionsInSegments(activeActivitySummaries)

			local v13 = nil

			local v14 = if v13 == nil and v12 == 0 then LocalizationStrings.CHAT_TURN_ACTIVITY else nil

			v11 = {
				kind = "turn_work",
				key = makeSegmentKey(v10, "work"),
				label = v14,
				segments = activeActivitySummaries,
				actionCount = v12,
				workedDurationSeconds = v13
			}
		end

		if v11 == nil then
			return {}
		end

		return { v11 }
	end,
	projectSetupErrorSegments = function(p2, data)
		local v10

		if data == nil then
			v10 = "setup-error"
		elseif data.turnKey == nil then
			v10 = data.sessionId or "pending-session"
			local sequenceId

			if not (data.turnFeedbackIds == nil or typeof(data.turnFeedbackIds) == "function") then
				sequenceId = data.turnFeedbackIds.sequenceId
			end

			if sequenceId ~= nil then
				v10 = `{v10}:{sequenceId}`
			end
		else
			v10 = data.turnKey
		end

		return {
			{
				kind = "agent_message",
				key = makeSegmentKey(v10, "setup-error"),
				text = p2
			}
		}
	end
}
