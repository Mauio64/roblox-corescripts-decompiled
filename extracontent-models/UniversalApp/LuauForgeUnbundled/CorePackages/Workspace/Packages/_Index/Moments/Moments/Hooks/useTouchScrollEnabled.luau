local UserInputService = game:GetService("UserInputService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local function useTouchScrollEnabled()
	local function isNonTouch(p2): boolean
		return p2 == Enum.UserInputType.MouseWheel
			or p2 == Enum.UserInputType.MouseButton1
			or p2 == Enum.UserInputType.MouseMovement
			or p2 == Enum.UserInputType.Keyboard
	end

	local state, setState = React.useState(function(): boolean
		local lastInputType = UserInputService:GetLastInputType()
		return lastInputType ~= Enum.UserInputType.MouseWheel
			and lastInputType ~= Enum.UserInputType.MouseButton1
			and lastInputType ~= Enum.UserInputType.MouseMovement
			and lastInputType ~= Enum.UserInputType.Keyboard
	end)

	React.useEffect(function()
		local lastInputTypeChangedConnection = UserInputService.LastInputTypeChanged:Connect(function(p2)
			if p2 == Enum.UserInputType.Touch then
				setState(true)
			elseif
				p2 == Enum.UserInputType.MouseWheel
				or p2 == Enum.UserInputType.MouseButton1
				or p2 == Enum.UserInputType.MouseMovement
				or p2 == Enum.UserInputType.Keyboard
			then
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
