return function(flag: boolean, flag2: boolean, p: number)
	return {
		isGamepadVideo = flag and not flag2,
		isGamepadPlacement = flag and (not flag2 or p == 3)
	}
end
