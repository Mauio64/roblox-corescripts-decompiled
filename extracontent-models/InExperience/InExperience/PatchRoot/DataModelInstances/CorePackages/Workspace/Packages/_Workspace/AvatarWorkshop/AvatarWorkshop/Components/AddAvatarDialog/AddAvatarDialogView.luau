local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local AvatarPreviewContainer = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer)
require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)

local Dialog = Foundation.Dialog
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

local function AddAvatarDialogView(props)
	local preview

	if props.previewProps == nil and props.hasLoadFailed then
		preview = React.createElement(View, { tag = "size-full padding-medium" }, {
			ErrorState = React.createElement(Foundation.Empty, {
				text = props.previewFailedText,
				button = { text = props.tryAgainText, onActivated = props.onRetryLoad },
				testId = "avatar-workshop-add-avatar-dialog-load-failed"
			})
		})
	elseif props.previewProps == nil then
		preview = React.createElement(
			View,
			{
				tag = "row align-x-center align-y-center size-full",
				testId = "avatar-workshop-add-avatar-dialog-preview-loading"
			},
			{
				Loading = React.createElement(Foundation.Loading)
			}
		)
	elseif props.hasPreviewFailed then
		preview = React.createElement(View, { tag = "size-full padding-medium" }, {
			ErrorState = React.createElement(Foundation.Empty, {
				text = props.previewFailedText,
				button = { text = props.tryAgainText, onActivated = props.onRetryPreview },
				testId = "avatar-workshop-add-avatar-dialog-preview-failed"
			})
		})
	else
		preview = React.createElement(AvatarPreviewContainer, props.previewProps)
	end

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
		testId = "avatar-workshop-add-avatar-dialog"
	}, {
		DialogTitle = React.createElement(Dialog.Title, { text = props.titleText }),
		DialogContent = React.createElement(Dialog.Content, nil, {
			DialogText = React.createElement(Dialog.Text, { Text = props.bodyText, LayoutOrder = 1 }),
			Preview = React.createElement(View, {
				tag = "size-full-0 radius-medium clip bg-shift-200",
				aspectRatio = {
					AspectRatio = 1,
					AspectType = Enum.AspectType.ScaleWithParentSize,
					DominantAxis = Enum.DominantAxis.Width
				},
				LayoutOrder = 2,
				testId = "avatar-workshop-add-avatar-dialog-preview"
			}, { Preview = preview })
		}),
		DialogActions = React.createElement(Dialog.Actions, v)
	})
end

return AddAvatarDialogView
