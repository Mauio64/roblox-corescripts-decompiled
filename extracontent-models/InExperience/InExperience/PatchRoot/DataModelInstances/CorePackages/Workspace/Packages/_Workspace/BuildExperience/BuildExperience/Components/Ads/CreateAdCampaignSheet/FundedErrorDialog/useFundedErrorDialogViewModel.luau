local parent = script:FindFirstAncestor("BuildExperience").Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local InputHandlers = require(parent.InputHandlers)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)

require(script.Parent.FundedErrorDialogView)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function useFundedErrorDialogViewModel(data)
	local onDismiss = data.onDismiss
	local eventHandlers = React.useMemo(function()
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onDismiss()
					object:cancel()
				end)
			}
		}
	end, { onDismiss })
	local retryRef, dialogRef = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})))

	return {
		title = data.title,
		description = data.description,
		retryText = data.retryText,
		isRetryPending = data.isRetryPending,
		dialogRef = dialogRef,
		retryRef = retryRef,
		onRetry = data.onRetry,
		onDismiss = onDismiss
	}
end

return useFundedErrorDialogViewModel
