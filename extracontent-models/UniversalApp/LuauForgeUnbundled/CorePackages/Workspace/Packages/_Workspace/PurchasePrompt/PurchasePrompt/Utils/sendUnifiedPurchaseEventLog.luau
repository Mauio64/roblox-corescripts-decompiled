local default = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/LoggingProtocol").default

local UnifiedPurchaseTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/PurchasePrompt/Events/UnifiedPurchaseTelemetry")

function LUAUWEAVE_MODULE_GLOBALS_blh_sendUnifiedPurchaseEventLog(p2)
	default:logRobloxTelemetryEvent(
		UnifiedPurchaseTelemetry.UnifiedProductPurchaseFlowEvent,
		{ default.StandardizedFields.addOsInfo, default.StandardizedFields.addSessionId, "addSessionInfo" },
		p2
	)
end

return LUAUWEAVE_MODULE_GLOBALS_blh_sendUnifiedPurchaseEventLog
