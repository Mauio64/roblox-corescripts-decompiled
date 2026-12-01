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
	local v5 = useActivitySummaryLabel(segment)
	local localizationContext = v5.localizationContext
	local label = v5.label
	local doneText = data.doneText
	local isWaitingForLocalTool = segment.isWaitingForLocalTool == true

	local v6 = if FFlagBuildExperiencePromptStallMessage then useStallState(segment, v5.labelSource, #v5.activityItems) else nil

	local clockBinding = data.clockBinding

	local ref = React.useRef(nil)
	local v7

	if v5.runningKey == nil then
		v7 = `{data.agentMessageCount}:{v5.labelSource}`
	else
		v7 = `{segment.key}:{v5.runningKey}`
	end

	if ref.current == nil or ref.current.id ~= v7 then
		ref.current = { id = v7, startedAt = clockBinding:getValue() }
	end

	local v8 = v5.labelSource == chatConstants.ASSISTANT_LOADING_TEXT
	local takingLongerText = v5.takingLongerText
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

				return formatTitleForDuration(
					localizationContext,
					label,
					math.max(0, (math.floor(p2 - current.startedAt)))
				)
			end)
		end, {
			data.isDone,
			doneText,
			label,
			v8,
			isWaitingForLocalTool,
			takingLongerText,
			v6,
			localizationContext,
			clockBinding
		})
	}
end

return useTurnWorkHeaderViewModel
