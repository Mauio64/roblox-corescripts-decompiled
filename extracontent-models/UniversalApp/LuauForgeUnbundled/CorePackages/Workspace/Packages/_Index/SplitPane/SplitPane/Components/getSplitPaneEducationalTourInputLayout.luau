return function(p2, p3, p4)
	return {
		isGamepadVideo = p2 and not p3,
		isGamepadPlacement = p2 and (not p3 or p4 == 3)
	}
end
