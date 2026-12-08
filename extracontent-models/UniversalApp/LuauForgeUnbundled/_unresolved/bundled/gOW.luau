local function showsQr(p2): boolean
	return p2 == "landing" or p2 == "credential" or p2 == "pick-account"
end

return { showsQr = showsQr }
