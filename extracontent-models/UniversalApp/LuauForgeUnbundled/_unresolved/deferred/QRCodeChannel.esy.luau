local module = require("@luauforge/deferred/eqD")

local useAppPolicy = require("@luauforge/deferred/esz").useAppPolicy
local useLocalization = require("@luauforge/deferred/erY").Hooks.useLocalization

local appPage = require("@luauforge/deferred/eqG").AppPage

local contexts = require("@game/CorePackages/Workspace/Packages/_Workspace/UserRelationshipModals/SocialLuaAnalytics").Analytics.Enums.Contexts

local eventNames = require("@luauforge/deferred/eqM").EventNames

local fFlagConnectionChannelsTileSize = require("@luauforge/deferred/eqR").FFlagConnectionChannelsTileSize

require("@luauforge/deferred/esx")

local function QRCodeChannel(props)
	local component = props.component
	local componentUIProps = props.componentUIProps
	local fireAnalyticsEvent = props.fireAnalyticsEvent

	local v5 = useAppPolicy(function(p2)
		return p2.getEnableProfileQrCode()
	end)

	local v6 = module.useCallback(function()
		fireAnalyticsEvent(eventNames.QRCodeBtnClick)

		props.navigateToLuaAppPages[appPage.ProfileQRCodePage]({
			source = contexts.AddFriends
		})
	end, { props.navigateToLuaAppPages, fireAnalyticsEvent })

	local v7 = module.useCallback(function()
		fireAnalyticsEvent(eventNames.QRCodeBtnImpression)
	end, { fireAnalyticsEvent })

	local v8 = useLocalization({ qrCodeTitle = "Feature.AddFriends.Label.QRCodeTitle" })

	return module.createElement(component, {
		icon = fFlagConnectionChannelsTileSize and "squares-grid-qr" or "icons/graphic/scanqr_large",
		title = v8.qrCodeTitle,
		text = nil,
		onActivated = v6,
		onMounted = v7,
		componentUIProps = componentUIProps,
		isVisible = v5
	})
end

return QRCodeChannel
