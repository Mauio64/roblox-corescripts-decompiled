local ViewportInputTypes = {}

function ViewportInputTypes.isMouseWheel(p): boolean
	return p.UserInputType == Enum.UserInputType.MouseWheel
end

function ViewportInputTypes.isPrimaryPointer(p): boolean
	return p.UserInputType == Enum.UserInputType.MouseButton1
end

function ViewportInputTypes.isPanPointer(p): boolean
	return p.UserInputType == Enum.UserInputType.MouseButton2 or p.UserInputType == Enum.UserInputType.MouseButton3
end

function ViewportInputTypes.isMouseMovement(p): boolean
	return p.UserInputType == Enum.UserInputType.MouseMovement
end

function ViewportInputTypes.isTouch(p): boolean
	return p.UserInputType == Enum.UserInputType.Touch
end

return ViewportInputTypes
