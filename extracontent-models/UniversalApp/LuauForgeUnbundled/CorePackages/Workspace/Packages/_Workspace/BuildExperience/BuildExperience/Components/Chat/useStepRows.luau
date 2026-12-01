local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local localizationRoactContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").LocalizationRoactContext

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local stepSentences = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/stepSentences")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local activityLabelHelpers = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/activityLabelHelpers")
local stepListToolLabels = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/stepListToolLabels")

local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue

local v5 = {}
local v6 = {}

local function localizeFailedActivityLabel(title, displaySummary, title2, object)
	if displaySummary == nil or displaySummary == "" then
		displaySummary = nil
	end

	if displaySummary == nil then
		local runningKey = stepListToolLabels.getRunningKey(title)

		if runningKey ~= nil then
			local success, result = pcall(object.Format, object, runningKey)

			if success then
				displaySummary = result
			end
		end
	end

	local CHAT_TOOL_FAILED_WITH_TITLE = LocalizationStrings.CHAT_TOOL_FAILED_WITH_TITLE

	if displaySummary then
		title2 = displaySummary
	elseif typeof(title) == "string" and title ~= "" then
		title2 = title
	end

	return object:Format(CHAT_TOOL_FAILED_WITH_TITLE, { TITLE = title2 })
end

local function localizeStepLabel(CHAT_TOOL, data, p2, tool, p3)
	if p2[CHAT_TOOL] == nil and data ~= nil and data.kind == "tool_call" and data.status == "failed" then
		return localizeFailedActivityLabel(data.title, data.displaySummary, tool, p3)
	end

	return localizeActivityLabel(CHAT_TOOL, data, p2, tool, p3, stepListToolLabels.getRunningKey)
end

return {
	localizeStepLabel = localizeStepLabel,
	useStepRows = function(p2)
		local tool = useLocalization({ tool = LocalizationStrings.CHAT_TOOL }).tool

		local v7 = React.useContext(localizationRoactContext)

		local v8 = useReactiveValue(p2.activityItems or v5)
		local v9 = useReactiveValue(p2.isLoading or false)

		return React.useMemo(function()
			return stepSentences.buildStepRows(v8, function(p3)
				return localizeStepLabel(LocalizationStrings.CHAT_TOOL, p3, v6, tool, v7)
			end, v9)
		end, { v8, v9, tool, v7 })
	end
}
