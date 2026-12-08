local module = require("@luauforge/bundled/gCJ")
local module2 = require("@luauforge/bundled/gCK")
local useLocalization = require("@luauforge/bundled/gCO").Hooks.useLocalization
local module3 = require("@luauforge/bundled/gCG")
local fFlagAccountSwitcherFocusNavigation = module3.FFlagAccountSwitcherFocusNavigation
local fFlagLoginV2ModalFocusNavigation = module3.FFlagLoginV2ModalFocusNavigation
local useModalFocus = require("@luauforge/bundled/gCT").useModalFocus

local dialog = module2.Dialog
local dialogSize = module2.Enums.DialogSize
local buttonVariant = module2.Enums.ButtonVariant

local function EppPasskeyRequiredDialog(p2)
	local v5 = useLocalization({
		title = "CommonUI.Messages.Response.SomethingWentWrong",
		usePasskey = "Authentication.Login.Action.UsePasskey"
	})

	local v6 = useModalFocus()

	local createElement = module.createElement
	local root = dialog.Root
	local v7 = {
		size = dialogSize.Small,
		hasBackdrop = true,
		ref = 0,
		disablePortal = false,
		onClose = 0,
		testId = "epp-passkey-required-dialog"
	}

	if not (fFlagLoginV2ModalFocusNavigation or fFlagAccountSwitcherFocusNavigation) then
		v6 = nil
	end

	v7.ref = v6

	v7.onClose = p2.onClose
	return createElement(root, v7, {
		DialogTitle = module.createElement(dialog.Title, { text = v5.title }),
		DialogActions = module.createElement(dialog.Actions, {
			actions = {
				{
					text = v5.usePasskey,
					variant = buttonVariant.Emphasis,
					onActivated = p2.onSignInWithPasskey
				}
			}
		})
	})
end

return EppPasskeyRequiredDialog
