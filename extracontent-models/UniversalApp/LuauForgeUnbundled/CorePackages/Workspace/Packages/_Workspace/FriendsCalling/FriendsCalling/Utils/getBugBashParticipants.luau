require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetRecentCallsStore/createRecentCallsStore")

local function getCallingParticipant(p2, p3)
	if p2 == nil or type(p2.participants) ~= "table" then
		return nil
	end

	local participant = p2.participants[tostring(p3)]

	if type(participant) == "table" then
		return participant
	end

	return nil
end

local function getName(p2, p3)
	if p2 then
		for k, v5 in { "combinedName", "displayName" } do
			local v6 = p2[v5]

			if type(v6) == "string" and v6 ~= "" then
				return v6
			end
		end
	end

	return `User {p3}`
end

local function getUserIds(item)
	local userIds = {}
	local function add(p2)
		if p2 ~= nil and p2 ~= 0 and not table.find(userIds, p2) then
			table.insert(userIds, p2)
		end
	end

	if item.call then
		local initiatorUserId = item.call.initiatorUserId

		if initiatorUserId ~= nil and initiatorUserId ~= 0 and not table.find(userIds, initiatorUserId) then
			table.insert(userIds, initiatorUserId)
		end

		for k, participant in item.call.participants do
			local userId = participant.userId

			if userId == nil or userId == 0 or table.find(userIds, userId) then
				continue
			end

			table.insert(userIds, userId)
		end
	end

	local callingState = item.callingState

	if not callingState or type(callingState.participants) ~= "table" then
		return userIds
	end

	for k in callingState.participants do
		local v5 = tonumber(k)

		if v5 == nil or v5 == 0 or table.find(userIds, v5) then
			continue
		end

		table.insert(userIds, v5)
	end

	return userIds
end

local function getBugBashParticipants(items, p2)
	local set = {}
	local bugBashParticipants = {}

	for k, item in items do
		local call = item.call
		local callingState = item.callingState

		for k2, v5 in getUserIds(item) do
			if v5 == p2 or set[v5] then
				continue
			end

			set[v5] = true
			local v6

			if not (callingState == nil or type(callingState.participants) ~= "table") then
				v6 = callingState.participants[tostring(v5)]

				if type(v6) ~= "table" then
					v6 = nil
				end
			end

			local v7

			if call and call.initiatorUserId ~= 0 then
				v7 = call.initiatorUserId == v5 and "caller" or "callee"
			else
				v7 = callingState and callingState.direction == "INCOMING" and "caller" or "callee"
			end

			local v8 = ""

			if call then
				for k3, participant in call.participants do
					if participant.userId == v5 then
						v8 = participant.status.Name
						break
					end
				end
			end

			if v8 == "" and v6 and type(v6.status) == "string" then
				v8 = v6.status
			end

			table.insert(bugBashParticipants, {
				userId = v5,
				name = getName(v6, v5),
				role = v7,
				status = v8,
				callId = item.callId
			})
		end
	end

	return bugBashParticipants
end

return getBugBashParticipants
