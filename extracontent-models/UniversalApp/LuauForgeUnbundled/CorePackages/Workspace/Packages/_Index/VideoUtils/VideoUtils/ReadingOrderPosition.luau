local v5 = {}

function v5.getOffset(p2, p3, p4)
	return p2 / p4 * p3
end

function v5.get(p2, p3, p4, p5)
	return p2 + v5.getOffset(p3, p4, p5)
end

return v5
