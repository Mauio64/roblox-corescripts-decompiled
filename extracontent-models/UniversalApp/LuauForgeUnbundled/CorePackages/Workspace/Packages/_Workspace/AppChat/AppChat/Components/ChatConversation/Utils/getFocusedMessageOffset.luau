local function getFocusedMessageOffset(p2, p3, p4, p5, p6)
	local v5 = p2 - p4
	local v6 = p2 + p3

	if v5 < p5 then
		return p5 - v5
	end

	local v7 = v6 - v5

	if p6 - p5 < v7 then
		return p5 - v5
	end

	if p6 < v6 then
		return p6 - v6
	end

	return 0
end

return getFocusedMessageOffset
