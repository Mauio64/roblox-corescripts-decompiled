local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Cryo = require(parent.Cryo)
local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local Stores = require(parent.UserProfiles.Stores)
local UserProfileStore = Stores.UserProfileStore

require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local Logger = require(FriendsCalling.Logger)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)

local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase

local useSignalState = SignalsReact.useSignalState

local function isBeingRung(participant): boolean -- 1 equivalent call inferred from this helper
	return participant.status == FriendsCallingParticipantStatus.Ringing
end

local function toCard(p, participant, p2)
	local v = participant.status == FriendsCallingParticipantStatus.Invited
	local showStatusAnimation = p.phase == FriendsCallingPhase.Ringing
	return {
		userId = participant.userId,
		name = p2[tostring(participant.userId)] or "",
		statusText = showStatusAnimation and "Ringing" or nil,
		isMuted = participant.status == FriendsCallingParticipantStatus.Muted,
		isSpeaking = participant.isSpeaking,
		isDimmed = showStatusAnimation or v,
		showStatusAnimation = showStatusAnimation
	}
end

local function toCards(data, p)
	local localUserId = getLocalUserId()
	local cards = {}
	local v = {}

	for _, participant in data.participants do
		if participant.userId == localUserId then
			continue
		end

		local v2 = toCard(data, participant, p)

		if isBeingRung(participant) then -- inferred equivalent call
			table.insert(cards, v2)
		else
			table.insert(v, v2)
		end
	end

	for _, v2 in v do
		table.insert(cards, v2)
	end

	return cards
end

local function getSelfParticipant(data) -- 1 equivalent call inferred from this helper
	local localUserId = getLocalUserId()

	for _, participant in data.participants do
		if participant.userId == localUserId then
			return participant
		end
	end

	return nil
end

local function useCallPipViewModel(data)
	local friendsCallingStore = GetFriendsCallingStore(false)
	local isExpanded = useSignalState(friendsCallingStore.getIsExpanded)
	local mapped = Cryo.List.map(data.participants, function(p)
		return (tostring(p.userId))
	end)

	local v = { (table.concat(mapped, ",")) }
	local v2 = useSignalState((React.useMemo(function()
		local namesByUserIds = UserProfileStore.get().fetchNamesByUserIds(mapped)
		return Signals.createComputed(function(p)
			local result = {}

			for _, v2 in namesByUserIds(p).data do
				result[v2.userId] = v2.names.getCombinedName(p)
			end

			return result
		end)
	end, v)))
	local v3 = data.phase == FriendsCallingPhase.Active
	local state, setState = React.useState(function()
		if v3 then
			return (os.clock())
		end

		return nil
	end)

	if v3 and state == nil then
		setState(os.clock())
	end

	if not v3 then
		state = nil
	end

	local callId = data.callId
	local name = data.phase.Name
	React.useEffect(function()
		Logger:debug(
			"{} - pip applied: callId={}, phase={}, connectedAt={}",
			script.Name,
			callId,
			name,
			(tostring(state))
		)
	end, { callId, state, name })
	local onExpand = friendsCallingStore.expand
	local onCollapse = friendsCallingStore.collapse

	if FFlagFriendsCallingDebugTraceLua then
		React.useEffect(function()
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.PipExpandedChanged,
				FriendsCallingTelemetryEventType.CheckPoint,
				callId,
				{ isExpanded = isExpanded }
			)
		end, { callId, isExpanded })
		React.useEffect(function()
			if state == nil then
				return
			end

			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.PipConnected,
				FriendsCallingTelemetryEventType.CheckPoint,
				callId,
				{ connectedAt = state }
			)
		end, { callId, state })
		onExpand = React.useCallback(function()
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.UserExpandPip,
				FriendsCallingTelemetryEventType.UserAction,
				callId
			)

			friendsCallingStore.expand()
		end, { callId, friendsCallingStore.expand })
		onCollapse = React.useCallback(function()
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.UserCollapsePip,
				FriendsCallingTelemetryEventType.UserAction,
				callId
			)

			friendsCallingStore.collapse()
		end, { callId, friendsCallingStore.collapse })
	end

	return {
		isExpanded = isExpanded,
		onExpand = onExpand,
		onCollapse = onCollapse,
		connectedAt = state,
		isRinging = data.phase == FriendsCallingPhase.Ringing,
		participants = toCards(data, v2),
		selfParticipant = getSelfParticipant(data) -- inferred equivalent call
	}
end

return useCallPipViewModel
