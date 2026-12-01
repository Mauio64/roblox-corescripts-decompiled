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
	local v = useActivitySummaryLabel2(segment)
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
	local id

	if v.runningKey == nil then
		id = `{data.agentMessageCount}:{v.labelSource}`
	else
		id = `{segment.key}:{v.runningKey}`
	end

	if ref.current == nil or ref.current.id ~= id then
		ref.current = { id = id, startedAt = clockBinding:getValue() }
	end

	local v3 = v.labelSource == chatConstants.ASSISTANT_LOADING_TEXT
	local takingLongerText = v.takingLongerText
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

				return formatTitleForDuration(
					localizationContext,
					label,
					math.max(0, (math.floor(p - current.startedAt)))
				)
			end)
		end, {
			data.isDone,
			doneText,
			label,
			v3,
			isWaitingForLocalTool,
			takingLongerText,
			v2,
			localizationContext,
			clockBinding
		})
	}
end

return useTurnWorkHeaderViewModel
