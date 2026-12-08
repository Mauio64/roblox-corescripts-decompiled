local ContextActionService = game:GetService("ContextActionService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/Foundation")
local QRCodeDisplay = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/QRCodeDisplay")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/FocusNavigationUtils")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/InputHandlers")
require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/ReactFocusNavigation")

local fFlagAccountSettingsQrDialogFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/SharedFlags").FFlagAccountSettingsQrDialogFocusNavigation

local AccountSettingsPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/AccountSettingsPage")
local translate = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/translate")

local dialog = Foundation.Dialog
local view = Foundation.View

local navigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local navigateBacks = {
	[Enum.KeyCode.ButtonB] = navigateBack,
	[Enum.KeyCode.Escape] = navigateBack
}

local v5 = Enum.ContextActionPriority.High.Value + 1

local function useDialogFocusRoot(onClose)
	local v6 = React.useMemo(function()
		return {
			[navigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onClose()
					object:cancel()
				end)
			}
		}
	end, { onClose })

	React.useEffect(function()
		ContextActionService:BindCoreActionAtPriority("AccountSettingsQrDialogSinkBack", function()
			return Enum.ContextActionResult.Sink
		end, false, v5, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
		return function()
			ContextActionService:UnbindCoreAction("AccountSettingsQrDialogSinkBack")
		end
	end, {})

	return FocusNavigationUtils.useFocusRoot({
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = v6
	})
end

local function AccountSettingsQrDialog(p2)
	local url = AccountSettingsPage.getUrl(p2.page)
	local v6 = if fFlagAccountSettingsQrDialogFocusNavigation then useDialogFocusRoot(p2.onClose) else nil

	return React.createElement(dialog.Root, {
		ref = v6,
		onClose = p2.onClose,
		hasBackdrop = true,
		disablePortal = false,
		testId = "--account-settings-qr-dialog"
	}, {
		DialogTitle = React.createElement(dialog.Title, {
			text = AccountSettingsPage.getTitle(p2.page)
		}),
		DialogContent = React.createElement(dialog.Content, { LayoutOrder = 1 }, {
			ContentView = React.createElement(view, {
				tag = "col size-full-0 auto-y gap-medium"
			}, {
				DialogText = React.createElement(dialog.Text, {
					Text = translate("Feature.Settings.Description.AccountSettingsWebsite"),
					LayoutOrder = 1
				}),
				QRCodeContainer = React.createElement(
					view,
					{
						tag = "row size-full-0 auto-y align-x-center padding-y-large",
						LayoutOrder = 2
					},
					{
						QRCode = React.createElement(QRCodeDisplay.DisplayQRCode, {
							ecLevel = QRCodeDisplay.ECLevels.EC_LEVEL_1,
							sideLength = 240,
							toEncode = url
						})
					}
				)
			})
		})
	})
end

return AccountSettingsQrDialog
