local function looksLikeUserId(value): boolean
	local v5 = typeof(value) ~= "number" and typeof(value) ~= "string" and "" or tostring(value)
	local v6 = if string.match(v5, "^%d+$") then tonumber(v5) else nil
	return v6 ~= nil and v6 > 0 and v6 < 9007199254740992
end

return looksLikeUserId
