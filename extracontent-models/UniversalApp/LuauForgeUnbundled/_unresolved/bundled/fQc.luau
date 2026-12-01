local TelemetryService = game:GetService("TelemetryService")

local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol")
require("@luauforge/bundled/fQd")
require("@luauforge/bundled/fKY")

local module2 = require("@luauforge/bundled/fQf")

local defineFastInt = game:DefineFastInt("RobloxPlusThemeAnalyticsHundredthsPercent", 10000)
local v5 = not module2 and "app_theme_upsell_subscribe_click" or nil
local v6 = not module2 and "device_preferences_exit" or nil
local v7 = { "addSessionInfo", "addOSInfo" }

local function makeEventConfig(p2, p3)
	return {
		eventName = p2,
		backends = { LoggingProtocol.TelemetryBackends.EventIngest },
		throttlingPercentage = defineFastInt,
		description = p3
	}
end

local function logThemeIconEvent(p2, p3, p4)
	TelemetryService:LogEvent({
		eventName = p2,
		backends = { LoggingProtocol.TelemetryBackends.EventIngest },
		throttlingPercentage = defineFastInt,
		description = p3
	}, { standardizedFields = v7, customFields = p4 })
end

return {
	ThemeSelectedAction = {
		AccountSave = "account_save",
		DeviceSave = "device_save",
		Preview = "preview",
		ClearPreview = "clear_preview"
	},
	ThemeChangeReason = {
		UserSelected = "user_selected",
		PostPurchase = "post_purchase",
		PlusLapsed = "plus_lapsed"
	},
	AppIconSelectedAction = { Apply = "apply", Upsell = "upsell" },
	AppIconChangeReason = {
		UserSelected = "user_selected",
		PostPurchase = "post_purchase",
		AccountSwitch = "account_switch",
		PlusLapsed = "plus_lapsed",
		PlusActivityExpired = "plus_activity_expired",
		OpenAccessEnded = "open_access_ended"
	},
	ThemeSource = {
		Account = "account",
		DeviceEvent = "device_event",
		Default = "default"
	},
	IconSource = {
		PlusPick = "plus_pick",
		PlusActivity = "plus_activity",
		OpenAccess = "open_access",
		Default = "default"
	},
	reportSubscribeClick = function(p2)
		if p2 == true then
			return
		end

		TelemetryService:LogEvent({
			eventName = v5,
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Fired when a non-subscriber starts the App Themes Plus upsell, from the banner Subscribe link or by tapping a locked theme"
		}, { standardizedFields = v7, customFields = {} })
	end,
	reportThemeSelected = function(p2, p3, p4)
		local v9 = { theme_key = p3 }

		v9.is_plus_subscriber = p2 == true

		if p4 then
			v9.action = p4.action

			if p4.purchaseFlowUuid then
				v9.purchase_flow_uuid = p4.purchaseFlowUuid
			end
		end

		TelemetryService:LogEvent({
			eventName = "app_theme_selected",
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Fired when a user selects an App Theme swatch"
		}, { standardizedFields = v7, customFields = v9 })
	end,
	reportPageExit = function(p2)
		if p2 == true then
			return
		end

		TelemetryService:LogEvent({
			eventName = v6,
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Fired when a non-subscriber who saw the App Themes upsell leaves Device Preferences"
		}, { standardizedFields = v7, customFields = {} })
	end,
	reportDevicePreferencesViewed = function(p2, data)
		local v9 = {
			is_plus_subscriber = p2,
			app_theme_shown = data.appThemeShown,
			exclusive_themes_shown = data.exclusiveThemesShown,
			app_icon_shown = data.appIconShown
		}
		TelemetryService:LogEvent({
			eventName = "device_preferences_viewed",
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Fired when any account opens Device Preferences"
		}, { standardizedFields = v7, customFields = v9 })
	end,
	reportThemeChanged = function(p2, p3, p4, purchase_flow_uuid)
		local v9 = { theme_key = p3, is_plus_subscriber = p2, reason = p4 }

		if purchase_flow_uuid then
			v9.purchase_flow_uuid = purchase_flow_uuid
		end

		TelemetryService:LogEvent({
			eventName = "app_theme_changed",
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Fired when the applied App Theme changes, with the reason"
		}, { standardizedFields = v7, customFields = v9 })
	end,
	reportAppIconSelected = function(p2, p3, p4, purchase_flow_uuid)
		local v9 = { app_icon = p3, is_plus_subscriber = p2, action = p4 }

		if purchase_flow_uuid then
			v9.purchase_flow_uuid = purchase_flow_uuid
		end

		TelemetryService:LogEvent({
			eventName = "app_icon_selected",
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Fired when a user taps an icon in the App icon setting"
		}, { standardizedFields = v7, customFields = v9 })
	end,
	reportAppIconChanged = function(p2, p3, p4, purchase_flow_uuid)
		local v9 = { app_icon = p3, is_plus_subscriber = p2, reason = p4 }

		if purchase_flow_uuid then
			v9.purchase_flow_uuid = purchase_flow_uuid
		end

		TelemetryService:LogEvent({
			eventName = "app_icon_changed",
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Fired when the device app icon changes, with the reason"
		}, { standardizedFields = v7, customFields = v9 })
	end,
	reportThemeIconSnapshot = function(data)
		local v9 = {
			applied_theme_key = data.appliedThemeKey,
			theme_source = data.themeSource,
			is_plus_subscriber = data.isPlusSubscriber,
			app_icon_available = data.appIcon ~= nil
		}

		if data.appIcon then
			v9.applied_app_icon = data.appIcon.appliedAppIcon
			v9.icon_source = data.appIcon.iconSource
		end

		TelemetryService:LogEvent({
			eventName = "app_theme_icon_snapshot",
			backends = { LoggingProtocol.TelemetryBackends.EventIngest },
			throttlingPercentage = defineFastInt,
			description = "Applied App Theme and app icon, sent once per signed-in user per day after they settle"
		}, { standardizedFields = v7, customFields = v9 })
	end
}
