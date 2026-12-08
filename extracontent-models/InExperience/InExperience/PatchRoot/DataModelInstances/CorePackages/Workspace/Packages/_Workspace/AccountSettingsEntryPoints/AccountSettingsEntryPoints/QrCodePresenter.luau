local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")

local parent = script.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local ReactRoblox = require(parent2.ReactRoblox)
local Foundation = require(parent2.Foundation)

local SharedFlags = require(parent2.SharedFlags)
local FFlagAccountSettingsQrDialogFocusNavigation = SharedFlags.FFlagAccountSettingsQrDialogFocusNavigation

require(parent.AccountSettingsPage)

local v = nil
local v2 = nil

local function restoreSelection(previousSelection) -- 1 equivalent call inferred from this helper
	if previousSelection and previousSelection:IsDescendantOf(game) and GuiService.SelectedCoreObject == nil then
		GuiService.SelectedCoreObject = previousSelection
	end
end

local function hide()
	local v3 = v

	if not v3 then
		return
	end

	v = nil

	if v3.host then
		v3.host(nil)
	end

	if v3.root then
		v3.root:unmount()
	end

	if v3.teardownFocusNavigation then
		v3.teardownFocusNavigation()
	end

	if v3.container then
		v3.container:Destroy()
	end

	if FFlagAccountSettingsQrDialogFocusNavigation and v3.root then
		restoreSelection(v3.previousSelection) -- inferred equivalent call
	end

	if v3.onClosed then
		v3.onClosed()
	end
end

local QrCodePresenter = {}

function QrCodePresenter.show(page, onClosed)
	local v3 = v
	hide()

	local v4 = { onClosed = onClosed, previousSelection = 0 }
	local previousSelection

	if v3 and v3.host then
		previousSelection = v3.previousSelection
	else
		previousSelection = GuiService.SelectedCoreObject
	end

	v4.previousSelection = previousSelection

	v = v4

	local function requestClose()
		task.defer(function()
			if v == v4 then
				hide()
			end
		end)
	end

	if FFlagAccountSettingsQrDialogFocusNavigation and v2 then
		local host = v2
		v4.host = host
		host({ page = page, onClose = requestClose, previousSelection = v4.previousSelection })
	else
		local AccountSettingsQrDialog = require(parent.AccountSettingsQrDialog)

		local accountSettingsQrCode = Instance.new("Folder")
		accountSettingsQrCode.Name = "AccountSettingsQrCode"
		accountSettingsQrCode.Parent = CoreGui
		v4.container = accountSettingsQrCode

		local root = ReactRoblox.createRoot(accountSettingsQrCode)
		v4.root = root

		local element = React.createElement(
			Foundation.FoundationProvider,
			{ colorMode = Foundation.Enums.ColorMode.Dark },
			{
				QrDialog = React.createElement(AccountSettingsQrDialog, {
					page = page,
					onClose = requestClose
				})
			}
		)

		if not FFlagAccountSettingsQrDialogFocusNavigation then
			root:render(element)
			return
		end

		local ReactFocusNavigation = require(parent2.ReactFocusNavigation)
		local FocusNavigationUtils = require(parent2.FocusNavigationUtils)

		local focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
		function v4.teardownFocusNavigation()
			focusNavigationService:teardown()
		end

		root:render(React.createElement(
			ReactFocusNavigation.FocusNavigationContext.Provider,
			{ value = focusNavigationService },
			{
				FocusRegistry = React.createElement(FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider, nil, {
					Foundation = element
				})
			}
		))
	end
end

QrCodePresenter.hide = hide

function QrCodePresenter.attachHost(callback)
	v2 = callback
	return function()
		if v2 == callback then
			v2 = nil
		end

		local v3 = v

		if v3 and v3.host == callback then
			v = nil

			if v3.onClosed then
				v3.onClosed()
			end
		end
	end
end

QrCodePresenter.restoreSelection = restoreSelection
return QrCodePresenter
