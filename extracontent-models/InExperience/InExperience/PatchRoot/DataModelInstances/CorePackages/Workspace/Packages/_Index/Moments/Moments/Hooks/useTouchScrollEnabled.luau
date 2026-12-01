local parent = script:FindFirstAncestor("Moments").Parent

local UserInputService = game:GetService("UserInputService")

local React = require(parent.React)

local function useTouchScrollEnabled()
	local function isNonTouch(p): boolean -- 1 equivalent call inferred from this helper
		return p == Enum.UserInputType.MouseWheel
			or p == Enum.UserInputType.MouseButton1
			or p == Enum.UserInputType.MouseMovement
			or p == Enum.UserInputType.Keyboard
	end

	local state, setState = React.useState(function(): boolean
		local lastInputType = UserInputService:GetLastInputType()
		return lastInputType ~= Enum.UserInputType.MouseWheel
			and lastInputType ~= Enum.UserInputType.MouseButton1
			and lastInputType ~= Enum.UserInputType.MouseMovement
			and lastInputType ~= Enum.UserInputType.Keyboard
	end)

	React.useEffect(function()
		local lastInputTypeChangedConnection = UserInputService.LastInputTypeChanged:Connect(function(p)
			if p == Enum.UserInputType.Touch then
				setState(true)
			elseif isNonTouch(p) then -- inferred equivalent call
				setState(false)
			end
		end)
		return function()
			lastInputTypeChangedConnection:Disconnect()
		end
	end, {})

	return state
end

return useTouchScrollEnabled
