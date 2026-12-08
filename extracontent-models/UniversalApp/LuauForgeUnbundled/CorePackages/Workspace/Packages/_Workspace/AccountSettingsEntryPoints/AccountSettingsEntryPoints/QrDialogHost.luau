local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/Foundation")

local QrCodePresenter = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/QrCodePresenter")

local function QrDialogHost(p2)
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

	local AccountSettingsQrDialog = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/AccountSettingsQrDialog")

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
