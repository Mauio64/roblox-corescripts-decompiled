local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local localizationRoactContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").LocalizationRoactContext

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local localToolSteps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/localToolSteps")
local stepSentences = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/stepSentences")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local activityLabelHelpers = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/activityLabelHelpers")
local devProductSummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/devProductSummary")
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
	getHeaderStep = function(data, p2, p3, p4)
		if not p2 or data.isWaitingForLocalTool == true or data.hasLabelOverride == true then
			return nil
		end

		if data.ignoresEarlierSteps == true then
			p4 = nil
		end

		p4 = if p3 == nil or not p3.isRunning then (p4 == nil or not p4.isRunning) and p3 or p4 else p3

		if p4 == nil or p4.isFailed ~= true then
			return p4
		end

		return nil
	end,
	getNamedStep = function(p2, list)
		local v7 = list[#list]

		for i = #list, 1, -1 do
			if list[i].isRunning == true then
				v7 = list[i]
				break
			end
		end

		if v7 == nil then
			return nil
		end

		return {
			segmentKey = p2,
			key = v7.key,
			title = v7.title,
			isRunning = v7.isRunning == true,
			isFailed = v7.isFailed == true
		}
	end,
	localizeStepLabel = localizeStepLabel,
	useStepRows = function(data)
		local v7 = useLocalization({
			tool = LocalizationStrings.CHAT_TOOL,
			defaultName = LocalizationStrings.AGENT_DEV_PRODUCT_DEFAULT_NAME,
			unavailablePrice = LocalizationStrings.AGENT_DEV_PRODUCT_PRICE_UNAVAILABLE
		})

		local tool = v7.tool
		local defaultName = v7.defaultName
		local unavailablePrice = v7.unavailablePrice

		local v8 = React.useContext(localizationRoactContext)

		local v9 = useReactiveValue(data.activityItems or v5)
		local v10 = useReactiveValue(data.isLoading or false)

		local ref = React.useRef(data.localToolSteps)

		if not localToolSteps.areStepsEqual(ref.current, data.localToolSteps) then
			ref.current = data.localToolSteps
		end

		local current = ref.current
		local v11 = data.summaryKind == "completed"

		return React.useMemo(function()
			return stepSentences.buildStepRows(v9, function(p2)
				return localizeStepLabel(LocalizationStrings.CHAT_TOOL, p2, v6, tool, v8)
			end, v10, v11, current, function(p2)
				if p2.plan ~= nil then
					return localToolSteps.getPlanBody(p2.plan)
				end

				if p2.devProduct == nil then
					return nil
				end

				return {
					text = devProductSummary.cardText(p2.devProduct, v8, defaultName, unavailablePrice)
				}
			end)
		end, { v9, v10, v11, current, tool, defaultName, unavailablePrice, v8 })
	end
}
