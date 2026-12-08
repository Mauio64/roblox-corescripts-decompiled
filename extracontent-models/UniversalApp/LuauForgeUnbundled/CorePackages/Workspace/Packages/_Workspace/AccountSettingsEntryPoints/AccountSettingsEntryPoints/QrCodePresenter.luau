local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/ReactRoblox")
local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/Foundation")

local fFlagAccountSettingsQrDialogFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/SharedFlags").FFlagAccountSettingsQrDialogFocusNavigation

require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/AccountSettingsPage")

local v5 = nil
local v6 = nil

local function hide()
	local v7 = v5

	if not v7 then
		return
	end

	v5 = nil

	if v7.host then
		v7.host(nil)
	end

	if v7.root then
		v7.root:unmount()
	end

	if v7.teardownFocusNavigation then
		v7.teardownFocusNavigation()
	end

	if v7.container then
		v7.container:Destroy()
	end

	if fFlagAccountSettingsQrDialogFocusNavigation and v7.root then
		local previousSelection = v7.previousSelection

		if
			previousSelection
			and previousSelection:IsDescendantOf(game)
			and GuiService.SelectedCoreObject == nil
		then
			GuiService.SelectedCoreObject = previousSelection
		end
	end

	if v7.onClosed then
		v7.onClosed()
	end
end

return {
	show = function(p2, onClosed)
		local v7 = v5
		hide()

		local v8 = { onClosed = onClosed, previousSelection = 0 }

		local v9 = if v7 and v7.host then v7.previousSelection else GuiService.SelectedCoreObject
		v8.previousSelection = v9

		v5 = v8

		local function requestClose()
			task.defer(function()
				if v5 == v8 then
					hide()
				end
			end)
		end

		if fFlagAccountSettingsQrDialogFocusNavigation and v6 then
			local v10 = v6
			v8.host = v10
			v10({
				page = p2,
				onClose = requestClose,
				previousSelection = v8.previousSelection
			})
		else
			local AccountSettingsQrDialog = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/AccountSettingsQrDialog")

			local accountSettingsQrCode = Instance.new("Folder")
			accountSettingsQrCode.Name = "AccountSettingsQrCode"
			accountSettingsQrCode.Parent = CoreGui
			v8.container = accountSettingsQrCode

			local root = ReactRoblox.createRoot(accountSettingsQrCode)
			v8.root = root

			local element = React.createElement(
				module3.FoundationProvider,
				{ colorMode = module3.Enums.ColorMode.Dark },
				{
					QrDialog = React.createElement(AccountSettingsQrDialog, {
						page = p2,
						onClose = requestClose
					})
				}
			)

			if not fFlagAccountSettingsQrDialogFocusNavigation then
				root:render(element)
				return
			end

			local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/ReactFocusNavigation")
			local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/FocusNavigationUtils")

			local focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
			function v8.teardownFocusNavigation()
				focusNavigationService:teardown()
			end

			root:render(React.createElement(
				ReactFocusNavigation.FocusNavigationContext.Provider,
				{ value = focusNavigationService },
				{
					FocusRegistry = React.createElement(
						FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider,
						nil,
						{ Foundation = element }
					)
				}
			))
		end
	end,
	hide = hide,
	attachHost = function(p2)
		v6 = p2
		return function()
			if v6 == p2 then
				v6 = nil
			end

			local v7 = v5

			if v7 and v7.host == p2 then
				v5 = nil

				if v7.onClosed then
					v7.onClosed()
				end
			end
		end
	end,
	restoreSelection = function(selectedCoreObject)
		if
			selectedCoreObject
			and selectedCoreObject:IsDescendantOf(game)
			and GuiService.SelectedCoreObject == nil
		then
			GuiService.SelectedCoreObject = selectedCoreObject
		end
	end
}
