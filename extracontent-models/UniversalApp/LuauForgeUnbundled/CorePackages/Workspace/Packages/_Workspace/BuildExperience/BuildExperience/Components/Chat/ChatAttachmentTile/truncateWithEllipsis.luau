local function truncateWithEllipsis(value, p2)
	local v5 = utf8.offset(value, p2 + 1)

	if v5 == nil or not (v5 <= #value) then
		return value
	end

	return string.sub(value, 1, v5 - 1) .. "…"
end

return truncateWithEllipsis
