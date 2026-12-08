local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

require(FriendsCalling.Stores.GetRecentCallsStore.createRecentCallsStore)

local function getCallingParticipant(callingState, p: number) -- 1 equivalent call inferred from this helper
	if callingState == nil or type(callingState.participants) ~= "table" then
		return nil
	end

	local participant = callingState.participants[tostring(p)]
	return if type(participant) == "table" then participant else nil
end

local function getName(callingParticipant, p: number)
	if callingParticipant then
		for _, v in { "combinedName", "displayName" } do
			local v2 = callingParticipant[v]

			if type(v2) == "string" and v2 ~= "" then
				return v2
			end
		end
	end

	return `User {p}`
end

local function getUserIds(item)
	local userIds = {}
	local function add(p: number?) -- 3 equivalent calls inferred from this helper
		if p ~= nil and p ~= 0 and not table.find(userIds, p) then
			table.insert(userIds, p)
		end
	end

	if item.call then
		add(item.call.initiatorUserId) -- inferred equivalent call

		for _, participant in item.call.participants do
			add(participant.userId) -- inferred equivalent call
		end
	end

	local callingState = item.callingState

	if callingState and type(callingState.participants) == "table" then
		for k in callingState.participants do
			add(tonumber(k)) -- inferred equivalent call
		end
	end

	return userIds
end

local function getBugBashParticipants(items, p: number?)
	local set = {}
	local bugBashParticipants = {}

	for _, item in items do
		local call = item.call
		local callingState = item.callingState

		for _, userId in getUserIds(item) do
			if userId == p or set[userId] then
				continue
			end

			set[userId] = true
			local callingParticipant = getCallingParticipant(callingState, userId) -- inferred equivalent call
			local role

			if call and call.initiatorUserId ~= 0 then
				role = call.initiatorUserId == userId and "caller" or "callee"
			else
				role = callingState and callingState.direction == "INCOMING" and "caller" or "callee"
			end

			local status = ""

			if call then
				for _, participant in call.participants do
					if participant.userId == userId then
						status = participant.status.Name
						break
					end
				end
			end

			if status == "" and callingParticipant and type(callingParticipant.status) == "string" then
				status = callingParticipant.status
			end

			table.insert(bugBashParticipants, {
				userId = userId,
				name = getName(callingParticipant, userId),
				role = role,
				status = status,
				callId = item.callId
			})
		end
	end

	return bugBashParticipants
end

return getBugBashParticipants
