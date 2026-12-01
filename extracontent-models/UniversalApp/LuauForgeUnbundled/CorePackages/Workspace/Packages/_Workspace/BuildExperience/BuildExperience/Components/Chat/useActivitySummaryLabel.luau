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
	useActivitySummaryLabel = function(data)
		local v7 = {
			assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
			assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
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

		local v16 = data.isWaitingForLocalTool == true or v15[v11] ~= nil
		local v17 = nil

		if v13 and not v16 then
			for k, v19 in v14 do
				if v19.isRunning == true then
					v17 = v19
					break
				end
			end
		end

		local v19 = {
			label = if v17 == nil then localizeStepLabel(v11, data.summaryToolActivity, v15, v9.tool, v10) else v17.title,
			runningKey = 0,
			labelSource = 0,
			activityItems = 0,
			takingLongerText = 0,
			localizationContext = 0
		}

		local v20 = if v17 ~= nil then v17.key else nil
		v19.runningKey = v20
		v19.labelSource = v11
		v19.activityItems = v12
		v19.takingLongerText = v9.assistantTakingLonger
		v19.localizationContext = v10
		return v19
	end
}
