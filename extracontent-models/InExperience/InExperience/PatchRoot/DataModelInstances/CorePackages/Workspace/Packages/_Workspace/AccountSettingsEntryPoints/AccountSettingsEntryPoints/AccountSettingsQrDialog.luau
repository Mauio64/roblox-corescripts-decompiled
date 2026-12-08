local ContextActionService = game:GetService("ContextActionService")

local parent = script.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local Foundation = require(parent2.Foundation)
local QRCodeDisplay = require(parent2.QRCodeDisplay)
local FocusNavigationUtils = require(parent2.FocusNavigationUtils)
local InputHandlers = require(parent2.InputHandlers)
require(parent2.ReactFocusNavigation)

local SharedFlags = require(parent2.SharedFlags)
local FFlagAccountSettingsQrDialogFocusNavigation = SharedFlags.FFlagAccountSettingsQrDialogFocusNavigation

local AccountSettingsPage = require(parent.AccountSettingsPage)
local translate = require(parent.translate)

local Dialog = Foundation.Dialog
local View = Foundation.View

local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local navigateBacks = {
	[Enum.KeyCode.ButtonB] = NavigateBack,
	[Enum.KeyCode.Escape] = NavigateBack
}

local v = Enum.ContextActionPriority.High.Value + 1

local function useDialogFocusRoot(onClose)
	local eventHandlers = React.useMemo(function()
		return {
			[NavigateBack] = {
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
		end, false, v, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
		return function()
			ContextActionService:UnbindCoreAction("AccountSettingsQrDialogSinkBack")
		end
	end, {})

	return FocusNavigationUtils.useFocusRoot({
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})
end

local function AccountSettingsQrDialog(p)
	local url = AccountSettingsPage.getUrl(p.page)
	local ref

	if FFlagAccountSettingsQrDialogFocusNavigation then
		ref = useDialogFocusRoot(p.onClose)
	end

	return React.createElement(Dialog.Root, {
		ref = ref,
		onClose = p.onClose,
		hasBackdrop = true,
		disablePortal = false,
		testId = "--account-settings-qr-dialog"
	}, {
		DialogTitle = React.createElement(Dialog.Title, {
			text = AccountSettingsPage.getTitle(p.page)
		}),
		DialogContent = React.createElement(Dialog.Content, { LayoutOrder = 1 }, {
			ContentView = React.createElement(View, { tag = "col size-full-0 auto-y gap-medium" }, {
				DialogText = React.createElement(Dialog.Text, {
					Text = translate("Feature.Settings.Description.AccountSettingsWebsite"),
					LayoutOrder = 1
				}),
				QRCodeContainer = React.createElement(
					View,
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
