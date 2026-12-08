local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local chatConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatConstants")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local FFlagBuildExperiencePromptStallMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePromptStallMessage")
local activityLabelHelpers = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/activityLabelHelpers")
local useActivitySummaryLabel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useActivitySummaryLabel").useActivitySummaryLabel

local useStallState = activityLabelHelpers.useStallState

local function formatTitleForDuration(localizationContext, label, p2)
	if p2 < 60 then
		return localizationContext:Format(LocalizationStrings.CHAT_STEP_FOR_SECONDS, {
			TITLE = label,
			SECONDS = tostring(p2)
		})
	end

	return localizationContext:Format(LocalizationStrings.CHAT_STEP_FOR_MINUTES_SECONDS, {
		TITLE = label,
		MINUTES = tostring((math.floor(p2 / 60))),
		REM_SECONDS = tostring(p2 % 60)
	})
end

local function useTurnWorkHeaderViewModel(data)
	local segment = data.segment
	local v5 = useActivitySummaryLabel(segment, data.otherStep)
	local localizationContext = v5.localizationContext
	local label = v5.label
	local doneText = data.doneText
	local isWaitingForLocalTool = segment.isWaitingForLocalTool == true

	local v6 = if FFlagBuildExperiencePromptStallMessage then useStallState(segment, v5.labelSource, #v5.activityItems) else nil

	local clockBinding = data.clockBinding

	local ref = React.useRef(nil)

	local ref2 = React.useRef({})

	local v7 = if v5.stepId == nil then `{data.agentMessageCount}:{v5.labelSource}` else v5.stepId

	if v5.stepId == nil then
		table.clear(ref2.current)
	end

	if ref.current == nil or ref.current.id ~= v7 then
		local v9 = (if v5.stepId ~= nil then ref2.current[v7] else nil) or clockBinding:getValue()

		if v5.stepId ~= nil then
			ref2.current[v7] = v9
		end

		ref.current = { id = v7, startedAt = v9 }
	end

	local v8 = v5.labelSource == chatConstants.ASSISTANT_LOADING_TEXT and not v5.isStepRunning
	local takingLongerText = v5.takingLongerText
	local stillWorkingText = v5.stillWorkingText

	local v9 = v8 and v5.stepId == nil
	return {
		text = React.useMemo(function()
			if data.isDone then
				return doneText
			end

			return clockBinding:map(function(p2)
				if
					FFlagBuildExperiencePromptStallMessage
					and v8
					and not isWaitingForLocalTool
					and v6 ~= nil
					and takingLongerText ~= nil
				then
					local lastProgressAt = v6.lastProgressAt or p2
					v6.lastProgressAt = lastProgressAt

					if p2 - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
						return takingLongerText
					end
				end

				local current = ref.current

				if isWaitingForLocalTool then
					return label
				end

				local v10 = math.max(0, (math.floor(p2 - current.startedAt)))

				if v9 and math.floor(v10 / chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2 == 1 then
					return stillWorkingText
				end

				return formatTitleForDuration(localizationContext, label, v10)
			end)
		end, {
			data.isDone,
			doneText,
			label,
			v8,
			v9,
			isWaitingForLocalTool,
			takingLongerText,
			stillWorkingText,
			v6,
			localizationContext,
			clockBinding
		})
	}
end

return useTurnWorkHeaderViewModel
