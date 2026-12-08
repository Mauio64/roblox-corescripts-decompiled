local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Dialog = Foundation.Dialog
local TextInput = Foundation.TextInput
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local InputSize = Foundation.Enums.InputSize
local Orientation = Foundation.Enums.Orientation

local function NameAvatarDialogView(props)
	local v = {
		actions = {
			{
				text = props.addText,
				variant = ButtonVariant.Emphasis,
				isDisabled = not props.canConfirm,
				onActivated = props.onConfirm
			},
			{
				text = props.cancelText,
				variant = ButtonVariant.Standard,
				onActivated = props.onCancel
			}
		},
		orientation = Orientation.Vertical,
		LayoutOrder = 1
	}

	return React.createElement(Dialog.Root, {
		disablePortal = false,
		size = DialogSize.Small,
		hasBackdrop = true,
		onClose = props.onCancel,
		testId = "avatar-workshop-name-avatar-dialog"
	}, {
		DialogTitle = React.createElement(Dialog.Title, { text = props.title }),
		DialogContent = React.createElement(Dialog.Content, nil, {
			NameInput = React.createElement(TextInput, {
				text = props.name,
				label = "",
				size = InputSize.Medium,
				width = UDim.new(1, 0),
				hasError = props.hasNameError,
				hint = props.nameHint,
				onChanged = props.onNameChanged,
				onReturnPressed = props.onConfirm,
				testId = "avatar-workshop-name-avatar-dialog-name-input"
			})
		}),
		DialogActions = React.createElement(Dialog.Actions, v)
	})
end

return NameAvatarDialogView
