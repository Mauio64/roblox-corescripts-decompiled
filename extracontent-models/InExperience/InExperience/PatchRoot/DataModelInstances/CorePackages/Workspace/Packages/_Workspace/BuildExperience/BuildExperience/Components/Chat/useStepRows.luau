local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Localization2 = require(parent.Localization)
local LocalizationRoactContext = Localization2.LocalizationRoactContext

require(BuildExperience.Chat.chatTypes)
local localToolSteps = require(BuildExperience.Chat.localToolSteps)
local stepSentences = require(BuildExperience.Chat.stepSentences)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local devProductSummary = require(BuildExperience.Components.AgentCard.devProductSummary)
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

local UseStepRows = {}

function UseStepRows.getHeaderStep(data, flag: boolean, p, p2)
	if not flag or data.isWaitingForLocalTool == true or data.hasLabelOverride == true then
		return nil
	end

	if data.ignoresEarlierSteps == true then
		p2 = nil
	end

	if p == nil or not p.isRunning then
		p2 = (p2 == nil or not p2.isRunning) and p or p2
	else
		p2 = p
	end

	return if p2 == nil or p2.isFailed ~= true then p2 else nil
end

function UseStepRows.getNamedStep(segmentKey: string, list)
	local v3 = list[#list]

	for i = #list, 1, -1 do
		if list[i].isRunning == true then
			v3 = list[i]
			break
		end
	end

	if v3 == nil then
		return nil
	end

	return {
		segmentKey = segmentKey,
		key = v3.key,
		title = v3.title,
		isRunning = v3.isRunning == true,
		isFailed = v3.isFailed == true
	}
end

UseStepRows.localizeStepLabel = localizeStepLabel

function UseStepRows.useStepRows(data)
	local v3 = useLocalization({
		tool = LocalizationStrings.CHAT_TOOL,
		defaultName = LocalizationStrings.AGENT_DEV_PRODUCT_DEFAULT_NAME,
		unavailablePrice = LocalizationStrings.AGENT_DEV_PRODUCT_PRICE_UNAVAILABLE
	})

	local tool = v3.tool
	local defaultName = v3.defaultName
	local unavailablePrice = v3.unavailablePrice

	local v4 = React.useContext(LocalizationRoactContext)

	local v5 = useReactiveValue(data.activityItems or v)
	local v6 = useReactiveValue(data.isLoading or false)

	local ref = React.useRef(data.localToolSteps)

	if not localToolSteps.areStepsEqual(ref.current, data.localToolSteps) then
		ref.current = data.localToolSteps
	end

	local current = ref.current
	local v7 = data.summaryKind == "completed"

	return React.useMemo(function()
		return stepSentences.buildStepRows(v5, function(p)
			return localizeStepLabel(LocalizationStrings.CHAT_TOOL, p, v2, tool, v4)
		end, v6, v7, current, function(p)
			if p.plan ~= nil then
				return localToolSteps.getPlanBody(p.plan)
			end

			if p.devProduct == nil then
				return nil
			end

			return {
				text = devProductSummary.cardText(p.devProduct, v4, defaultName, unavailablePrice)
			}
		end)
	end, { v5, v6, v7, current, tool, defaultName, unavailablePrice, v4 })
end

return UseStepRows
