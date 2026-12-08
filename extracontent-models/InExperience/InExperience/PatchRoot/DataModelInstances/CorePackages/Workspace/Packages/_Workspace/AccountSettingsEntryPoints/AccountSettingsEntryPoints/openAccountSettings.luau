local parent = script.Parent
local parent2 = parent.Parent

local ArgCheck = require(parent2.ArgCheck)
local AppCommonLib = require(parent2.AppCommonLib)
local isTenFootInterface = AppCommonLib.isTenFootInterface
local IsVRAppBuild = AppCommonLib.IsVRAppBuild

local SharedFlags = require(parent2.SharedFlags)
local GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation = SharedFlags.GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation

local AccountSettingsPage = require(parent.AccountSettingsPage)
local LeaveRobloxConfirmation = require(parent.LeaveRobloxConfirmation)
local WebViewWindow = require(parent.WebViewWindow)

local function supportsWebViews()
	local UniversalAppPolicy = require(parent2.UniversalAppPolicy)
	return UniversalAppPolicy.getAppFeaturePolicies().getWebViewSupport()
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

	if (data and data.isXR or IsVRAppBuild)() then
		return "ExternalBrowser"
	end

	if (data and data.supportsWebViews or supportsWebViews)() then
		return "Webview"
	end

	return "QrCode"
end

local function openExternalUrl(p: string)
	local LinkingProtocol = require(parent2.LinkingProtocol)
	local default = LinkingProtocol.LinkingProtocol.default
	default:openURL(p):andThen(function(p2)
		if p2 == false then
			default:openURL(p)
		end
	end)
end

local function openAccountSettings(p, p2, data)
	ArgCheck.isType(p2, "table", "openAccountSettings options")
	local v = type(p2) ~= "table" and {} or p2
	ArgCheck.isNonEmptyString(v.surfaceKey, "options.surfaceKey")

	local onClosed = v.onClosed
	local presentation = getPresentation(data)

	if presentation == "QrCode" then
		local v2 = data and data.showQrCode

		if not v2 then
			local QrCodePresenter = require(parent.QrCodePresenter)
			v2 = QrCodePresenter.show
		end

		v2(p, onClosed)
	else
		if presentation ~= "ExternalBrowser" then
			(data and data.webViewWindow or WebViewWindow.getDefault()).open(
				AccountSettingsPage.getUrl(p),
				AccountSettingsPage.getTitle(p),
				{
					windowType = (data and data.isInApp or isInApp)() and "Fullscreen" or "Dialog",
					onClosed = onClosed
				}
			)

			return
		end

		local openExternalUrl2 = data and data.openExternalUrl or openExternalUrl

		local function close() -- 2 equivalent calls inferred from this helper
			if onClosed then
				onClosed()
			end
		end

		if (data and data.isLeaveConfirmationEnabled or GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation)() then
			(data and data.confirmLeave or LeaveRobloxConfirmation.confirm)(function()
				openExternalUrl2(AccountSettingsPage.getUrl(p))
				close() -- inferred equivalent call
			end, close)
			return
		end

		openExternalUrl2(AccountSettingsPage.getUrl(p))
		close() -- inferred equivalent call
	end
end

return openAccountSettings
