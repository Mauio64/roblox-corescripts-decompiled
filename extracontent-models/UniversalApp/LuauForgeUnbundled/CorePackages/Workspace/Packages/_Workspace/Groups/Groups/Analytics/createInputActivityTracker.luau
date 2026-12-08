local set = {
	[Enum.UserInputType.Keyboard] = true,
	[Enum.UserInputType.MouseButton1] = true,
	[Enum.UserInputType.MouseButton2] = true,
	[Enum.UserInputType.MouseButton3] = true,
	[Enum.UserInputType.Touch] = true
}

local set2 = {
	[Enum.UserInputType.MouseWheel] = true,
	[Enum.UserInputType.Touch] = true
}

local function defaultInputSource()
	local UserInputService = game:GetService("UserInputService")
	return UserInputService
end

local function createInputActivityTracker(p2)
	local clock = p2.clock
	local inputSource = p2.inputSource or game:GetService("UserInputService")
	local v5 = clock()

	local function markAction()
		v5 = clock()
	end

	local v6 = {
		inputSource.InputBegan:Connect(function(input)
			if set[input.UserInputType] then
				v5 = clock()
			end
		end),
		inputSource.InputChanged:Connect(function(input)
			if set2[input.UserInputType] then
				v5 = clock()
			end
		end)
	}

	return {
		reset = markAction,
		getTimeSinceLastAction = function()
			return (math.max(0, clock() - v5))
		end,
		dispose = function()
			for k, connection in v6 do
				connection:Disconnect()
			end
		end
	}
end

return createInputActivityTracker
