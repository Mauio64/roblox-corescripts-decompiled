local ArgCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/ArgCheck")
local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AppCommonLib")
local isTenFootInterface = AppCommonLib.isTenFootInterface
local isVRAppBuild = AppCommonLib.IsVRAppBuild

local AccountSettingsPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/AccountSettingsPage")
local WebViewWindow = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/WebViewWindow")

local function supportsWebViews()
	return require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/UniversalAppPolicy").getAppFeaturePolicies().getWebViewSupport()
end

local function isInApp(): boolean
	return game.GameId == 0
end

local function getPresentation(data)
	local internal = data and data.internal

	if internal and internal.presentation then
		return internal.presentation
	end

	if (data and data.isConsole or isTenFootInterface)() then
		return "QrCode"
	end

	if (data and data.isXR or isVRAppBuild)() then
		return "ExternalBrowser"
	end

	if (data and data.supportsWebViews or supportsWebViews)() then
		return "Webview"
	end

	return "QrCode"
end

local function openExternalUrl(p2)
	local default = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/LinkingProtocol").LinkingProtocol.default
	default:openURL(p2):andThen(function(p3)
		if p3 == false then
			default:openURL(p2)
		end
	end)
end

local function openAccountSettings(p2, p3, data)
	ArgCheck.isType(p3, "table", "openAccountSettings options")
	local v5 = type(p3) ~= "table" and {} or p3
	ArgCheck.isNonEmptyString(v5.surfaceKey, "options.surfaceKey")

	local onClosed = v5.onClosed
	local presentation = getPresentation(data)

	if presentation == "QrCode" then
		(data and data.showQrCode or require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/QrCodePresenter").show)(p2, onClosed)
	elseif presentation == "ExternalBrowser" then
		(data and data.openExternalUrl or openExternalUrl)(AccountSettingsPage.getUrl(p2))
	else
		(data and data.webViewWindow or WebViewWindow.getDefault()).open(
			AccountSettingsPage.getUrl(p2),
			AccountSettingsPage.getTitle(p2),
			{
				windowType = (data and data.isInApp or isInApp)() and "Fullscreen" or "Dialog",
				onClosed = onClosed
			}
		)
	end
end

return openAccountSettings
