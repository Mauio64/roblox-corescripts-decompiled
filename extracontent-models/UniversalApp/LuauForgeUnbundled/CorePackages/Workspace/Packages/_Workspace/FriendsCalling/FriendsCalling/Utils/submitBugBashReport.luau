local HttpService = game:GetService("HttpService")

local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingDebugTraceLua")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetRecentCallsStore/createRecentCallsStore")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Telemetry/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetrySurface")

local function serializeRecentCalls(recentCalls)
	local result = {}

	for k, item in recentCalls do
		local call = item.call
		local v5

		if call then
			local v6 = {}

			for k2, participant in call.participants do
				table.insert(v6, {
					userId = participant.userId,
					status = participant.status.Name,
					leaveReason = participant.leaveReason,
					volume = participant.volume,
					isLocalMuted = participant.isLocalMuted,
					isSpeaking = participant.isSpeaking,
					error = participant.error
				})
			end

			v5 = {
				callId = call.callId,
				phase = call.phase.Name,
				initiatorUserId = call.initiatorUserId,
				endReason = call.endReason.Name,
				volume = call.volume,
				isDeafened = call.isDeafened,
				conversationId = call.conversationId,
				participants = v6
			}
		end

		table.insert(result, {
			callId = item.callId,
			updatedAt = item.updatedAt,
			callInstance = v5,
			callingState = item.callingState
		})
	end

	return result
end

local function joinIds(items)
	local v5 = {}

	for k, item in items do
		table.insert(v5, (tostring(item)))
	end

	return table.concat(v5, ",")
end

local function toUnpaddedBase64(str)
	local EncodingService = game:GetService("EncodingService")
	local v5 = buffer.tostring(EncodingService:Base64Encode(buffer.fromstring(str)))
	return (string.gsub(v5, "=+$", ""))
end

local function getLogUrl(p2)
	return `https://console.backtrace.rbx.com/p/LogReports/debug?time=all&filters={toUnpaddedBase64(HttpService:JSONEncode({
		{ "reportId", "equal", p2 }
	}))}`
end

local function submitBugBashReport(object, data)
	local v5 = string.lower(HttpService:GenerateGUID(false))

	local logUrl = getLogUrl(v5)
	local v6 = toUnpaddedBase64("acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b")
	local v7 = data.description

	if utf8.len(v7) ~= nil and utf8.len(v7) > 256 then
		v7 = string.sub(v7, 1, utf8.offset(v7, 257) - 1) .. "…"
	end

	local recentCall = data.recentCalls[1]
	local status = if recentCall and recentCall.callingState then recentCall.callingState.status else nil

	local callIds = {}

	for k, recentCall2 in data.recentCalls do
		table.insert(callIds, recentCall2.callId)
	end

	local v8 = {
		report_type = "friends_calling_bug_bash",
		reportId = v5,
		description = v7,
		userId = data.userId == nil and "" or tostring(data.userId),
		username = data.username or "",
		host = data.isInExperience and "in_experience" or "in_app",
		placeId = tostring(game.PlaceId),
		callId = not recentCall and "" or recentCall.callId,
		callPhase = not (recentCall and recentCall.call) and "" or recentCall.call.phase.Name,
		callingStatus = type(status) ~= "string" and "" or status,
		recentCallIds = joinIds(callIds),
		reportedUserIds = joinIds(data.reportedUserIds)
	}

	local success, result = pcall(
		HttpService.JSONEncode,
		HttpService,
		serializeRecentCalls(data.recentCalls)
	)
	local v9 = { description = data.description, recentCalls = 0 }

	if not success then
		result = `JSONEncode failed: {result}`
	end

	v9.recentCalls = result

	object:ReportMultipleLogs(v6, v5, "friends_calling_bug_bash", v8, v9, 2)

	if FFlagFriendsCallingDebugTraceLua then
		logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.BugBashReport, FriendsCallingTelemetryEvent.BugBashReportSubmitted, FriendsCallingTelemetryEventType.UserAction, v8.callId, {
			reportId = v5,
			host = v8.host,
			callPhase = v8.callPhase,
			callingStatus = v8.callingStatus,
			recentCallIds = v8.recentCallIds,
			reportedUserCount = #data.reportedUserIds
		})
	end

	return { reportId = v5, logUrl = logUrl }
end

return submitBugBashReport
