local ContextActionService = game:GetService("ContextActionService")

local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/FocusNavigationUtils")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Foundation")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/InputHandlers")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/ReactFocusNavigation")

local dialog = Foundation.Dialog
local buttonVariant = Foundation.Enums.ButtonVariant
local dialogSize = Foundation.Enums.DialogSize
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization

local v5 = {
	title = "Notifications.ToastNotifications.Title.LeavingExperience",
	body = "Notifications.ToastNotifications.Label.LeaveExperienceConfirmation"
}

local v6 = {
	title = "Notifications.ToastNotifications.Title.LeavingServer",
	body = "Notifications.ToastNotifications.Label.LeaveServerConfirmation"
}

local v7 = {
	cancel = "InGame.InspectMenu.Action.Cancel",
	confirm = "InGame.InspectMenu.Action.Confirm"
}

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function JoinConfirmationDialog(props)
	local v9 = if props.isSameExperience then v6 else v5
	local v10 = useLocalization(v9)
	local v11 = useLocalization(v7)
	local onCancel = props.onCancel

	React.useEffect(function()
		ContextActionService:BindCoreAction("ExperienceInviteJoinConfirmationCloseOnBack", function(p2, p3)
			if p3 == Enum.UserInputState.Begin then
				onCancel()
			end

			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB)
		return function()
			ContextActionService:UnbindCoreAction("ExperienceInviteJoinConfirmationCloseOnBack")
		end
	end, { onCancel })

	local v12 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onCancel()
					object:cancel()
				end)
			}
		}
	end, { onCancel })

	local v13 = {
		LayoutOrder = 3,
		actions = {
			{
				text = v11.cancel,
				variant = buttonVariant.Standard,
				onActivated = onCancel
			},
			{
				text = v11.confirm,
				variant = buttonVariant.Emphasis,
				onActivated = props.onConfirm
			}
		}
	}

	local v14 = useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = v12
	})

	return React.createElement(dialog.Root, {
		ref = v14,
		disablePortal = false,
		hasBackdrop = true,
		size = dialogSize.Small,
		onClose = onCancel,
		testId = "InviteJoinConfirmation"
	}, {
		Title = React.createElement(dialog.Title, {
			LayoutOrder = 1,
			text = v10.title
		}),
		Content = React.createElement(dialog.Content, { LayoutOrder = 2 }, {
			Body = React.createElement(dialog.Text, { Text = v10.body })
		}),
		Actions = React.createElement(dialog.Actions, v13)
	})
end

return JoinConfirmationDialog
