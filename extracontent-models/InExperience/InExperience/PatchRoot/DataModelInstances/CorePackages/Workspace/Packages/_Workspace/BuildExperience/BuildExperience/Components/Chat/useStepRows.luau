local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Localization2 = require(parent.Localization)
local LocalizationRoactContext = Localization2.LocalizationRoactContext

require(BuildExperience.Chat.chatTypes)
local stepSentences = require(BuildExperience.Chat.stepSentences)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local stepListToolLabels = require(script.Parent.stepListToolLabels)

local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue

local v = {}
local v2 = {}

local function localizeFailedActivityLabel(title: string?, displaySummary: string?, title2: string, object)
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

local function localizeStepLabel(CHAT_TOOL: string, data, p, tool: string, p2)
	if p[CHAT_TOOL] == nil and data ~= nil and data.kind == "tool_call" and data.status == "failed" then
		return localizeFailedActivityLabel(data.title, data.displaySummary, tool, p2)
	end

	return localizeActivityLabel(CHAT_TOOL, data, p, tool, p2, stepListToolLabels.getRunningKey)
end

return {
	localizeStepLabel = localizeStepLabel,
	useStepRows = function(p)
		local tool = useLocalization({ tool = LocalizationStrings.CHAT_TOOL }).tool

		local v3 = React.useContext(LocalizationRoactContext)

		local v4 = useReactiveValue(p.activityItems or v)
		local v5 = useReactiveValue(p.isLoading or false)

		return React.useMemo(function()
			return stepSentences.buildStepRows(v4, function(p2)
				return localizeStepLabel(LocalizationStrings.CHAT_TOOL, p2, v2, tool, v3)
			end, v5)
		end, { v4, v5, tool, v3 })
	end
}
