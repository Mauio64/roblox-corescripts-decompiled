local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Signals")

local FFlagFriendsCallingCallEndedSnackbar = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingCallEndedSnackbar")
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingDebugTraceLua")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Telemetry/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetrySurface")
local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Logger")
local isRingingForSomeoneElse = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/isRingingForSomeoneElse")

local friendsCallingEndReason = Enum.FriendsCallingEndReason
local friendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local friendsCallingPhase = Enum.FriendsCallingPhase

local set = {
	[friendsCallingEndReason.Failed] = true,
	[friendsCallingEndReason.RemoteHangup] = true
}

local v5 = { Phase = true, EndReason = true, IsDeafened = true, ConversationId = true }

local function traceValue(value)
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

local function callIdOf(p2)
	local callId = p2.CallId

	if typeof(callId) == "string" then
		return callId
	end

	return ""
end

local function participantCount(instance)
	local count = 0

	for i, child in instance:GetChildren() do
		if child.ClassName == "FriendsCallingParticipant" then
			count += 1
		end
	end

	return count
end

local function readParticipant(data)
	return {
		userId = data.UserId,
		status = data.Status,
		leaveReason = data.LeaveReason.Name,
		volume = data.Volume,
		isLocalMuted = data.IsLocalMuted,
		isSpeaking = data.IsSpeaking,
		error = data.Error.Name
	}
end

local function readCall(instance)
	local v6 = {}

	for i, child in instance:GetChildren() do
		if child.ClassName == "FriendsCallingParticipant" then
			table.insert(v6, {
				userId = child.UserId,
				status = child.Status,
				leaveReason = child.LeaveReason.Name,
				volume = child.Volume,
				isLocalMuted = child.IsLocalMuted,
				isSpeaking = child.IsSpeaking,
				error = child.Error.Name
			})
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
		participants = v6
	}
end

local function isCurrentCandidate(p2): boolean
	return p2.phase ~= friendsCallingPhase.Ended and not isRingingForSomeoneElse(p2)
end

local function disconnectObservedCall(p2)
	for k, connection in p2.connections do
		connection:Disconnect()
	end

	for k, participantConnection in p2.participantConnections do
		participantConnection:Disconnect()
	end
end

return function(instance)
	local signal, v6 = Signals.createSignal({})
	local signal2, v7 = Signals.createSignal(nil)
	local signal3, v8 = Signals.createSignal(true)
	local computed = Signals.createComputed(function(p2)
		local v9 = signal2(p2)

		if v9 then
			return v9.callId
		end

		return nil
	end)

	local computed2 = Signals.createComputed(function(p2): boolean
		return signal2(p2) ~= nil
	end)

	local v9 = {}
	local count = 0
	local v10 = nil
	local v11, v12

	if FFlagFriendsCallingCallEndedSnackbar then
		v11, v12 = Signals.createSignal(nil)
	else
		v12 = function(p2) end

		v11 = function(p2): nil
			return nil
		end
	end

	local function publish()
		local clone = table.clone(v9)
		table.sort(clone, function(a, b): boolean
			return a.arrivalOrder < b.arrivalOrder
		end)

		local v13 = {}
		local v14 = nil
		local v15 = nil

		for k, v16 in clone do
			local v17 = readCall(v16.instance)
			table.insert(v13, v17)

			if v14 ~= nil then
				continue
			end

			local v18 = not (v17.phase == friendsCallingPhase.Ended) and not isRingingForSomeoneElse(v17)

			if not v18 then
				continue
			end

			v15 = v16
			v14 = v17
		end

		local v16 = v10
		v10 = v15
		v6(v13)
		v7(v14)

		if v16 ~= nil and v16 ~= v15 then
			v8(true)
		end

		Logger:debug(
			"{} - published: calls={}, hasCall={}, callId={}, phase={}, endReason={}, participants={}",
			"createFriendsCallingStore",
			#v13,
			tostring(v14 ~= nil),
			v14 and v14.callId or "",
			not v14 and "" or v14.phase.Name,
			not v14 and "" or v14.endReason.Name,
			v14 and #v14.participants or 0
		)
	end

	local function unobserveCall(child)
		for k, v13 in v9 do
			if v13.instance == child then
				local endReason

				if FFlagFriendsCallingCallEndedSnackbar and child.Phase == friendsCallingPhase.Ended and set[child.EndReason] then
					endReason = child.EndReason
				end

				Logger:debug(
					"{} - unobserveCall: callId={}, phase={}",
					"createFriendsCallingStore",
					child.CallId or "",
					child.Phase.Name
				)

				if FFlagFriendsCallingDebugTraceLua then
					local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
					local callUnobserved = FriendsCallingTelemetryEvent.CallUnobserved
					local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
					local callId = child.CallId
					local v15 = typeof(callId) ~= "string" and "" or callId

					local phase = child.Phase
					local v17

					if typeof(phase) == "EnumItem" then
						v17 = phase.Name
					elseif typeof(phase) == "table" then
						v17 = phase.Name

						if typeof(v17) ~= "string" then
							v17 = tostring(phase)
						end
					else
						v17 = tostring(phase)
					end

					local endReason2 = child.EndReason
					local v18

					if typeof(endReason2) == "EnumItem" then
						v18 = endReason2.Name
					elseif typeof(endReason2) == "table" then
						v18 = endReason2.Name

						if typeof(v18) ~= "string" then
							v18 = tostring(endReason2)
						end
					else
						v18 = tostring(endReason2)
					end

					logFriendsCallingTelemetry(friendsCallingStore, callUnobserved, checkPoint, v15, {
						phase = v17,
						endReason = v18
					})
				end

				disconnectObservedCall(v13)
				table.remove(v9, k)

				if endReason ~= nil then
					v12(endReason)
				end

				publish()
				break
			end
		end
	end

	local function observeCall(child)
		for k, v13 in v9 do
			if v13.instance == child then
				return
			end
		end

		Logger:debug(
			"{} - observeCall: callId={}, phase={}",
			"createFriendsCallingStore",
			child.CallId or "",
			child.Phase.Name
		)

		if FFlagFriendsCallingDebugTraceLua then
			local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
			local callObserved = FriendsCallingTelemetryEvent.CallObserved
			local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
			local callId = child.CallId
			local v14 = typeof(callId) ~= "string" and "" or callId

			local phase = child.Phase
			local v16

			if typeof(phase) == "EnumItem" then
				v16 = phase.Name
			elseif typeof(phase) == "table" then
				v16 = phase.Name

				if typeof(v16) ~= "string" then
					v16 = tostring(phase)
				end
			else
				v16 = tostring(phase)
			end

			local endReason = child.EndReason
			local v17

			if typeof(endReason) == "EnumItem" then
				v17 = endReason.Name
			elseif typeof(endReason) == "table" then
				v17 = endReason.Name

				if typeof(v17) ~= "string" then
					v17 = tostring(endReason)
				end
			else
				v17 = tostring(endReason)
			end

			logFriendsCallingTelemetry(friendsCallingStore, callObserved, checkPoint, v14, {
				phase = v16,
				endReason = v17
			})
		end

		count += 1
		local v13 = {
			instance = child,
			arrivalOrder = count,
			connections = {},
			participantConnections = {}
		}

		table.insert(v9, v13)

		local function observeParticipant(instance2)
			if
				instance2.ClassName == "FriendsCallingParticipant"
				and not v13.participantConnections[instance2]
			then
				v13.participantConnections[instance2] = instance2.Changed:Connect(function(p2)
					Logger:debug(
						"{} - child.Changed: property {}, userId={}, callId={}",
						"createFriendsCallingStore",
						p2,
						instance2.UserId,
						child.CallId or ""
					)

					if
						FFlagFriendsCallingDebugTraceLua
						and (p2 == "Status" or p2 == "IsLocalMuted" or p2 == "LeaveReason" or p2 == "Error")
					then
						local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
						local participantPropertyChanged = FriendsCallingTelemetryEvent.ParticipantPropertyChanged
						local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
						local callId = child.CallId
						local v15 = typeof(callId) ~= "string" and "" or callId

						local v17 = instance2[p2]
						local v18

						if typeof(v17) == "EnumItem" then
							v18 = v17.Name
						elseif typeof(v17) == "table" then
							v18 = v17.Name

							if typeof(v18) ~= "string" then
								v18 = tostring(v17)
							end
						else
							v18 = tostring(v17)
						end

						logFriendsCallingTelemetry(friendsCallingStore, participantPropertyChanged, checkPoint, v15, {
							property = p2,
							value = v18
						})
					end

					publish()
				end)
			end
		end

		local function unobserveParticipant(p2)
			local participantConnection = v13.participantConnections[p2]

			if participantConnection then
				participantConnection:Disconnect()
				v13.participantConnections[p2] = nil
			end
		end

		table.insert(v13.connections, child.Changed:Connect(function(p2)
			Logger:debug(
				"{} - call.Changed: property {}, callId={}, phase={}",
				"createFriendsCallingStore",
				p2,
				child.CallId or "",
				child.Phase.Name
			)

			if FFlagFriendsCallingDebugTraceLua and v5[p2] then
				local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
				local callPropertyChanged = FriendsCallingTelemetryEvent.CallPropertyChanged
				local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
				local callId = child.CallId
				local v15 = typeof(callId) ~= "string" and "" or callId

				local v17 = child[p2]
				local v18

				if typeof(v17) == "EnumItem" then
					v18 = v17.Name
				elseif typeof(v17) == "table" then
					v18 = v17.Name

					if typeof(v18) ~= "string" then
						v18 = tostring(v17)
					end
				else
					v18 = tostring(v17)
				end

				logFriendsCallingTelemetry(friendsCallingStore, callPropertyChanged, checkPoint, v15, {
					property = p2,
					value = v18
				})
			end

			publish()
		end))

		table.insert(v13.connections, child.ChildAdded:Connect(function(child2)
			if child2.ClassName == "FriendsCallingParticipant" then
				Logger:debug(
					"{} - call.ChildAdded: userId={}, callId={}",
					"createFriendsCallingStore",
					child2.UserId,
					child.CallId or ""
				)

				if FFlagFriendsCallingDebugTraceLua then
					local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
					local participantAdded = FriendsCallingTelemetryEvent.ParticipantAdded
					local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
					local callId = child.CallId
					local v15 = typeof(callId) ~= "string" and "" or callId
					local count2 = 0
					local v16 = { participantCount = 0, status = 0 }

					for i, child3 in child:GetChildren() do
						if child3.ClassName == "FriendsCallingParticipant" then
							count2 += 1
						end
					end

					v16.participantCount = count2
					local status = child2.Status
					local v17

					if typeof(status) == "EnumItem" then
						v17 = status.Name
					elseif typeof(status) == "table" then
						v17 = status.Name

						if typeof(v17) ~= "string" then
							v17 = tostring(status)
						end
					else
						v17 = tostring(status)
					end

					v16.status = v17
					logFriendsCallingTelemetry(friendsCallingStore, participantAdded, checkPoint, v15, v16)
				end
			end

			if
				child2.ClassName == "FriendsCallingParticipant"
				and not v13.participantConnections[child2]
			then
				v13.participantConnections[child2] = child2.Changed:Connect(function(p2)
					Logger:debug(
						"{} - child.Changed: property {}, userId={}, callId={}",
						"createFriendsCallingStore",
						p2,
						child2.UserId,
						child.CallId or ""
					)

					if
						FFlagFriendsCallingDebugTraceLua
						and (p2 == "Status" or p2 == "IsLocalMuted" or p2 == "LeaveReason" or p2 == "Error")
					then
						local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
						local participantPropertyChanged = FriendsCallingTelemetryEvent.ParticipantPropertyChanged
						local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
						local callId = child.CallId
						local v15 = typeof(callId) ~= "string" and "" or callId

						local v17 = child2[p2]
						local v18

						if typeof(v17) == "EnumItem" then
							v18 = v17.Name
						elseif typeof(v17) == "table" then
							v18 = v17.Name

							if typeof(v18) ~= "string" then
								v18 = tostring(v17)
							end
						else
							v18 = tostring(v17)
						end

						logFriendsCallingTelemetry(friendsCallingStore, participantPropertyChanged, checkPoint, v15, {
							property = p2,
							value = v18
						})
					end

					publish()
				end)
			end

			publish()
		end))

		table.insert(v13.connections, child.ChildRemoved:Connect(function(child2)
			if child2.ClassName == "FriendsCallingParticipant" then
				Logger:debug(
					"{} - call.ChildRemoved: userId={}, callId={}",
					"createFriendsCallingStore",
					child2.UserId,
					child.CallId or ""
				)

				if FFlagFriendsCallingDebugTraceLua then
					local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
					local participantRemoved = FriendsCallingTelemetryEvent.ParticipantRemoved
					local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
					local callId = child.CallId
					local v15 = typeof(callId) ~= "string" and "" or callId
					local count2 = 0
					local v16 = { participantCount = 0, status = 0 }

					for i, child3 in child:GetChildren() do
						if child3.ClassName == "FriendsCallingParticipant" then
							count2 += 1
						end
					end

					v16.participantCount = count2
					local status = child2.Status
					local v17

					if typeof(status) == "EnumItem" then
						v17 = status.Name
					elseif typeof(status) == "table" then
						v17 = status.Name

						if typeof(v17) ~= "string" then
							v17 = tostring(status)
						end
					else
						v17 = tostring(status)
					end

					v16.status = v17
					logFriendsCallingTelemetry(friendsCallingStore, participantRemoved, checkPoint, v15, v16)
				end
			end

			local participantConnection = v13.participantConnections[child2]

			if participantConnection then
				participantConnection:Disconnect()
				v13.participantConnections[child2] = nil
			end

			publish()
		end))

		for i, child2 in child:GetChildren() do
			if child2.ClassName ~= "FriendsCallingParticipant" or v13.participantConnections[child2] then
				continue
			end

			v13.participantConnections[child2] = child2.Changed:Connect(function(p2)
				Logger:debug(
					"{} - child.Changed: property {}, userId={}, callId={}",
					"createFriendsCallingStore",
					p2,
					child2.UserId,
					child.CallId or ""
				)

				if
					FFlagFriendsCallingDebugTraceLua
					and (p2 == "Status" or p2 == "IsLocalMuted" or p2 == "LeaveReason" or p2 == "Error")
				then
					local friendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
					local participantPropertyChanged = FriendsCallingTelemetryEvent.ParticipantPropertyChanged
					local checkPoint = FriendsCallingTelemetryEventType.CheckPoint
					local callId = child.CallId
					local v15 = typeof(callId) ~= "string" and "" or callId

					local v17 = child2[p2]
					local v18

					if typeof(v17) == "EnumItem" then
						v18 = v17.Name
					elseif typeof(v17) == "table" then
						v18 = v17.Name

						if typeof(v18) ~= "string" then
							v18 = tostring(v17)
						end
					else
						v18 = tostring(v17)
					end

					logFriendsCallingTelemetry(friendsCallingStore, participantPropertyChanged, checkPoint, v15, {
						property = p2,
						value = v18
					})
				end

				publish()
			end)
		end

		publish()
	end

	Logger:debug(
		"{} - created: watching {} for FriendsCallingInstance",
		"createFriendsCallingStore",
		instance.ClassName
	)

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

	for i, child in instance:GetChildren() do
		if child.ClassName == "FriendsCallingInstance" then
			observeCall(child)
		end
	end

	return {
		getCalls = signal,
		getCall = signal2,
		getCallId = computed,
		getHasCall = computed2,
		getCallEndedReason = v11,
		getIsExpanded = signal3,
		expand = function()
			v8(true)
		end,
		collapse = function()
			v8(false)
		end,
		clearCallEndedReason = function()
			v12(nil)
		end,
		cleanup = function()
			Logger:debug("{} - store cleanup", "createFriendsCallingStore")
			childAddedConnection:Disconnect()
			childRemovedConnection:Disconnect()

			for k, v13 in v9 do
				disconnectObservedCall(v13)
			end

			table.clear(v9)
			local v13 = v10 ~= nil
			v10 = nil
			v6({})
			v7(nil)

			if v13 then
				v8(true)
			end

			if FFlagFriendsCallingCallEndedSnackbar then
				v12(nil)
			end
		end
	}
end
