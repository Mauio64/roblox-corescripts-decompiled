local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Signals = require(parent.Signals)

local FFlagFriendsCallingCallEndedSnackbar = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local Logger = require(FriendsCalling.Logger)
local isRingingForSomeoneElse = require(FriendsCalling.Utils.isRingingForSomeoneElse)

local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase

local set = {
	[FriendsCallingEndReason.Failed] = true,
	[FriendsCallingEndReason.RemoteHangup] = true
}

local v = { Phase = true, EndReason = true, IsDeafened = true, ConversationId = true }

local function traceValue(value) -- 8 equivalent calls inferred from this helper
	if typeof(value) == "EnumItem" then
		return value.Name
	end

	if typeof(value) == "table" then
		local name = value.Name

		if typeof(name) == "string" then
			return name
		end
	end

	return (tostring(value))
end

local function callIdOf(p) -- 6 equivalent calls inferred from this helper
	local callId = p.CallId
	return if typeof(callId) == "string" then callId else ""
end

local function participantCount(instance) -- 2 equivalent calls inferred from this helper
	local count = 0

	for _, child in instance:GetChildren() do
		if child.ClassName == "FriendsCallingParticipant" then
			count += 1
		end
	end

	return count
end

local function readParticipant(child) -- 1 equivalent call inferred from this helper
	return {
		userId = child.UserId,
		status = child.Status,
		leaveReason = child.LeaveReason.Name,
		volume = child.Volume,
		isLocalMuted = child.IsLocalMuted,
		isSpeaking = child.IsSpeaking,
		error = child.Error.Name
	}
end

local function readCall(instance)
	local participants = {}

	for _, child in instance:GetChildren() do
		if child.ClassName == "FriendsCallingParticipant" then
			table.insert(participants, readParticipant(child)) -- inferred equivalent call
		end
	end

	return {
		callId = instance.CallId,
		phase = instance.Phase,
		initiatorUserId = instance.InitiatorUserId,
		endReason = instance.EndReason,
		volume = instance.Volume,
		isDeafened = instance.IsDeafened,
		conversationId = tostring(instance.ConversationId),
		participants = participants
	}
end

local function isCurrentCandidate(p): boolean -- 1 equivalent call inferred from this helper
	return p.phase ~= FriendsCallingPhase.Ended and not isRingingForSomeoneElse(p)
end

local function disconnectObservedCall(p)
	for _, connection in p.connections do
		connection:Disconnect()
	end

	for _, participantConnection in p.participantConnections do
		participantConnection:Disconnect()
	end
end

return function(instance)
	local signal, v2 = Signals.createSignal({})
	local signal2, v3 = Signals.createSignal(nil)
	local signal3, v4 = Signals.createSignal(true)
	local getCallId = Signals.createComputed(function(p)
		local v5 = signal2(p)
		return if v5 then v5.callId else nil
	end)

	local getHasCall = Signals.createComputed(function(p): boolean
		return signal2(p) ~= nil
	end)

	local v5 = {}
	local count = 0
	local v6 = nil
	local getCallEndedReason, v7

	if FFlagFriendsCallingCallEndedSnackbar then
		getCallEndedReason, v7 = Signals.createSignal(nil)
	else
		v7 = function(_) end

		getCallEndedReason = function(_): nil
			return nil
		end
	end

	local function clearCallEndedReason() -- 1 equivalent call inferred from this helper
		v7(nil)
	end

	local function publish()
		local clone = table.clone(v5)
		table.sort(clone, function(a, b): boolean
			return a.arrivalOrder < b.arrivalOrder
		end)

		local v8 = {}
		local v9 = nil
		local v10 = nil

		for _, v11 in clone do
			local v12 = readCall(v11.instance)
			table.insert(v8, v12)

			if not (v9 == nil and isCurrentCandidate(v12)) then -- inferred equivalent call
				continue
			end

			v10 = v11
			v9 = v12
		end

		local v11 = v6
		v6 = v10
		v2(v8)
		v3(v9)

		if v11 ~= nil and v11 ~= v10 then
			v4(true)
		end

		Logger:debug(
			"{} - published: calls={}, hasCall={}, callId={}, phase={}, endReason={}, participants={}",
			script.Name,
			#v8,
			tostring(v9 ~= nil),
			v9 and v9.callId or "",
			not v9 and "" or v9.phase.Name,
			not v9 and "" or v9.endReason.Name,
			v9 and #v9.participants or 0
		)
	end

	local function unobserveCall(child)
		for k, v8 in v5 do
			if v8.instance == child then
				local endReason

				if
					FFlagFriendsCallingCallEndedSnackbar
					and child.Phase == FriendsCallingPhase.Ended
					and set[child.EndReason]
				then
					endReason = child.EndReason
				end

				Logger:debug(
					"{} - unobserveCall: callId={}, phase={}",
					script.Name,
					child.CallId or "",
					child.Phase.Name
				)

				if FFlagFriendsCallingDebugTraceLua then
					local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
					local callUnobserved = FriendsCallingTelemetryEvent.CallUnobserved
					local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
					local v9 = callIdOf(child) -- inferred equivalent call
					logFriendsCallingTelemetry(friendsCallingStore, callUnobserved, checkPoint, v9, {
						phase = traceValue(child.Phase), -- inferred equivalent call
						endReason = traceValue(child.EndReason) -- inferred equivalent call
					})
				end

				disconnectObservedCall(v8)
				table.remove(v5, k)

				if endReason ~= nil then
					v7(endReason)
				end

				publish()
				break
			end
		end
	end

	local function observeCall(child)
		for _, v8 in v5 do
			if v8.instance == child then
				return
			end
		end

		Logger:debug("{} - observeCall: callId={}, phase={}", script.Name, child.CallId or "", child.Phase.Name)

		if FFlagFriendsCallingDebugTraceLua then
			local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
			local callObserved = FriendsCallingTelemetryEvent.CallObserved
			local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
			local v8 = callIdOf(child) -- inferred equivalent call
			logFriendsCallingTelemetry(friendsCallingStore, callObserved, checkPoint, v8, {
				phase = traceValue(child.Phase), -- inferred equivalent call
				endReason = traceValue(child.EndReason) -- inferred equivalent call
			})
		end

		count += 1
		local v8 = {
			instance = child,
			arrivalOrder = count,
			connections = {},
			participantConnections = {}
		}

		table.insert(v5, v8)

		local function observeParticipant(child2) -- 2 equivalent calls inferred from this helper
			if child2.ClassName == "FriendsCallingParticipant" and not v8.participantConnections[child2] then
				v8.participantConnections[child2] = child2.Changed:Connect(function(property: string)
					Logger:debug(
						"{} - child.Changed: property {}, userId={}, callId={}",
						script.Name,
						property,
						child2.UserId,
						child.CallId or ""
					)

					if
						FFlagFriendsCallingDebugTraceLua
						and (property == "Status" or property == "IsLocalMuted" or property == "LeaveReason" or property == "Error")
					then
						local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
						local participantPropertyChanged = FriendsCallingTelemetryEvent.ParticipantPropertyChanged
						local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
						local v9 = callIdOf(child) -- inferred equivalent call
						logFriendsCallingTelemetry(friendsCallingStore, participantPropertyChanged, checkPoint, v9, {
							property = property,
							value = traceValue(child2[property]) -- inferred equivalent call
						})
					end

					publish()
				end)
			end
		end

		local function unobserveParticipant(child2) -- 1 equivalent call inferred from this helper
			local participantConnection = v8.participantConnections[child2]

			if participantConnection then
				participantConnection:Disconnect()
				v8.participantConnections[child2] = nil
			end
		end

		table.insert(v8.connections, child.Changed:Connect(function(property: string)
			Logger:debug(
				"{} - call.Changed: property {}, callId={}, phase={}",
				script.Name,
				property,
				child.CallId or "",
				child.Phase.Name
			)

			if FFlagFriendsCallingDebugTraceLua and v[property] then
				local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
				local callPropertyChanged = FriendsCallingTelemetryEvent.CallPropertyChanged
				local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
				local v9 = callIdOf(child) -- inferred equivalent call
				logFriendsCallingTelemetry(friendsCallingStore, callPropertyChanged, checkPoint, v9, {
					property = property,
					value = traceValue(child[property]) -- inferred equivalent call
				})
			end

			publish()
		end))

		table.insert(v8.connections, child.ChildAdded:Connect(function(child2)
			if child2.ClassName == "FriendsCallingParticipant" then
				Logger:debug(
					"{} - call.ChildAdded: userId={}, callId={}",
					script.Name,
					child2.UserId,
					child.CallId or ""
				)

				if FFlagFriendsCallingDebugTraceLua then
					local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
					local participantAdded = FriendsCallingTelemetryEvent.ParticipantAdded
					local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
					local v9 = callIdOf(child) -- inferred equivalent call
					logFriendsCallingTelemetry(friendsCallingStore, participantAdded, checkPoint, v9, {
						participantCount = participantCount(child), -- inferred equivalent call
						status = traceValue(child2.Status) -- inferred equivalent call
					})
				end
			end

			observeParticipant(child2) -- inferred equivalent call
			publish()
		end))

		table.insert(v8.connections, child.ChildRemoved:Connect(function(child2)
			if child2.ClassName == "FriendsCallingParticipant" then
				Logger:debug(
					"{} - call.ChildRemoved: userId={}, callId={}",
					script.Name,
					child2.UserId,
					child.CallId or ""
				)

				if FFlagFriendsCallingDebugTraceLua then
					local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
					local participantRemoved = FriendsCallingTelemetryEvent.ParticipantRemoved
					local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
					local v9 = callIdOf(child) -- inferred equivalent call
					logFriendsCallingTelemetry(friendsCallingStore, participantRemoved, checkPoint, v9, {
						participantCount = participantCount(child), -- inferred equivalent call
						status = traceValue(child2.Status) -- inferred equivalent call
					})
				end
			end

			unobserveParticipant(child2) -- inferred equivalent call
			publish()
		end))

		for _, child2 in child:GetChildren() do
			observeParticipant(child2) -- inferred equivalent call
		end

		publish()
	end

	Logger:debug("{} - created: watching {} for FriendsCallingInstance", script.Name, instance.ClassName)

	local childAddedConnection = instance.ChildAdded:Connect(function(child)
		if child.ClassName == "FriendsCallingInstance" then
			observeCall(child)
		end
	end)
	local childRemovedConnection = instance.ChildRemoved:Connect(function(child)
		if child.ClassName == "FriendsCallingInstance" then
			unobserveCall(child)
		end
	end)

	for _, child in instance:GetChildren() do
		if child.ClassName == "FriendsCallingInstance" then
			observeCall(child)
		end
	end

	return {
		getCalls = signal,
		getCall = signal2,
		getCallId = getCallId,
		getHasCall = getHasCall,
		getCallEndedReason = getCallEndedReason,
		getIsExpanded = signal3,
		expand = function()
			v4(true)
		end,
		collapse = function()
			v4(false)
		end,
		clearCallEndedReason = clearCallEndedReason,
		cleanup = function()
			Logger:debug("{} - store cleanup", script.Name)
			childAddedConnection:Disconnect()
			childRemovedConnection:Disconnect()

			for _, v8 in v5 do
				disconnectObservedCall(v8)
			end

			table.clear(v5)
			local v8 = v6 ~= nil
			v6 = nil
			v2({})
			v3(nil)

			if v8 then
				v4(true)
			end

			if FFlagFriendsCallingCallEndedSnackbar then
				clearCallEndedReason() -- inferred equivalent call
			end
		end
	}
end
