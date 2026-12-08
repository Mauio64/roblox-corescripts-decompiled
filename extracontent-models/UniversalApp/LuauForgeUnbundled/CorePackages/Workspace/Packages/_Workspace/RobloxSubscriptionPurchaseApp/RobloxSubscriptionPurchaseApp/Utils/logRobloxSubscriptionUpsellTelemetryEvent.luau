local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/LoggingProtocol")
local SurfaceName = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Enums/SurfaceName")
local RobloxSubscriptionStore = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Store/RobloxSubscriptionStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/types")

function LUAUWEAVE_MODULE_GLOBALS_aUc_logRobloxSubscriptionUpsellTelemetryEvent(p2, items)
	local entryContext = RobloxSubscriptionStore.get().getEntryContext()

	local v6 = {
		surface = if entryContext then entryContext.surfaceName else SurfaceName.Unspecified
	}

	if items then
		for k, item in items do
			v6[k] = item
		end
	end

	LoggingProtocol.default:logRobloxTelemetryEvent(p2, {}, v6)
end

return LUAUWEAVE_MODULE_GLOBALS_aUc_logRobloxSubscriptionUpsellTelemetryEvent
