local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Cryo")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/SignalsReact")
local userProfileStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/UserProfiles/Stores").UserProfileStore

require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallParticipant/CallParticipantCard")
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingDebugTraceLua")
local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Telemetry/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetrySurface")
local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Logger")
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/getLocalUserId")

local friendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local friendsCallingPhase = Enum.FriendsCallingPhase

local useSignalState = SignalsReact.useSignalState

local function isBeingRung(p2): boolean
	return p2.status == friendsCallingParticipantStatus.Ringing
end

local function toCard(p2, participant, p3)
	local v5 = participant.status == friendsCallingParticipantStatus.Invited
	local v6 = p2.phase == friendsCallingPhase.Ringing
	return {
		userId = participant.userId,
		name = p3[tostring(participant.userId)] or "",
		statusText = v6 and "Ringing" or nil,
		isMuted = participant.status == friendsCallingParticipantStatus.Muted,
		isSpeaking = participant.isSpeaking,
		isDimmed = v6 or v5,
		showStatusAnimation = v6
	}
end

local function toCards(data, p2)
	local v5 = getLocalUserId()
	local cards = {}
	local v6 = {}

	for k, participant in data.participants do
		if participant.userId == v5 then
			continue
		end

		local v7 = toCard(data, participant, p2)

		if participant.status == friendsCallingParticipantStatus.Ringing then
			table.insert(cards, v7)
		else
			table.insert(v6, v7)
		end
	end

	for k, v7 in v6 do
		table.insert(cards, v7)
	end

	return cards
end

local function getSelfParticipant(p2)
	local v5 = getLocalUserId()

	for k, participant in p2.participants do
		if participant.userId == v5 then
			return participant
		end
	end

	return nil
end

local function useCallPipViewModel(data)
	local v5 = GetFriendsCallingStore(false)
	local v6 = useSignalState(v5.getIsExpanded)
	local mapped = Cryo.List.map(data.participants, function(p2)
		return (tostring(p2.userId))
	end)

	local v7 = { (table.concat(mapped, ",")) }
	local v9 = useSignalState((React.useMemo(function()
		local namesByUserIds = userProfileStore.get().fetchNamesByUserIds(mapped)
		return Signals.createComputed(function(p2)
			local result = {}

			for k, v9 in namesByUserIds(p2).data do
				result[v9.userId] = v9.names.getCombinedName(p2)
			end

			return result
		end)
	end, v7)))
	local v10 = data.phase == friendsCallingPhase.Active
	local state, setState = React.useState(function()
		if v10 then
			return (os.clock())
		end

		return nil
	end)

	if v10 and state == nil then
		setState(os.clock())
	end

	if not v10 then
		state = nil
	end

	local callId = data.callId
	local name = data.phase.Name
	React.useEffect(function()
		Logger:debug(
			"{} - pip applied: callId={}, phase={}, connectedAt={}",
			"useCallPipViewModel",
			callId,
			name,
			(tostring(state))
		)
	end, { callId, state, name })
	local v11 = v5.expand
	local v12 = v5.collapse

	if FFlagFriendsCallingDebugTraceLua then
		React.useEffect(function()
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipExpandedChanged, FriendsCallingTelemetryEventType.CheckPoint, callId, {
				isExpanded = v6
			})
		end, { callId, v6 })
		React.useEffect(function()
			if state == nil then
				return
			end

			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipConnected, FriendsCallingTelemetryEventType.CheckPoint, callId, {
				connectedAt = state
			})
		end, { callId, state })
		v11 = React.useCallback(function()
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UserExpandPip, FriendsCallingTelemetryEventType.UserAction, callId)

			v5.expand()
		end, { callId, v5.expand })
		v12 = React.useCallback(function()
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UserCollapsePip, FriendsCallingTelemetryEventType.UserAction, callId)

			v5.collapse()
		end, { callId, v5.collapse })
	end

	local v13 = {
		isExpanded = v6,
		onExpand = v11,
		onCollapse = v12,
		connectedAt = state,
		isRinging = data.phase == friendsCallingPhase.Ringing,
		participants = toCards(data, v9),
		selfParticipant = 0
	}
	local v14 = getLocalUserId()
	local v15 = nil

	for k, participant in data.participants do
		if participant.userId == v14 then
			v15 = participant
			break
		end
	end

	v13.selfParticipant = v15
	return v13
end

return useCallPipViewModel
