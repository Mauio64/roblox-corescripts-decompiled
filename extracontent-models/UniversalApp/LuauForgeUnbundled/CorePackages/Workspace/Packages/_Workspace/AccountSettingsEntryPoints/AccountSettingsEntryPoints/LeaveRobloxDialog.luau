local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/Foundation")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/FocusNavigationUtils")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/ReactFocusNavigation")

local translate = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/translate")

local dialog = Foundation.Dialog
local buttonVariant = Foundation.Enums.ButtonVariant
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local function LeaveRobloxDialog(p2)
	local v6, v7 = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false
	})))

	local v8 = {
		LayoutOrder = 2,
		actions = {
			{
				text = translate("Feature.GamePage.LabelCancelField"),
				variant = buttonVariant.Standard,
				onActivated = p2.onCancel
			},
			{
				text = translate("Feature.GameDetails.Action.Continue"),
				variant = buttonVariant.Emphasis,
				onActivated = p2.onContinue,
				ref = v6
			}
		}
	}

	return React.createElement(dialog.Root, {
		ref = v7,
		onClose = p2.onCancel,
		hasBackdrop = true,
		disablePortal = false,
		testId = "--account-settings-leave-roblox-dialog"
	}, {
		DialogTitle = React.createElement(dialog.Title, {
			text = translate("Feature.GameDetails.Message.LeavingRobloxTitle")
		}),
		DialogContent = React.createElement(dialog.Content, { LayoutOrder = 1 }, {
			DialogText = React.createElement(dialog.Text, {
				Text = translate("Feature.GameDetails.Message.ExternalLinkWarning")
			})
		}),
		DialogActions = React.createElement(dialog.Actions, v8)
	})
end

return LeaveRobloxDialog
