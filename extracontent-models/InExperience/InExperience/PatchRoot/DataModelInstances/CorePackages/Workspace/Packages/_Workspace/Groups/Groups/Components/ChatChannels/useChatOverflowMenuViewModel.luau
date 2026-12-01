local parent = script:FindFirstAncestor("Groups").Parent

local React = require(parent.React)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local InputHandlers = require(parent.InputHandlers)
require(parent.ReactFocusNavigation)
require(script.Parent.ChatOverflowMenuView)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function useChatOverflowMenuViewModel(data)
	local onCloseMenu = data.onCloseMenu
	local eventHandlers = React.useMemo(function()
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onCloseMenu()
					object:cancel()
				end)
			}
		}
	end, { onCloseMenu })

	local menuRef = FocusNavigationUtils.useFocusRoot({
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = data.isMenuOpen and #data.menuItems > 0,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})

	return {
		menuItems = data.menuItems,
		isMenuOpen = data.isMenuOpen,
		onToggleMenu = data.onToggleMenu,
		onCloseMenu = onCloseMenu,
		menuRef = menuRef,
		LayoutOrder = data.LayoutOrder,
		testId = data.testId
	}
end

return useChatOverflowMenuViewModel
