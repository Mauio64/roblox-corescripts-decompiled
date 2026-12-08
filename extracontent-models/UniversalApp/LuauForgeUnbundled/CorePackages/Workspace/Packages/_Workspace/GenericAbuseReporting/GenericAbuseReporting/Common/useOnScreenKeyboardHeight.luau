local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/React")
local FFlagAbuseReportCenteredDialogs = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/Flags/FFlagAbuseReportCenteredDialogs")

local UserInputService = game:GetService("UserInputService")

return function(p2)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(0)
	local state3, setState3 = React.useState(0)

	React.useEffect(function()
		if FFlagAbuseReportCenteredDialogs and p2 == false then
			setState(false)
			setState2(0)
			setState3(0)
			return nil
		else
			local function updateKeyboardState()
				local onScreenKeyboardVisible = UserInputService.OnScreenKeyboardVisible
				local y = UserInputService.OnScreenKeyboardSize.Y
				local y2 = UserInputService.OnScreenKeyboardPosition.Y

				setState(onScreenKeyboardVisible)
				setState2(not onScreenKeyboardVisible and 0 or y)
				setState3(not onScreenKeyboardVisible and 0 or y2)
			end

			local onScreenKeyboardVisible = UserInputService.OnScreenKeyboardVisible
			local y = UserInputService.OnScreenKeyboardSize.Y
			local y2 = UserInputService.OnScreenKeyboardPosition.Y

			setState(onScreenKeyboardVisible)
			setState2(not onScreenKeyboardVisible and 0 or y)
			setState3(not onScreenKeyboardVisible and 0 or y2)

			local onScreenKeyboardVisibleChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(updateKeyboardState)
			local onScreenKeyboardSizeChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(updateKeyboardState)
			local onScreenKeyboardPositionChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(updateKeyboardState)

			return function()
				if onScreenKeyboardVisibleChangedConnection then
					onScreenKeyboardVisibleChangedConnection:Disconnect()
				end

				if onScreenKeyboardSizeChangedConnection then
					onScreenKeyboardSizeChangedConnection:Disconnect()
				end

				if onScreenKeyboardPositionChangedConnection then
					onScreenKeyboardPositionChangedConnection:Disconnect()
				end
			end
		end
	end, { p2 })

	return {
		isKeyboardShowing = state,
		onScreenKeyboardHeight = state2,
		keyboardPositionY = state3
	}
end
