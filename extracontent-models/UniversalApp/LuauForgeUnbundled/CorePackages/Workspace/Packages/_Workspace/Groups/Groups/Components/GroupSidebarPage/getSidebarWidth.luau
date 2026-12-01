local function getSidebarWidth(p2): number
	if p2 < 700 then
		return 216
	end

	if p2 < 1140 then
		return 256
	end

	return 288
end

return getSidebarWidth
