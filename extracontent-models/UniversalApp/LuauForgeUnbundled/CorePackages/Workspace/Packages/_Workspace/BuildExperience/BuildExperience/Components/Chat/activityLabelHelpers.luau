local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")

local fFlagBuildExperienceManageMonetizationTool = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagBuildExperienceManageMonetizationTool
local FFlagBuildExperienceStepList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceStepList")
local FFlagBuildExperienceToolDisplaySummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceToolDisplaySummary")

local function constantSource(): number
	return 0
end

return {
	useReactiveValue = function(callback)
		local v5 = React.useCallback(function(callback2)
			if typeof(callback) == "function" then
				return callback(callback2)
			end

			if typeof(callback2) == "function" then
				callback2(constantSource)
			end

			return callback
		end, { callback })

		return SignalsReact.useSignalState(v5)
	end,
	localizeActivityLabel = function(p2, data, p3, p4, object, callback)
		local v5 = p3[p2]

		if v5 ~= nil then
			return v5
		end

		local v6 = FFlagBuildExperienceStepList and callback ~= nil

		if data == nil or data.kind ~= "tool_call" then
			return p2
		end

		if
			FFlagBuildExperienceToolDisplaySummary
			and data.status ~= "failed"
			and typeof(data.displaySummary) == "string"
			and data.displaySummary ~= ""
		then
			return data.displaySummary
		end

		local v7

		if typeof(data.title) == "string" and data.title ~= "" then
			v7 = data.title
		else
			v7 = LocalizationStrings.CHAT_TOOL
		end

		local getChatToolActivityLocalizationKey = LocalizationStrings.getChatToolActivityLocalizationKey
		local v8

		if v6 and callback ~= nil and data.status ~= "failed" then
			v8 = callback(data.title)
		else
			v8 = getChatToolActivityLocalizationKey(data.title, data.status)
		end

		if v8 ~= nil then
			if not fFlagBuildExperienceManageMonetizationTool then
				return object:Format(v8)
			end

			local success, result = pcall(object.Format, object, v8)

			if success then
				return result
			end
		end

		if v7 == LocalizationStrings.CHAT_TOOL then
			v7 = p4
		end

		if data.status == "completed" and not v6 then
			return object:Format(LocalizationStrings.CHAT_TOOL_FINISHED, { TITLE = v7 })
		end

		if data.status == "failed" then
			return object:Format(LocalizationStrings.CHAT_TOOL_FAILED, { TITLE = v7 })
		end

		return object:Format(LocalizationStrings.CHAT_TOOL_RUNNING, { title = v7 })
	end,
	useStallState = function(segment, label, activityCount)
		local current = React.useRef({
			segment = nil,
			label = "",
			activityCount = 0,
			lastProgressAt = nil
		}).current

		if
			current.segment == segment
			and current.label == label
			and current.activityCount == activityCount
		then
			return current
		end

		current.segment = segment
		current.label = label
		current.activityCount = activityCount
		current.lastProgressAt = nil

		return current
	end
}
