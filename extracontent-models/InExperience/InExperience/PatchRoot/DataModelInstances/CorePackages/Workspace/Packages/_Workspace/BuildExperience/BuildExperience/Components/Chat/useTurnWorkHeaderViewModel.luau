local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

local chatConstants = require(BuildExperience.Chat.chatConstants)
require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local useActivitySummaryLabel = require(script.Parent.useActivitySummaryLabel)
local useActivitySummaryLabel2 = useActivitySummaryLabel.useActivitySummaryLabel

local useStallState = activityLabelHelpers.useStallState

local function formatTitleForDuration(localizationContext, label: string, p: number)
	if p < 60 then
		return localizationContext:Format(LocalizationStrings.CHAT_STEP_FOR_SECONDS, {
			TITLE = label,
			SECONDS = tostring(p)
		})
	end

	return localizationContext:Format(LocalizationStrings.CHAT_STEP_FOR_MINUTES_SECONDS, {
		TITLE = label,
		MINUTES = tostring((math.floor(p / 60))),
		REM_SECONDS = tostring(p % 60)
	})
end

local function useTurnWorkHeaderViewModel(data)
	local segment = data.segment
	local v = useActivitySummaryLabel2(segment, data.otherStep)
	local localizationContext = v.localizationContext
	local label = v.label
	local doneText = data.doneText
	local isWaitingForLocalTool = segment.isWaitingForLocalTool == true
	local v2

	if FFlagBuildExperiencePromptStallMessage then
		v2 = useStallState(segment, v.labelSource, #v.activityItems)
	else
		v2 = nil
	end

	local clockBinding = data.clockBinding

	local ref = React.useRef(nil)

	local ref2 = React.useRef({})
	local id

	if v.stepId == nil then
		id = `{data.agentMessageCount}:{v.labelSource}`
	else
		id = v.stepId
	end

	if v.stepId == nil then
		table.clear(ref2.current)
	end

	if ref.current == nil or ref.current.id ~= id then
		local v3

		if v.stepId ~= nil then
			v3 = ref2.current[id]
		end

		local startedAt = v3 or clockBinding:getValue()

		if v.stepId ~= nil then
			ref2.current[id] = startedAt
		end

		ref.current = { id = id, startedAt = startedAt }
	end

	local v3

	if v.labelSource == chatConstants.ASSISTANT_LOADING_TEXT then
		v3 = not v.isStepRunning
	else
		v3 = false
	end

	local takingLongerText = v.takingLongerText
	local stillWorkingText = v.stillWorkingText

	local v4 = v3 and v.stepId == nil
	return {
		text = React.useMemo(function()
			if data.isDone then
				return doneText
			end

			return clockBinding:map(function(p: number)
				if
					FFlagBuildExperiencePromptStallMessage
					and v3
					and not isWaitingForLocalTool
					and v2 ~= nil
					and takingLongerText ~= nil
				then
					local lastProgressAt = v2.lastProgressAt or p
					v2.lastProgressAt = lastProgressAt

					if p - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
						return takingLongerText
					end
				end

				local current = ref.current

				if isWaitingForLocalTool then
					return label
				end

				local v5 = math.max(0, (math.floor(p - current.startedAt)))

				if v4 and math.floor(v5 / chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2 == 1 then
					return stillWorkingText
				end

				return formatTitleForDuration(localizationContext, label, v5)
			end)
		end, {
			data.isDone,
			doneText,
			label,
			v3,
			v4,
			isWaitingForLocalTool,
			takingLongerText,
			stillWorkingText,
			v2,
			localizationContext,
			clockBinding
		})
	}
end

return useTurnWorkHeaderViewModel
