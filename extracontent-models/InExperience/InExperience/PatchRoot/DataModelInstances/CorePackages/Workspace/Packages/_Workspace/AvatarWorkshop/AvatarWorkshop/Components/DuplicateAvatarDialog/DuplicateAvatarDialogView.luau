local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

local function DuplicateAvatarDialogView(props)
	local v = {
		orientation = Orientation.Vertical,
		actions = {
			{
				text = props.addText,
				variant = ButtonVariant.Emphasis,
				onActivated = props.onConfirm
			},
			{
				text = props.cancelText,
				variant = ButtonVariant.Standard,
				onActivated = props.onCancel
			}
		},
		LayoutOrder = 1
	}

	return React.createElement(Dialog.Root, {
		disablePortal = false,
		size = DialogSize.Small,
		hasBackdrop = true,
		onClose = props.onCancel,
		testId = "avatar-workshop-duplicate-avatar-dialog"
	}, {
		DialogTitle = React.createElement(Dialog.Title, { text = props.title }),
		DialogContent = React.createElement(Dialog.Content, nil, {
			DialogText = React.createElement(Dialog.Text, { Text = props.body })
		}),
		DialogActions = React.createElement(Dialog.Actions, v)
	})
end

return DuplicateAvatarDialogView
