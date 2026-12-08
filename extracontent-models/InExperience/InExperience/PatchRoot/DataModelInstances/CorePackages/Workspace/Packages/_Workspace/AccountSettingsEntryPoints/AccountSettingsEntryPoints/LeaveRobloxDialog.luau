local parent = script.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local Foundation = require(parent2.Foundation)
local FocusNavigationUtils = require(parent2.FocusNavigationUtils)
local ReactFocusNavigation = require(parent2.ReactFocusNavigation)

local translate = require(parent.translate)

local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local function LeaveRobloxDialog(p)
	local ref, ref2 = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false
	})))

	local v = {
		LayoutOrder = 2,
		actions = {
			{
				text = translate("Feature.GamePage.LabelCancelField"),
				variant = ButtonVariant.Standard,
				onActivated = p.onCancel
			},
			{
				text = translate("Feature.GameDetails.Action.Continue"),
				variant = ButtonVariant.Emphasis,
				onActivated = p.onContinue,
				ref = ref
			}
		}
	}

	return React.createElement(Dialog.Root, {
		ref = ref2,
		onClose = p.onCancel,
		hasBackdrop = true,
		disablePortal = false,
		testId = "--account-settings-leave-roblox-dialog"
	}, {
		DialogTitle = React.createElement(Dialog.Title, {
			text = translate("Feature.GameDetails.Message.LeavingRobloxTitle")
		}),
		DialogContent = React.createElement(Dialog.Content, { LayoutOrder = 1 }, {
			DialogText = React.createElement(Dialog.Text, {
				Text = translate("Feature.GameDetails.Message.ExternalLinkWarning")
			})
		}),
		DialogActions = React.createElement(Dialog.Actions, v)
	})
end

return LeaveRobloxDialog
