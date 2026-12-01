local function advanceAnimationIndex(p2, p3)
	local v5 = p2 % p3 + 1
	return v5, v5 == 1
end

return advanceAnimationIndex
