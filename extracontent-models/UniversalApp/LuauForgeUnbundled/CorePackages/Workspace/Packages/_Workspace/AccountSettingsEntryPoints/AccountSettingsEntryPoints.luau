local AccountSettingsPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/AccountSettingsPage")
local LeaveRobloxConfirmation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/LeaveRobloxConfirmation")
local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/openAccountSettings")

return {
	Page = AccountSettingsPage,
	openAccountSettings = module3,
	QrDialogHost = function(p2)
		return require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/QrDialogHost")(p2)
	end,
	registerLeaveRobloxConfirmation = LeaveRobloxConfirmation.register,
	registerAccountSettingsEntryPointsActions = function()
		require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/Sdui/registerAccountSettingsEntryPointsActions")()
	end,
	Demo = {
		openAccountSettingsQrCode = function(p2, p3)
			module3(p2, p3, {
				internal = { presentation = "QrCode" }
			})
		end,
		openAccountSettingsExternalBrowser = function(p2, p3)
			module3(p2, p3, {
				internal = { presentation = "ExternalBrowser" }
			})
		end
	}
}
