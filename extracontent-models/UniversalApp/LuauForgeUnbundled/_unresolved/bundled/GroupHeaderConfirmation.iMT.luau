local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")
local module3 = require("@luauforge/bundled/iMD")
local module4 = require("@luauforge/bundled/iMK")
local module5 = require("@luauforge/bundled/iML")
local useLocalization = require("@luauforge/bundled/iMA").Hooks.useLocalization

require("@luauforge/bundled/iMG")

local dialog = module2.Dialog
local dialogSize = module2.Enums.DialogSize
local buttonVariant = module2.Enums.ButtonVariant
local orientation = module2.Enums.Orientation
local textKeys = module3.Common.TextKeys
local useGroupHeaderBackAction = module3.Hooks.useGroupHeaderBackAction
local focusNavigableSurfaceIdentifierEnum = module4.FocusNavigableSurfaceIdentifierEnum

local frozen = table.freeze({
	leave = {
		title = textKeys.HeadingLeaveGroup,
		body = textKeys.DescriptionLeaveGroupWarning
	},
	makePrimary = {
		title = textKeys.HeadingMakePrimaryGroup,
		body = textKeys.DescriptionMakePrimaryGroupWarning
	},
	removePrimary = {
		title = textKeys.HeadingRemovePrimaryGroup,
		body = textKeys.DescriptionRemovePrimaryGroupWarning
	}
})

local function GroupHeaderConfirmation(p2)
	local v5 = frozen[p2.confirmation]
	local v6 = useLocalization({
		title = v5.title,
		body = v5.body,
		yes = textKeys.ActionYes,
		no = "CommonUI.Controls.Action.No"
	})

	local onAnswered = p2.onAnswered

	local v7 = module5.useEarlyIsFocused()
	module.useEffect(function()
		if not v7 then
			onAnswered(false)
		end
	end, { v7, onAnswered })

	local v8 = module4.useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		shouldRestoreFocus = true
	})

	local v10 = useGroupHeaderBackAction("GroupHeaderConfirmationBack", true, module.useCallback(function()
		onAnswered(false)
	end, { onAnswered }), v8)

	return module.createElement(dialog.Root, {
		size = dialogSize.Medium,
		hasBackdrop = true,
		disablePortal = false,
		onClose = function()
			onAnswered(false)
		end,
		testId = "GroupHeader.Confirmation",
		ref = v10
	}, {
		Title = module.createElement(dialog.Title, { LayoutOrder = 1, text = v6.title }),
		Content = module.createElement(dialog.Content, { LayoutOrder = 2 }, {
			Body = module.createElement(dialog.Text, { Text = v6.body })
		}),
		Actions = module.createElement(dialog.Actions, {
			LayoutOrder = 3,
			orientation = orientation.Horizontal,
			actions = {
				{
					text = v6.no,
					variant = buttonVariant.Standard,
					onActivated = function()
						onAnswered(false)
					end
				},
				{
					text = v6.yes,
					variant = buttonVariant.Emphasis,
					onActivated = function()
						onAnswered(true)
					end
				}
			}
		})
	})
end

return GroupHeaderConfirmation
