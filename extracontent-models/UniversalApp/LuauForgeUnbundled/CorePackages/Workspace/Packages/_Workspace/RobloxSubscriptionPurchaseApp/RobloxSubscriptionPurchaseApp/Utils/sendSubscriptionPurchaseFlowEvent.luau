local default = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/LoggingProtocol").default

local SubscriptionPurchaseFlowTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Events/SubscriptionPurchaseFlowTelemetry")

function LUAUWEAVE_MODULE_GLOBALS_aUk_sendSubscriptionPurchaseFlowEvent(p2)
	default:logRobloxTelemetryEvent(
		SubscriptionPurchaseFlowTelemetry.SubscriptionPurchaseFlowEvent,
		{ default.StandardizedFields.addOsInfo, default.StandardizedFields.addSessionId, "addSessionInfo" },
		p2
	)
end

return LUAUWEAVE_MODULE_GLOBALS_aUk_sendSubscriptionPurchaseFlowEvent
