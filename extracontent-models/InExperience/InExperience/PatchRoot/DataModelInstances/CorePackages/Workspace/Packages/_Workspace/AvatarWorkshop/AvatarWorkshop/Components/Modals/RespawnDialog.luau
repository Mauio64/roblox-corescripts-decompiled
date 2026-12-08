local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local function RespawnDialog(props)
	local v = useLocalization({
		heading = "Feature.AvatarSwitcher.Heading.RespawnToSwitch",
		respawnLaterMessage = "Feature.AvatarSwitcher.Label.RespawnLater",
		respawnNotAllowedMessage = "Feature.AvatarSwitcher.Message.RespawnNotAllowed",
		respawn = "Feature.AvatarSwitcher.Action.Respawn",
		respawnLater = "Feature.AvatarSwitcher.Action.RespawnLater",
		ok = "Feature.AvatarSwitcher.Action.OK"
	})

	local v2 = props.savingChoice ~= nil
	local buttons

	if props.respawnEnabled then
		buttons = {
			{
				text = v.respawn,
				variant = ButtonVariant.Emphasis,
				onActivated = props.onRespawn,
				isLoading = props.savingChoice == "Respawn",
				isDisabled = v2,
				testId = "avatar-workshop-respawn-button"
			},
			{
				text = v.respawnLater,
				variant = ButtonVariant.Standard,
				onActivated = props.onDefer,
				isLoading = props.savingChoice == "Defer",
				isDisabled = v2,
				testId = "avatar-workshop-respawn-later-button"
			}
		}
	else
		buttons = {
			{
				text = v.ok,
				variant = ButtonVariant.Emphasis,
				onActivated = props.onDefer,
				isLoading = v2,
				testId = "avatar-workshop-respawn-ok-button"
			}
		}
	end

	local createElement = React.createElement
	local root = Dialog.Root
	local v3 = {
		disablePortal = false,
		size = Foundation.Enums.DialogSize.Small,
		hasBackdrop = true,
		onClose = 0
	}
	local onClose

	if not v2 then
		onClose = props.onClose
	end

	v3.onClose = onClose
	local children = {
		DialogTitle = React.createElement(Dialog.Title, { text = v.heading }),
		DialogContent = 0,
		DialogActions = 0
	}

	local createElement2 = React.createElement
	local content = Dialog.Content
	local createElement3 = React.createElement
	local text = Dialog.Text
	local text2

	if props.respawnEnabled then
		text2 = v.respawnLaterMessage
	else
		text2 = v.respawnNotAllowedMessage
	end

	children.DialogContent = createElement2(content, { LayoutOrder = 1 }, {
		DialogText = createElement3(text, { Text = text2 })
	})

	children.DialogActions = React.createElement(
		Foundation.View,
		{
			tag = "col size-full-0 auto-y",
			LayoutOrder = 2,
			testId = "avatar-workshop-respawn-actions"
		},
		{
			Buttons = React.createElement(Foundation.ButtonGroup, {
				buttons = buttons,
				orientation = Foundation.Enums.Orientation.Vertical,
				fillBehavior = Foundation.Enums.FillBehavior.Fill
			})
		}
	)
	return createElement(root, v3, children)
end

return RespawnDialog
