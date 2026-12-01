local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local dialog = Foundation.Dialog
local icon = Foundation.Icon
local text = Foundation.Text
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local buttonVariant = Foundation.Enums.ButtonVariant
local dialogSize = Foundation.Enums.DialogSize
local iconName = Foundation.Enums.IconName

local function FundedErrorDialogView(props)
	local v5 = useTokens()

	local v6 = {
		LayoutOrder = 3,
		actions = {
			{
				text = props.retryText,
				variant = buttonVariant.Emphasis,
				isLoading = props.isRetryPending,
				onActivated = props.onRetry,
				ref = props.retryRef
			}
		}
	}

	local createElement = React.createElement
	local root = dialog.Root
	local v7 = {
		ref = props.dialogRef,
		disablePortal = false,
		hasBackdrop = true,
		size = dialogSize.Medium,
		onClose = 0,
		testId = "two-options-ad-campaign-funded-error-dialog"
	}

	local v8 = if not props.isRetryPending then props.onDismiss else nil
	v7.onClose = v8
	return createElement(root, v7, {
		Title = React.createElement(dialog.Title, {
			LayoutOrder = 1,
			text = props.title
		}),
		Content = React.createElement(dialog.Content, { LayoutOrder = 2 }, {
			Body = React.createElement(
				view,
				{ tag = "col align-x-center gap-medium size-full-0 auto-y" },
				{
					Icon = React.createElement(icon, {
						LayoutOrder = 1,
						name = iconName.TriangleExclamation,
						size = v5.Size.Size_1200,
						tag = "content-emphasis"
					}),
					Description = React.createElement(text, {
						LayoutOrder = 2,
						Text = props.description,
						tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default"
					})
				}
			)
		}),
		Actions = React.createElement(dialog.Actions, v6)
	})
end

return FundedErrorDialogView
