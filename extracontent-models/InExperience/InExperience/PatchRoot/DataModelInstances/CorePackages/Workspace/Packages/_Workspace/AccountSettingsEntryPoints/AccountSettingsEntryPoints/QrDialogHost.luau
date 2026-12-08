local parent = script.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local Foundation = require(parent2.Foundation)

local QrCodePresenter = require(parent.QrCodePresenter)

local function QrDialogHost(_)
	local state, setState = React.useState(nil)

	React.useEffect(function()
		return QrCodePresenter.attachHost(setState)
	end, {})

	local ref = React.useRef(nil)
	React.useEffect(function()
		local current = ref.current
		ref.current = state

		if current and state == nil then
			QrCodePresenter.restoreSelection(current.previousSelection)
		end
	end, { state })

	if state == nil then
		return nil
	end

	local AccountSettingsQrDialog = require(parent.AccountSettingsQrDialog)

	return React.createElement("Folder", { Name = "AccountSettingsQrCode" }, {
		FoundationProvider = React.createElement(
			Foundation.FoundationProvider,
			{ colorMode = Foundation.Enums.ColorMode.Dark },
			{
				QrDialog = React.createElement(AccountSettingsQrDialog, {
					page = state.page,
					onClose = state.onClose
				})
			}
		)
	})
end

return QrDialogHost
