return {
	isUserInput = function(p2): boolean
		return p2.UserInputType ~= Enum.UserInputType.MouseMovement
			and p2.UserInputType ~= Enum.UserInputType.Focus
			and p2.UserInputType ~= Enum.UserInputType.None
	end,
	isUserScroll = function(data)
		local v5

		if data.UserInputType == Enum.UserInputType.MouseWheel then
			v5 = true
		elseif data.KeyCode == Enum.KeyCode.Thumbstick1 or data.KeyCode == Enum.KeyCode.Thumbstick2 then
			v5 = data.Position.Magnitude > 0.2
		else
			v5 = false
		end

		return v5
	end
}
