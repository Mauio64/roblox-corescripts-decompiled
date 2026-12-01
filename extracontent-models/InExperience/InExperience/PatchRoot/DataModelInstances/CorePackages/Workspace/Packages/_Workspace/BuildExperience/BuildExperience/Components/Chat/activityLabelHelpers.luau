local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceManageMonetizationTool = SharedFlags.FFlagBuildExperienceManageMonetizationTool
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FFlagBuildExperienceToolDisplaySummary = require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)

local function constantSource(): number
	return 0
end

local ActivityLabelHelpers = {}

function ActivityLabelHelpers.useReactiveValue(callback)
	local v = React.useCallback(function(callback2)
		if typeof(callback) == "function" then
			return callback(callback2)
		end

		if typeof(callback2) == "function" then
			callback2(constantSource)
		end

		return callback
	end, { callback })

	return (SignalsReact.useSignalState(v))
end

function ActivityLabelHelpers.localizeActivityLabel(p: string, data, p2, p3: string, object, callback)
	local v = p2[p]

	if v ~= nil then
		return v
	end

	local v2 = FFlagBuildExperienceStepList and callback ~= nil

	if data == nil or data.kind ~= "tool_call" then
		return p
	end

	if
		FFlagBuildExperienceToolDisplaySummary
		and data.status ~= "failed"
		and typeof(data.displaySummary) == "string"
		and data.displaySummary ~= ""
	then
		return data.displaySummary
	end

	local title

	if typeof(data.title) == "string" and data.title ~= "" then
		title = data.title
	else
		title = LocalizationStrings.CHAT_TOOL
	end

	local getChatToolActivityLocalizationKey = LocalizationStrings.getChatToolActivityLocalizationKey
	local v3

	if v2 and callback ~= nil and data.status ~= "failed" then
		v3 = callback(data.title)
	else
		v3 = getChatToolActivityLocalizationKey(data.title, data.status)
	end

	if v3 ~= nil then
		if not FFlagBuildExperienceManageMonetizationTool then
			return object:Format(v3)
		end

		local success, result = pcall(object.Format, object, v3)

		if success then
			return result
		end
	end

	if title == LocalizationStrings.CHAT_TOOL then
		title = p3
	end

	if data.status == "completed" and not v2 then
		return object:Format(LocalizationStrings.CHAT_TOOL_FINISHED, { TITLE = title })
	end

	if data.status == "failed" then
		return object:Format(LocalizationStrings.CHAT_TOOL_FAILED, { TITLE = title })
	end

	return object:Format(LocalizationStrings.CHAT_TOOL_RUNNING, { title = title })
end

function ActivityLabelHelpers.useStallState(segment, label: string, activityCount: number)
	local current = React.useRef({
		segment = nil,
		label = "",
		activityCount = 0,
		lastProgressAt = nil
	}).current

	if current.segment == segment and current.label == label and current.activityCount == activityCount then
		return current
	end

	current.segment = segment
	current.label = label
	current.activityCount = activityCount
	current.lastProgressAt = nil

	return current
end

return ActivityLabelHelpers
