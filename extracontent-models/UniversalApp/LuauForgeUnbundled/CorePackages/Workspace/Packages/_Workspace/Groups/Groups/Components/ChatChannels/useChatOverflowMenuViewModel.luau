local module = require("@luauforge/bundled/hRR")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/InputHandlers")
local module3 = require("@luauforge/bundled/hRV")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/ReactFocusNavigation")

local useFocusRoot = module.useFocusRoot
local focusNavigableSurfaceIdentifierEnum = module.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = module.FocusNavigationEventNameEnum
local useMostRecentOrDefaultFocusBehavior = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function useBackCloseFocusRoot(callback)
	local v5 = module3.useMemo(function()
		local v6 = {}
		v6[focusNavigationEventNameEnum.NavigateBack] = {
			handler = InputHandlers.onRelease(function(object)
				callback()
				object:cancel()
			end)
		}

		return v6
	end, { callback })

	local v7, v8 = useMostRecentOrDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = navigateBacks,
		eventHandlers = v5,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false
	})))
	return v8
end

return useBackCloseFocusRoot
