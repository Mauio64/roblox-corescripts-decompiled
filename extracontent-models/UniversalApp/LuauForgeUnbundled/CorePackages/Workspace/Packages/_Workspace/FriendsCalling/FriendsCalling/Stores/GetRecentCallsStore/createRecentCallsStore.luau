local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Signals")

require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore/createFriendsCallingStore")

local function getCallSignature(data)
	local v5 = { data.phase.Name, data.endReason.Name, (tostring(data.initiatorUserId)) }

	for k, participant in data.participants do
		table.insert(
			v5,
			`{participant.userId}:{participant.status.Name}:{participant.leaveReason}:{participant.error}`
		)
	end

	return table.concat(v5, "|")
end

local function mergeParticipants(call, p2)
	if call == nil then
		return p2
	end

	local clone = table.clone(p2.participants)

	for k, participant in call.participants do
		local v5 = false

		for k2, participant2 in p2.participants do
			if participant2.userId == participant.userId then
				v5 = true
				break
			end
		end

		if v5 then
			continue
		end

		local clone2 = table.clone(participant)

		if clone2.leaveReason == "None" then
			clone2.leaveReason = "RemovedFromInstance"
		end

		table.insert(clone, clone2)
	end

	local clone2 = table.clone(p2)
	clone2.participants = clone
	return clone2
end

local function mergeCallingState(callingState, p2)
	if callingState == nil or type(callingState.participants) ~= "table" then
		return p2
	end

	local clone = table.clone(callingState.participants)

	if type(p2.participants) == "table" then
		for k, participant in p2.participants do
			clone[k] = participant
		end
	end

	local clone2 = table.clone(p2)
	clone2.participants = clone
	return clone2
end

return function(callback, object, callback2)
	local signal, v5 = Signals.createSignal({})

	local v6 = {}

	local callIdSet = {}

	local function isLive(p2): boolean
		for k, v7 in callback(false) do
			if v7.callId == p2 then
				return true
			end
		end

		return false
	end

	local function record(callId, fn)
		if callId == "" then
			return
		end

		local v7 = callback2()
		local v8 = v6[callId]

		if v8 == nil then
			v6[callId] = { localUserId = v7 }
		elseif v8.localUserId ~= v7 then
			return
		end

		local v9 = {}
		local v10 = { callId = callId, localUserId = v7, updatedAt = "" }
		local v11 = nil

		for k, v12 in signal(false) do
			if v12.localUserId ~= v7 then
				continue
			end

			if v12.callId == callId then
				v10 = table.clone(v12)
				v11 = k
			else
				table.insert(v9, v12)
			end
		end

		if fn(v10) or v11 == nil then
			v10.updatedAt = DateTime.now():ToIsoDate()

			local v12 = { v10 }

			for k, v13 in v9 do
				table.insert(v12, v13)
			end

			local count = #v12

			while #v12 > 3 and count > 1 do
				local callId2 = v12[count].callId
				local flag = true
				local v13

				for k, v14 in callback(false) do
					if v14.callId == callId2 then
						v13 = true
						flag = false
						break
					end
				end

				if flag then
					v13 = false
				end

				if not v13 then
					table.remove(v12, count)
				end

				count -= 1
			end

			v5(v12)
		else
			local clone = table.clone(signal(false))
			clone[v11] = v10
			v5(clone)
		end
	end

	local effect = Signals.createEffect(function(p2)
		for k, v7 in callback(p2) do
			record(v7.callId, function(state): boolean
				local call = state.call
				local v8 = mergeParticipants(call, v7)
				state.call = v8

				if state.callingState == nil and not callIdSet[v7.callId] then
					callIdSet[v7.callId] = true

					local success, result = pcall(function()
						return object:GetCallingState(v7.callId)
					end)

					if success and type(result) == "table" and result.status ~= nil then
						state.callingState = result
					end
				end

				return call == nil or getCallSignature(call) ~= getCallSignature(v8)
			end)
		end
	end)

	local onCallingStateChangeConnection = object.OnCallingStateChange:Connect(function(p2)
		local callId = p2.callId

		if type(callId) ~= "string" then
			return
		end

		record(callId, function(p3): boolean
			p3.callingState = mergeCallingState(p3.callingState, p2)
			return true
		end)
	end)

	return {
		getRecentCalls = signal,
		cleanup = function()
			effect()
			onCallingStateChangeConnection:Disconnect()
		end
	}
end
