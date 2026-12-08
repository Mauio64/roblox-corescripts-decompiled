local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local localizationRoactContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").LocalizationRoactContext

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local FFlagBuildExperiencePromptStallMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePromptStallMessage")
local activityLabelHelpers = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/activityLabelHelpers")
local module5 = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useStepRows")

local useReactiveValue = activityLabelHelpers.useReactiveValue
local localizeStepLabel = module5.localizeStepLabel
local useStepRows = module5.useStepRows

local v5 = {}

return {
	useActivitySummaryLabel = function(data, p2)
		local v7 = {
			assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
			assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
			assistantStillWorking = LocalizationStrings.CHAT_ASSISTANT_STILL_WORKING,
			assistantTakingLonger = 0,
			questionComposerAnswer = 0,
			questionMultiple = 0,
			questionSingle = 0,
			tool = 0
		}

		local v8 = if FFlagBuildExperiencePromptStallMessage then LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER else nil
		v7.assistantTakingLonger = v8

		v7.questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER
		v7.questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE
		v7.questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE
		v7.tool = LocalizationStrings.CHAT_TOOL
		local v9 = useLocalization(v7)

		local v10 = React.useContext(localizationRoactContext)
		local v11 = useReactiveValue(data.label or "")

		local v12 = useReactiveValue(data.activityItems or v5)
		local v13 = useReactiveValue(data.isLoading or false)
		local v14 = useStepRows(data)
		local v15 = {
			[LocalizationStrings.CHAT_ASSIGNING_TASKS] = v9.assigningTasks,
			[LocalizationStrings.CHAT_ASSISTANT_LOADING] = v9.assistantLoading,
			[LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = v9.questionComposerAnswer,
			[LocalizationStrings.CHAT_QUESTION_MULTIPLE] = v9.questionMultiple,
			[LocalizationStrings.CHAT_QUESTION_SINGLE] = v9.questionSingle
		}

		local headerStep = module5.getHeaderStep(data, v13, module5.getNamedStep(data.key, v14), p2)

		local v17 = {
			label = if headerStep == nil then localizeStepLabel(
				v11,
				data.summaryToolActivity,
				v15,
				v9.tool,
				v10
			) else headerStep.title,
			stepId = 0,
			isStepRunning = 0,
			labelSource = 0,
			activityItems = 0,
			takingLongerText = 0,
			stillWorkingText = 0,
			localizationContext = 0
		}

		local v18 = if headerStep ~= nil then `{headerStep.segmentKey}:{headerStep.key}` else nil
		v17.stepId = v18
		v17.isStepRunning = headerStep ~= nil and headerStep.isRunning
		v17.labelSource = v11
		v17.activityItems = v12
		v17.takingLongerText = v9.assistantTakingLonger
		v17.stillWorkingText = v9.assistantStillWorking
		v17.localizationContext = v10
		return v17
	end
}
