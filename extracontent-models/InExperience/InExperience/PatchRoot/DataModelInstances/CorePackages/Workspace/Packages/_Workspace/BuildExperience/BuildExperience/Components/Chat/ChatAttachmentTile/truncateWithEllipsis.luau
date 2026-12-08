local function truncateWithEllipsis(value: string, p: number)
	local v = utf8.offset(value, p + 1)

	if v == nil or not (v <= #value) then
		return value
	end

	return string.sub(value, 1, v - 1) .. "…"
end

return truncateWithEllipsis
