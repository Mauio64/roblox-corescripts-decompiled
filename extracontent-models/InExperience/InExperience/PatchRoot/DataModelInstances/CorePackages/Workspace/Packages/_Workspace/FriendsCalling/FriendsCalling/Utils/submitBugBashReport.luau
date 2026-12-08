local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

local HttpService = game:GetService("HttpService")

local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
require(FriendsCalling.Stores.GetRecentCallsStore.createRecentCallsStore)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)

local function serializeRecentCalls(recentCalls)
	local result = {}

	for _, item in recentCalls do
		local call = item.call
		local callInstance

		if call then
			local participants = {}

			for _, participant in call.participants do
				table.insert(participants, {
					userId = participant.userId,
					status = participant.status.Name,
					leaveReason = participant.leaveReason,
					volume = participant.volume,
					isLocalMuted = participant.isLocalMuted,
					isSpeaking = participant.isSpeaking,
					error = participant.error
				})
			end

			callInstance = {
				callId = call.callId,
				phase = call.phase.Name,
				initiatorUserId = call.initiatorUserId,
				endReason = call.endReason.Name,
				volume = call.volume,
				isDeafened = call.isDeafened,
				conversationId = call.conversationId,
				participants = participants
			}
		end

		table.insert(result, {
			callId = item.callId,
			updatedAt = item.updatedAt,
			callInstance = callInstance,
			callingState = item.callingState
		})
	end

	return result
end

local function joinIds(items)
	local v = {}

	for _, item in items do
		table.insert(v, (tostring(item)))
	end

	return table.concat(v, ",")
end

local function toUnpaddedBase64(str: string)
	local EncodingService = game:GetService("EncodingService")
	local v = buffer.tostring(EncodingService:Base64Encode(buffer.fromstring(str)))
	return (string.gsub(v, "=+$", ""))
end

local function getLogUrl(p: string)
	return `https://console.backtrace.rbx.com/p/LogReports/debug?time=all&filters={toUnpaddedBase64(HttpService:JSONEncode({
		{ "reportId", "equal", p }
	}))}`
end

local function submitBugBashReport(object, data)
	local reportId = string.lower(HttpService:GenerateGUID(false))

	local logUrl = getLogUrl(reportId)
	local v = toUnpaddedBase64("acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b")
	local description = data.description

	if utf8.len(description) ~= nil and utf8.len(description) > 256 then
		description = string.sub(description, 1, utf8.offset(description, 257) - 1) .. "…"
	end

	local recentCall = data.recentCalls[1]
	local status

	if recentCall and recentCall.callingState then
		status = recentCall.callingState.status
	end

	local callIds = {}

	for _, recentCall2 in data.recentCalls do
		table.insert(callIds, recentCall2.callId)
	end

	local v2 = {
		report_type = "friends_calling_bug_bash",
		reportId = reportId,
		description = description,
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

	local success, result = pcall(HttpService.JSONEncode, HttpService, serializeRecentCalls(data.recentCalls))
	local v3 = { description = data.description, recentCalls = 0 }

	if not success then
		result = `JSONEncode failed: {result}`
	end

	v3.recentCalls = result

	object:ReportMultipleLogs(v, reportId, "friends_calling_bug_bash", v2, v3, 2)

	if FFlagFriendsCallingDebugTraceLua then
		logFriendsCallingTelemetry(
			FriendsCallingTelemetrySurface.BugBashReport,
			FriendsCallingTelemetryEvent.BugBashReportSubmitted,
			FriendsCallingTelemetryEventType.UserAction,
			v2.callId,
			{
				reportId = reportId,
				host = v2.host,
				callPhase = v2.callPhase,
				callingStatus = v2.callingStatus,
				recentCallIds = v2.recentCallIds,
				reportedUserCount = #data.reportedUserIds
			}
		)
	end

	return { reportId = reportId, logUrl = logUrl }
end

return submitBugBashReport
