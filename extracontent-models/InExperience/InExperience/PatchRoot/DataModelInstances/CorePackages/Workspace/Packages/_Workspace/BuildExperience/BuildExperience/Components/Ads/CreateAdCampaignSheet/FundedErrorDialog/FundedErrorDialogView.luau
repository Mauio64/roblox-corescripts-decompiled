local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Dialog = Foundation.Dialog
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName

local function FundedErrorDialogView(props)
	local v = useTokens()

	local v2 = {
		LayoutOrder = 3,
		actions = {
			{
				text = props.retryText,
				variant = ButtonVariant.Emphasis,
				isLoading = props.isRetryPending,
				onActivated = props.onRetry,
				ref = props.retryRef
			}
		}
	}

	local createElement = React.createElement
	local root = Dialog.Root
	local v3 = {
		ref = props.dialogRef,
		disablePortal = false,
		hasBackdrop = true,
		size = DialogSize.Medium,
		onClose = 0,
		testId = "two-options-ad-campaign-funded-error-dialog"
	}
	local onClose

	if not props.isRetryPending then
		onClose = props.onDismiss
	end

	v3.onClose = onClose
	return createElement(root, v3, {
		Title = React.createElement(Dialog.Title, { LayoutOrder = 1, text = props.title }),
		Content = React.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Body = React.createElement(View, {
				tag = "col align-x-center gap-medium size-full-0 auto-y"
			}, {
				Icon = React.createElement(Icon, {
					LayoutOrder = 1,
					name = IconName.TriangleExclamation,
					size = v.Size.Size_1200,
					tag = "content-emphasis"
				}),
				Description = React.createElement(Text, {
					LayoutOrder = 2,
					Text = props.description,
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default"
				})
			})
		}),
		Actions = React.createElement(Dialog.Actions, v2)
	})
end

return FundedErrorDialogView
