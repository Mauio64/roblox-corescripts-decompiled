local set = {
	[Enum.UserInputType.Keyboard] = true,
	[Enum.UserInputType.MouseButton1] = true,
	[Enum.UserInputType.MouseButton2] = true,
	[Enum.UserInputType.MouseButton3] = true,
	[Enum.UserInputType.Touch] = true
}

local set2 = { [Enum.UserInputType.MouseWheel] = true, [Enum.UserInputType.Touch] = true }

local function defaultInputSource()
	local UserInputService = game:GetService("UserInputService")
	return UserInputService
end

local function createInputActivityTracker(p)
	local clock = p.clock
	local inputSource = p.inputSource or game:GetService("UserInputService")
	local v = clock()

	local function markAction() -- 2 equivalent calls inferred from this helper
		v = clock()
	end

	local v2 = {
		inputSource.InputBegan:Connect(function(input)
			if set[input.UserInputType] then
				markAction() -- inferred equivalent call
			end
		end),
		inputSource.InputChanged:Connect(function(input)
			if set2[input.UserInputType] then
				markAction() -- inferred equivalent call
			end
		end)
	}

	return {
		reset = markAction,
		getTimeSinceLastAction = function()
			return (math.max(0, clock() - v))
		end,
		dispose = function()
			for _, connection in v2 do
				connection:Disconnect()
			end
		end
	}
end

return createInputActivityTracker
