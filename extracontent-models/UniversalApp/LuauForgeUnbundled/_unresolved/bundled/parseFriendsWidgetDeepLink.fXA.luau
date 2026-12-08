local function parseDigits(value)
	if value and string.match(value, "^%d+$") then
		return value
	end

	return nil
end

local function parseFriendsWidgetDeepLink(data)
	local userid = if data.userid and string.match(data.userid, "^[1-9]%d*$") then data.userid else nil

	if not userid then
		return nil
	end

	local universeid = data.universeid

	if not (universeid and string.match(universeid, "^%d+$")) then
		universeid = nil
	end

	local position = data.position

	if not (position and string.match(position, "^%d+$")) then
		position = nil
	end

	local fetchedatms = data.fetchedatms

	if not (fetchedatms and string.match(fetchedatms, "^%d+$")) then
		fetchedatms = nil
	end

	local tapid = data.tapid

	if not (tapid and string.match(tapid, "^%d+$")) then
		tapid = nil
	end

	local v6 = if data.presence and string.match(data.presence, "^[0-3]$") then tonumber(data.presence) else nil

	if universeid == "0" then
		universeid = nil
	end

	local v7 = if position then tonumber(position) else nil

	local v8 = if fetchedatms then tonumber(fetchedatms) else nil
	return {
		userId = userid,
		tapId = tapid,
		presenceType = v6,
		universeId = universeid,
		position = v7,
		fetchedAtMs = v8
	}
end

return parseFriendsWidgetDeepLink
