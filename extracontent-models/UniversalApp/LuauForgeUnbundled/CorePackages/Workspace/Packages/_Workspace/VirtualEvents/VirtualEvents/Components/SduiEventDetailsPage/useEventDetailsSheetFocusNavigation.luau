local React = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/React")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/FocusNavigationUtils")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/InputHandlers")
require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/ReactFocusNavigation")

local useFocusRoot = FocusNavigationUtils.useFocusRoot
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function useEventDetailsSheetFocusNavigation(callback, p2)
	local v5 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					callback()
					object:cancel()
				end)
			}
		}
	end, { callback })

	return useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = navigateBacks,
		eventHandlers = v5,
		isFocusable = p2
	})
end

return useEventDetailsSheetFocusNavigation
