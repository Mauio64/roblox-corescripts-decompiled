local module = require("@luauforge/bundled/epD")
local module2 = require("@luauforge/bundled/epE")
require("@luauforge/deferred/fLW")

local timeToInteractiveTracker = require("@luauforge/bundled/fLX").TimeToInteractiveTracker
local getTTIEventName = require("@luauforge/deferred/fLY").getTTIEventName

return function(p2, p3)
	if p3 and p2 and p2.purchaseAnalyticsMetadata and p2.purchaseAnalyticsMetadata.surface then
		local ttiEventName = getTTIEventName(p2.purchaseAnalyticsMetadata.surface)
		timeToInteractiveTracker.trackStart(ttiEventName)
		timeToInteractiveTracker.updateMetadata(ttiEventName, {
			page = p2.purchaseAnalyticsMetadata.surface,
			category = "unified_purchase_modal"
		})
	end

	return function(object)
		object:dispatch(module2(module.UnifiedProductPurchaseModal, p2))
	end
end
