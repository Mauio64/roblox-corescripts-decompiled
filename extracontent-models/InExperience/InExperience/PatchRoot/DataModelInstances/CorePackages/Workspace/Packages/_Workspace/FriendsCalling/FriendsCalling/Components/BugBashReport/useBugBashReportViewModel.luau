local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Players = game:GetService("Players")

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local GetRecentCallsStore = require(FriendsCalling.Stores.GetRecentCallsStore)
local Logger = require(FriendsCalling.Logger)
local getBugBashParticipants = require(FriendsCalling.Utils.getBugBashParticipants)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)
local submitBugBashReport = require(FriendsCalling.Utils.submitBugBashReport)
require(script.Parent.BugBashReportView)

local useSignalState = SignalsReact.useSignalState

local v = { caller = "Caller", callee = "Callee" }

local function useBugBashReportViewModel(data)
	local v2 = useSignalState(GetRecentCallsStore(false).getRecentCalls)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState("")
	local state3, setState3 = React.useState({})
	local state4, setState4 = React.useState(nil)
	local state5, setState5 = React.useState(nil)

	local localUserId = getLocalUserId()

	local recentCalls = {}

	for _, v3 in v2 do
		if v3.localUserId == localUserId then
			table.insert(recentCalls, v3)
		end
	end

	local bugBashParticipants = getBugBashParticipants(recentCalls, localUserId)

	local participants = {}

	for _, bugBashParticipant in bugBashParticipants do
		local userId = bugBashParticipant.userId
		local v3 = v[bugBashParticipant.role]

		if bugBashParticipant.status ~= "" then
			v3 = `{v3} · {bugBashParticipant.status}`
		end

		table.insert(participants, {
			userId = userId,
			label = bugBashParticipant.name,
			hint = `{v3} · {bugBashParticipant.callId}`,
			isChecked = state3[userId] == true,
			onToggled = function()
				setState3(function(p)
					local clone = table.clone(p)

					if p[userId] then
						clone[userId] = nil
						return clone
					end

					clone[userId] = true

					return clone
				end)
			end
		})
	end

	local onOpen = React.useCallback(function()
		setState4(nil)
		setState5(nil)
		setState(true)
	end, {})

	local onClose = React.useCallback(function()
		setState(false)
	end, {})

	local function onSubmit()
		local userIds = {}

		for _, bugBashParticipant in bugBashParticipants do
			if state3[bugBashParticipant.userId] then
				table.insert(userIds, bugBashParticipant.userId)
			end
		end

		local localPlayer = Players.LocalPlayer
		local logReporterService = data.logReporterService or game:GetService("LogReporterService")

		local v3 = {
			description = state2,
			userId = localUserId,
			username = 0,
			isInExperience = 0,
			recentCalls = 0,
			reportedUserIds = 0
		}
		local username

		if localPlayer then
			username = localPlayer.Name
		end

		v3.username = username
		v3.isInExperience = data.isInExperience
		v3.recentCalls = recentCalls
		v3.reportedUserIds = userIds
		local success, result = pcall(submitBugBashReport, logReporterService, v3)

		if success then
			Logger:info("{} - submitted bug bash report {}: {}", script.Name, result.reportId, result.logUrl)
			setState4(result.reportId)
			setState5(nil)
			setState2("")
			setState3({})
		else
			Logger:warning("{} - bug bash report failed: {}", script.Name, (tostring(result)))
			setState5("Couldn't send the report. Try again.")
		end
	end

	return {
		displayOrder = data.displayOrder,
		isAutoFocusRoot = data.isInExperience,
		isOpen = state,
		onOpen = onOpen,
		onClose = onClose,
		description = state2,
		onDescriptionChanged = setState2,
		recentCallCount = #recentCalls,
		participants = participants,
		isSubmitDisabled = string.match(state2, "%S") == nil,
		onSubmit = onSubmit,
		submittedReportId = state4,
		errorText = state5
	}
end

return useBugBashReportViewModel
