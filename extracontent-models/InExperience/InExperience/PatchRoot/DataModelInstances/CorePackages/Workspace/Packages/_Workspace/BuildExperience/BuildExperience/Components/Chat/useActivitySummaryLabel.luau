local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Localization2 = require(parent.Localization)
local LocalizationRoactContext = Localization2.LocalizationRoactContext

require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local useStepRows = require(script.Parent.useStepRows)

local useReactiveValue = activityLabelHelpers.useReactiveValue
local localizeStepLabel = useStepRows.localizeStepLabel
local useStepRows2 = useStepRows.useStepRows

local v = {}

return {
	useActivitySummaryLabel = function(data, p)
		local v2 = {
			assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
			assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
			assistantStillWorking = LocalizationStrings.CHAT_ASSISTANT_STILL_WORKING,
			assistantTakingLonger = 0,
			questionComposerAnswer = 0,
			questionMultiple = 0,
			questionSingle = 0,
			tool = 0
		}
		local assistantTakingLonger

		if FFlagBuildExperiencePromptStallMessage then
			assistantTakingLonger = LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER
		end

		v2.assistantTakingLonger = assistantTakingLonger

		v2.questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER
		v2.questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE
		v2.questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE
		v2.tool = LocalizationStrings.CHAT_TOOL
		local v3 = useLocalization(v2)

		local localizationContext = React.useContext(LocalizationRoactContext)
		local labelSource = useReactiveValue(data.label or "")

		local activityItems = useReactiveValue(data.activityItems or v)
		local v4 = useReactiveValue(data.isLoading or false)
		local v5 = useStepRows2(data)
		local v6 = {
			[LocalizationStrings.CHAT_ASSIGNING_TASKS] = v3.assigningTasks,
			[LocalizationStrings.CHAT_ASSISTANT_LOADING] = v3.assistantLoading,
			[LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = v3.questionComposerAnswer,
			[LocalizationStrings.CHAT_QUESTION_MULTIPLE] = v3.questionMultiple,
			[LocalizationStrings.CHAT_QUESTION_SINGLE] = v3.questionSingle
		}

		local headerStep = useStepRows.getHeaderStep(data, v4, useStepRows.getNamedStep(data.key, v5), p)
		local label

		if headerStep == nil then
			label = localizeStepLabel(labelSource, data.summaryToolActivity, v6, v3.tool, localizationContext)
		else
			label = headerStep.title
		end

		local stepId

		if headerStep ~= nil then
			stepId = `{headerStep.segmentKey}:{headerStep.key}`
		end

		return {
			label = label,
			stepId = stepId,
			isStepRunning = headerStep ~= nil and headerStep.isRunning,
			labelSource = labelSource,
			activityItems = activityItems,
			takingLongerText = v3.assistantTakingLonger,
			stillWorkingText = v3.assistantStillWorking,
			localizationContext = localizationContext
		}
	end
}
