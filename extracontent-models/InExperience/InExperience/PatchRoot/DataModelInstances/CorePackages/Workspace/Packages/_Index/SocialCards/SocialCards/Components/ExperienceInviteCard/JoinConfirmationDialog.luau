local ContextActionService = game:GetService("ContextActionService")

local parent = script:FindFirstAncestor("SocialCards").Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local InputHandlers = require(parent.InputHandlers)
local Localization = require(parent.Localization)
local React = require(parent.React)
require(parent.ReactFocusNavigation)

local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization

local v = {
	title = "Notifications.ToastNotifications.Title.LeavingExperience",
	body = "Notifications.ToastNotifications.Label.LeaveExperienceConfirmation"
}

local v2 = {
	title = "Notifications.ToastNotifications.Title.LeavingServer",
	body = "Notifications.ToastNotifications.Label.LeaveServerConfirmation"
}

local v3 = {
	cancel = "InGame.InspectMenu.Action.Cancel",
	confirm = "InGame.InspectMenu.Action.Confirm"
}

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function JoinConfirmationDialog(props)
	local v4 = if props.isSameExperience then v2 else v
	local v5 = useLocalization(v4)
	local v6 = useLocalization(v3)
	local onCancel = props.onCancel

	React.useEffect(function()
		ContextActionService:BindCoreAction("ExperienceInviteJoinConfirmationCloseOnBack", function(_, p)
			if p == Enum.UserInputState.Begin then
				onCancel()
			end

			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB)
		return function()
			ContextActionService:UnbindCoreAction("ExperienceInviteJoinConfirmationCloseOnBack")
		end
	end, { onCancel })

	local eventHandlers = React.useMemo(function()
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onCancel()
					object:cancel()
				end)
			}
		}
	end, { onCancel })

	local v7 = {
		LayoutOrder = 3,
		actions = {
			{ text = v6.cancel, variant = ButtonVariant.Standard, onActivated = onCancel },
			{ text = v6.confirm, variant = ButtonVariant.Emphasis, onActivated = props.onConfirm }
		}
	}

	local ref = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})

	return React.createElement(Dialog.Root, {
		ref = ref,
		disablePortal = false,
		hasBackdrop = true,
		size = DialogSize.Small,
		onClose = onCancel,
		testId = "InviteJoinConfirmation"
	}, {
		Title = React.createElement(Dialog.Title, { LayoutOrder = 1, text = v5.title }),
		Content = React.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Body = React.createElement(Dialog.Text, { Text = v5.body })
		}),
		Actions = React.createElement(Dialog.Actions, v7)
	})
end

return JoinConfirmationDialog
