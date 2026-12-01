local CorePackages = game:GetService("CorePackages")

local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux")

local shareLinksRodux = require("@luauforge/bundled/fSb").ShareLinksRodux

local module = require("@luauforge/bundled/epR")

local module2 = require("@luauforge/bundled/fSd")
local module3 = require("@luauforge/bundled/fSl")
local module4 = require("@luauforge/bundled/fSm")
local module5 = require("@luauforge/bundled/fSn")
local module6 = require("@luauforge/bundled/fSp")
local module7 = require("@luauforge/bundled/fSs")
local module8 = require("@luauforge/bundled/fSv")
local module9 = require("@luauforge/bundled/fSw")
local module10 = require("@luauforge/bundled/fSx")
local module11 = require("@luauforge/bundled/fSy")
local linkStatus = shareLinksRodux.Enums.LinkStatus
local module12 = require("@luauforge/bundled/fRV")
require("@luauforge/bundled/fSj")
local Cryo = require(CorePackages.Packages.Cryo)
local fFlagTCShareLinkErrorModal = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagTCShareLinkErrorModal

local module13 = require("@luauforge/bundled/fSu")

return function(data, data2, p2)
	local kind = string.lower(data.type or module12.Unknown)
	local code = data.code
	local shareLinksAnalytics = data2.analyticsImpls.shareLinksAnalytics
	module.Stopwatch.start(module.Events.ShareLinkOpened)
	data2.closeCentralOverlay()

	if data.v == "v2" or data.v == "v2-filtered" then
		if fFlagTCShareLinkErrorModal then
			return (data2.resolveLinkFromLinkIdV2(code, p2):andThen(function(p3)
				shareLinksAnalytics.openAppViaShareLink(Cryo.Dictionary.union(data, {
					code = Cryo.None,
					linkId = code,
					linkType = p3.responseBody.linkType,
					skipFilterCheck = Cryo.None,
					type = Cryo.None
				}))

				return module11(
					{
						linkId = code,
						linkType = kind,
						responseBody = p3.responseBody,
						isViaAppsFlyer = data.isViaAppsFlyer
					},
					data2
				)
			end):catch(function()
				module.Stopwatch.stop(module.Events.ShareLinkOpened)
				return {
					{
						{ name = appPage.Home },
						{
							name = appPage.ShareLinkInvalidModal,
							extraProps = {
								closeModal = function()
									shareLinksAnalytics.errorJoinDialogButtonClick({
										linkId = code,
										linkType = kind,
										linkStatus = linkStatus.Invalid.rawValue()
									})
								end
							}
						}
					}
				}
			end))
		end

		return (data2.resolveLinkFromLinkIdV2(code, p2):andThen(function(p3)
			shareLinksAnalytics.openAppViaShareLink(Cryo.Dictionary.union(data, {
				code = Cryo.None,
				linkId = code,
				linkType = p3.responseBody.linkType,
				skipFilterCheck = Cryo.None,
				type = Cryo.None
			}))

			return module11(
				{
					linkId = code,
					linkType = kind,
					responseBody = p3.responseBody,
					isViaAppsFlyer = data.isViaAppsFlyer
				},
				data2
			)
		end))
	end

	shareLinksAnalytics.openAppViaShareLink(Cryo.Dictionary.join(data, {
		code = Cryo.None,
		linkId = code,
		linkType = kind,
		type = Cryo.None
	}))

	if kind == string.lower(module12.Home) then
		module.Stopwatch.stop(module.Events.ShareLinkOpened)
		return {
			{
				{ name = appPage.Home }
			}
		}
	end

	if kind ~= string.lower(module12.Unknown) then
		return data2.resolveLinkFromLinkId(code, kind):andThen(function(p3)
			local joined = Cryo.Dictionary.join(data, {
				code = Cryo.None,
				linkType = kind,
				linkId = code,
				responseBody = p3.responseBody
			})

			if
				kind == string.lower(module12.ExperienceInviteLinkType)
				or kind == string.lower(module12.PrivateServerLinkType)
			then
				return module2(joined, data2)
			end

			if kind == string.lower(module12.ScreenshotInviteLinkType) then
				return module2(joined, data2)
			end

			if kind == string.lower(module12.OffNetworkFriendRequestLinkType) then
				return module4(joined, data2)
			end

			if kind == string.lower(module12.ExperienceDetails) then
				return module5(joined, data2)
			end

			if kind == string.lower(module12.ExperienceAffiliate) then
				return module6(joined, data2)
			end

			if
				kind == string.lower(module12.AvatarItemDetails)
				or module13 and kind == string.lower(module12.AvatarItemAffiliate)
			then
				return module7(joined, data2)
			end

			if kind == string.lower(module12.Profile) then
				return module9(joined, data2, data.source)
			end

			if kind == string.lower(module12.NotificationExperienceInviteLinkType) then
				return module8(joined, data2)
			end

			if kind == string.lower(module12.ExperienceEvent) then
				return module10(joined, data2)
			end

			module.Stopwatch.stop(module.Events.ShareLinkOpened)
			return nil
		end):catch(function()
			module.Stopwatch.stop(module.Events.ShareLinkOpened)
			return {
				{
					{ name = appPage.Games }
				},
				{
					{ name = appPage.Games },
					{
						name = appPage.ShareLinkInvalidModal,
						extraProps = {
							closeModal = function()
								shareLinksAnalytics.errorJoinDialogButtonClick({
									linkId = code,
									linkType = kind,
									linkStatus = linkStatus.Invalid.rawValue()
								})
							end
						}
					}
				}
			}
		end)
	end

	module.Stopwatch.stop(module.Events.ShareLinkOpened)
	return module3(
		{
			type = kind,
			code = data.code,
			isViaAppsFlyer = data.isViaAppsFlyer,
			stamp = data.stamp
		},
		data2
	)
end
