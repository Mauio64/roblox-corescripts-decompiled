local UserScrollInput = {}

function UserScrollInput.isUserInput(p): boolean
	return p.UserInputType ~= Enum.UserInputType.MouseMovement
		and p.UserInputType ~= Enum.UserInputType.Focus
		and p.UserInputType ~= Enum.UserInputType.None
end

function UserScrollInput.isUserScroll(data): boolean
	if data.UserInputType == Enum.UserInputType.MouseWheel then
		return true
	elseif data.KeyCode == Enum.KeyCode.Thumbstick1 or data.KeyCode == Enum.KeyCode.Thumbstick2 then
		return data.Position.Magnitude > 0.2
	else
		return false
	end
end

return UserScrollInput
