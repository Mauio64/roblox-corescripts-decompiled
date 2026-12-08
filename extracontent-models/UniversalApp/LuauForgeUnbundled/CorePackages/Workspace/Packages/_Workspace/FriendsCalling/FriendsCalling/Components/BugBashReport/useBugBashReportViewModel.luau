local Players = game:GetService("Players")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/SignalsReact")

local GetRecentCallsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetRecentCallsStore")
local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Logger")
local getBugBashParticipants = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/getBugBashParticipants")
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/getLocalUserId")
local submitBugBashReport = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/submitBugBashReport")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/BugBashReport/BugBashReportView")

local useSignalState = SignalsReact.useSignalState

local v5 = { caller = "Caller", callee = "Callee" }

local function useBugBashReportViewModel(data)
	local v6 = useSignalState(GetRecentCallsStore(false).getRecentCalls)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState("")
	local state3, setState3 = React.useState({})
	local state4, setState4 = React.useState(nil)
	local state5, setState5 = React.useState(nil)

	local v7 = getLocalUserId()

	local v8 = {}

	for k, v9 in v6 do
		if v9.localUserId == v7 then
			table.insert(v8, v9)
		end
	end

	local v9 = getBugBashParticipants(v8, v7)

	local v10 = {}

	for k, v11 in v9 do
		local userId = v11.userId
		local v12 = v5[v11.role]

		if v11.status ~= "" then
			v12 = `{v12} · {v11.status}`
		end

		table.insert(v10, {
			userId = userId,
			label = v11.name,
			hint = `{v12} · {v11.callId}`,
			isChecked = state3[userId] == true,
			onToggled = function()
				setState3(function(p2)
					local clone = table.clone(p2)

					if p2[userId] then
						clone[userId] = nil
						return clone
					end

					clone[userId] = true

					return clone
				end)
			end
		})
	end

	local v11 = React.useCallback(function()
		setState4(nil)
		setState5(nil)
		setState(true)
	end, {})

	local v12 = React.useCallback(function()
		setState(false)
	end, {})

	local function onSubmit()
		local userIds = {}

		for k, v13 in v9 do
			if state3[v13.userId] then
				table.insert(userIds, v13.userId)
			end
		end

		local localPlayer = Players.LocalPlayer
		local logReporterService = data.logReporterService or game:GetService("LogReporterService")

		local v14 = {
			description = state2,
			userId = v7,
			username = 0,
			isInExperience = 0,
			recentCalls = 0,
			reportedUserIds = 0
		}

		local v15 = if localPlayer then localPlayer.Name else nil
		v14.username = v15
		v14.isInExperience = data.isInExperience
		v14.recentCalls = v8
		v14.reportedUserIds = userIds
		local success, result = pcall(submitBugBashReport, logReporterService, v14)

		if success then
			Logger:info(
				"{} - submitted bug bash report {}: {}",
				"useBugBashReportViewModel",
				result.reportId,
				result.logUrl
			)
			setState4(result.reportId)
			setState5(nil)
			setState2("")
			setState3({})
		else
			Logger:warning(
				"{} - bug bash report failed: {}",
				"useBugBashReportViewModel",
				(tostring(result))
			)
			setState5("Couldn't send the report. Try again.")
		end
	end

	return {
		displayOrder = data.displayOrder,
		isAutoFocusRoot = data.isInExperience,
		isOpen = state,
		onOpen = v11,
		onClose = v12,
		description = state2,
		onDescriptionChanged = setState2,
		recentCallCount = #v8,
		participants = v10,
		isSubmitDisabled = string.match(state2, "%S") == nil,
		onSubmit = onSubmit,
		submittedReportId = state4,
		errorText = state5
	}
end

return useBugBashReportViewModel
