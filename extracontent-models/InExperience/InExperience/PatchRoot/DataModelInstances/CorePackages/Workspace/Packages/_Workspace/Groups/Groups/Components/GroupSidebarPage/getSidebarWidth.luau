local function getSidebarWidth(p: number): number
	if p < 700 then
		return 216
	end

	return if p < 1140 then 256 else 327
end

return getSidebarWidth
