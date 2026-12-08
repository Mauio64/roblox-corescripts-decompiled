local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Signals = require(parent.Signals)

require(FriendsCalling.Stores.GetFriendsCallingStore.createFriendsCallingStore)

local function getCallSignature(data)
	local v = { data.phase.Name, data.endReason.Name, (tostring(data.initiatorUserId)) }

	for _, participant in data.participants do
		table.insert(v, `{participant.userId}:{participant.status.Name}:{participant.leaveReason}:{participant.error}`)
	end

	return table.concat(v, "|")
end

local function mergeParticipants(call, p)
	if call == nil then
		return p
	end

	local clone = table.clone(p.participants)

	for _, participant in call.participants do
		local v = false

		for _, participant2 in p.participants do
			if participant2.userId == participant.userId then
				v = true
				break
			end
		end

		if v then
			continue
		end

		local clone2 = table.clone(participant)

		if clone2.leaveReason == "None" then
			clone2.leaveReason = "RemovedFromInstance"
		end

		table.insert(clone, clone2)
	end

	local clone2 = table.clone(p)
	clone2.participants = clone
	return clone2
end

local function mergeCallingState(callingState, p)
	if callingState == nil or type(callingState.participants) ~= "table" then
		return p
	end

	local clone = table.clone(callingState.participants)

	if type(p.participants) == "table" then
		for k, participant in p.participants do
			clone[k] = participant
		end
	end

	local clone2 = table.clone(p)
	clone2.participants = clone
	return clone2
end

return function(callback, object, callback2)
	local signal, v = Signals.createSignal({})

	local v2 = {}

	local callIdSet = {}

	local function isLive(callId: string): boolean -- 1 equivalent call inferred from this helper
		for _, v3 in callback(false) do
			if v3.callId == callId then
				return true
			end
		end

		return false
	end

	local function record(callId: string, fn)
		if callId == "" then
			return
		end

		local localUserId = callback2()
		local v3 = v2[callId]

		if v3 == nil then
			v2[callId] = { localUserId = localUserId }
		elseif v3.localUserId ~= localUserId then
			return
		end

		local v4 = {}
		local v5 = { callId = callId, localUserId = localUserId, updatedAt = "" }
		local v6 = nil

		for k, v7 in signal(false) do
			if v7.localUserId ~= localUserId then
				continue
			end

			if v7.callId == callId then
				v5 = table.clone(v7)
				v6 = k
			else
				table.insert(v4, v7)
			end
		end

		if fn(v5) or v6 == nil then
			v5.updatedAt = DateTime.now():ToIsoDate()

			local v7 = { v5 }

			for _, v8 in v4 do
				table.insert(v7, v8)
			end

			local count = #v7

			while #v7 > 3 and count > 1 do
				if not isLive(v7[count].callId) then -- inferred equivalent call
					table.remove(v7, count)
				end

				count -= 1
			end

			v(v7)
		else
			local clone = table.clone(signal(false))
			clone[v6] = v5
			v(clone)
		end
	end

	local effect = Signals.createEffect(function(p)
		for _, v3 in callback(p) do
			record(v3.callId, function(state): boolean
				local call = state.call
				local call2 = mergeParticipants(call, v3)
				state.call = call2

				if state.callingState == nil and not callIdSet[v3.callId] then
					callIdSet[v3.callId] = true

					local success, result = pcall(function()
						return object:GetCallingState(v3.callId)
					end)

					if success and type(result) == "table" and result.status ~= nil then
						state.callingState = result
					end
				end

				return call == nil or getCallSignature(call) ~= getCallSignature(call2)
			end)
		end
	end)

	local onCallingStateChangeConnection = object.OnCallingStateChange:Connect(function(p)
		local callId = p.callId

		if type(callId) ~= "string" then
			return
		end

		record(callId, function(p2): boolean
			p2.callingState = mergeCallingState(p2.callingState, p)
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
