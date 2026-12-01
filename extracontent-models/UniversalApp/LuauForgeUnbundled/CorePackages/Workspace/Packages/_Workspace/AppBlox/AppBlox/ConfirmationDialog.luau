local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/Localization").Hooks.useLocalization
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/Foundation")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/FocusNavigationUtils")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/InputHandlers")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/ReactFocusNavigation")
local dialog = Foundation.Dialog
local buttonVariant = Foundation.Enums.ButtonVariant
local orientation = Foundation.Enums.Orientation
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/SharedFlags")
local fFlagLuaAppPlayButtonPrivatePT = SharedFlags.FFlagLuaAppPlayButtonPrivatePT
local fFlagAppBloxConfirmationDialogBackCloses = SharedFlags.FFlagAppBloxConfirmationDialogBackCloses
local fFlagSplitPaneUnsavedDialogAlertStyle = SharedFlags.FFlagSplitPaneUnsavedDialogAlertStyle
local fFlagAppBloxConfirmationDialogConfirmVariant = SharedFlags.FFlagAppBloxConfirmationDialogConfirmVariant

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/_Workspace/AppBlox/SharedFlags").FFlagEnableSplitPane

return function(props)
	local v5 = useLocalization({
		confirmButtonText = "CommonUI.Controls.Action.Confirm",
		cancelButtonText = "CommonUI.Controls.Action.Cancel"
	})
	local v6

	if fFlagAppBloxConfirmationDialogBackCloses then
		v6 = props.onClose or props.onCancel
	else
		v6 = props.onCancel
	end

	local v7 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					v6()
					object:cancel()
				end)
			}
		}
	end, { v6 })

	local v9, v10 = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = v7
	})))
	local v11

	if fFlagLuaAppPlayButtonPrivatePT then
		local v13 = if fFlagAppBloxConfirmationDialogConfirmVariant and props.confirmButtonVariant then props.confirmButtonVariant else buttonVariant.Emphasis
		local v12 = {
			variant = v13,
			text = props.confirmButtonText or v5.confirmButtonText,
			onActivated = props.onConfirm,
			ref = v9
		}

		local v15 = if fFlagSplitPaneUnsavedDialogAlertStyle and props.cancelButtonVariant then props.cancelButtonVariant else buttonVariant.Standard
		local v14 = {
			variant = v15,
			text = props.cancelButtonText or v5.cancelButtonText,
			onActivated = props.onCancel,
			ref = 0
		}

		local v16 = if props.hideConfirmButton then v9 else nil
		v14.ref = v16

		v11 = props.hideConfirmButton and { v14 } or { v12, v14 }
	end

	local createElement = React.createElement
	local root = dialog.Root
	local v12 = {
		hasBackdrop = not fFlagEnableSplitPane or props.hasBackdrop == nil or props.hasBackdrop,
		disablePortal = props.disablePortal,
		size = 0,
		ref = 0,
		onClose = 0
	}
	local v13 = if fFlagLuaAppPlayButtonPrivatePT then props.size else nil
	v12.size = v13
	v12.ref = v10
	local v14

	if (fFlagEnableSplitPane or fFlagAppBloxConfirmationDialogBackCloses) and props.onClose ~= nil then
		v14 = props.onClose
	elseif props.showCloseButton then
		v14 = props.onCancel
	end

	v12.onClose = v14

	local v15 = {
		DialogTitle = React.createElement(dialog.Title, { text = props.title }),
		DialogContent = React.createElement(dialog.Content, nil, {
			DialogText = React.createElement(dialog.Text, { Text = props.body })
		}),
		DialogActions = 0
	}

	local createElement2 = React.createElement
	local actions = dialog.Actions
	local v17 = if fFlagLuaAppPlayButtonPrivatePT and props.orientButtonsVertically then orientation.Vertical else nil
	local v16 = { orientation = v17, actions = 0 }

	if not fFlagLuaAppPlayButtonPrivatePT then
		v11 = { nil, nil }

		local v19 = if fFlagAppBloxConfirmationDialogConfirmVariant and props.confirmButtonVariant then props.confirmButtonVariant else buttonVariant.Emphasis
		local v18 = {
			variant = v19,
			text = props.confirmButtonText or v5.confirmButtonText,
			onActivated = props.onConfirm,
			ref = v9
		}

		local v21 = if fFlagSplitPaneUnsavedDialogAlertStyle and props.cancelButtonVariant then props.cancelButtonVariant else buttonVariant.Standard
		v11[1], v11[2] = v18, {
	variant = v21,
	text = props.cancelButtonText or v5.cancelButtonText,
	onActivated = props.onCancel
}
	end

	v16.actions = v11
	v15.DialogActions = createElement2(actions, v16)
	return createElement(root, v12, v15)
end
