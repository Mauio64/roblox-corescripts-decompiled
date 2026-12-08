local AccountSettingsPage = require(script.AccountSettingsPage)
local LeaveRobloxConfirmation = require(script.LeaveRobloxConfirmation)
local openAccountSettings = require(script.openAccountSettings)

return {
	["jest.config"] = script["jest.config"],
	Page = AccountSettingsPage,
	openAccountSettings = openAccountSettings,
	QrDialogHost = function(p)
		local QrDialogHost = require(script.QrDialogHost)
		return QrDialogHost(p)
	end,
	registerLeaveRobloxConfirmation = LeaveRobloxConfirmation.register,
	registerAccountSettingsEntryPointsActions = function()
		local registerAccountSettingsEntryPointsActions = require(script.Sdui.registerAccountSettingsEntryPointsActions)
		registerAccountSettingsEntryPointsActions()
	end,
	Demo = {
		openAccountSettingsQrCode = function(p, p2)
			openAccountSettings(p, p2, {
				internal = { presentation = "QrCode" }
			})
		end,
		openAccountSettingsExternalBrowser = function(p, p2)
			openAccountSettings(p, p2, {
				internal = { presentation = "ExternalBrowser" }
			})
		end
	}
}
