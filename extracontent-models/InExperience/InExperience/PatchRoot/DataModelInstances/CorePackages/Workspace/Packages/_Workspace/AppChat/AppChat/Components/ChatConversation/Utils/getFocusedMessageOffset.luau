local function getFocusedMessageOffset(p: number, p2: number, p3: number, p4: number, p5: number)
	local v = p - p3
	local v2 = p + p2

	if v < p4 then
		return p4 - v
	end

	local v3 = v2 - v

	if p5 - p4 < v3 then
		return p4 - v
	end

	if p5 < v2 then
		return p5 - v2
	end

	return 0
end

return getFocusedMessageOffset
