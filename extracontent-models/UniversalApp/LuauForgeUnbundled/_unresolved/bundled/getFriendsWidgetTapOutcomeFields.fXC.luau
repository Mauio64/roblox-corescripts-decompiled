require("@luauforge/bundled/ekv")

local v5 = { [0] = "Offline", [1] = "Online", [2] = "InGame", [3] = "InStudio" }

local function getMatchCategory(shownPresenceType, shownUniverseId, live): string
	local v6 = if shownPresenceType then v5[shownPresenceType] else nil

	if v6 == nil or live == nil then
		return "Unknown"
	end

	local userPresenceType = live.userPresenceType

	if v6 == "InGame" and userPresenceType == "InGame" then
		local v7 = if not (live.universeId == "" or live.universeId == "0") then live.universeId else nil

		if shownUniverseId == v7 then
			return "Same"
		end

		return "ChangedGame"
	end

	if v6 == userPresenceType then
		return "Same"
	end

	if userPresenceType == "Offline" then
		return "WentOffline"
	end

	if v6 == "InGame" then
		return "LeftGame"
	end

	if userPresenceType == "InGame" then
		return "StartedPlaying"
	end

	if v6 == "Offline" then
		return "CameOnline"
	end

	return "Other"
end

local function getFriendsWidgetTapOutcomeFields(data)
	local live = data.live
	return {
		tapId = data.tapId or "",
		livePresence = not live and "" or live.userPresenceType,
		liveUniverseId = not live and "" or live.universeId,
		matchCategory = getMatchCategory(data.shownPresenceType, data.shownUniverseId, live),
		refreshResult = data.refreshResult,
		refreshLatencyMs = not data.refreshLatencyMs and "" or tostring(data.refreshLatencyMs),
		routedTo = data.routedTo
	}
end

return getFriendsWidgetTapOutcomeFields
