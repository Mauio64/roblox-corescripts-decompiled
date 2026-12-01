local getActionTelemetryFieldValue = require("@luauforge/bundled/hSE").getActionTelemetryFieldValue

local module = require("@luauforge/bundled/hSj")
local module2 = require("@luauforge/bundled/hSH")
local module3 = require("@luauforge/bundled/hSM")
local module4 = require("@luauforge/bundled/hSF")
local module5 = require("@luauforge/bundled/hUI")

local function SduiBuyRobuxGiftCardTelemetryHandler(p2, p3, p4)
	local actionTelemetryFieldValue = getActionTelemetryFieldValue(p2, p3, module.PurchaseFlowUuidField)

	if typeof(actionTelemetryFieldValue) ~= "string" or actionTelemetryFieldValue == "" then
		return
	end

	if module3 then
		module2.get(actionTelemetryFieldValue, p4.dependencies.eventIngest).flushPendingImpressions()
	end

	module5(p4.dependencies.eventIngest, {
		purchaseFlowUuid = actionTelemetryFieldValue,
		viewName = module4.ViewName.GiftCard,
		purchaseEventType = module4.EventType.UserInput,
		viewMessage = module4.ViewMessage.BuyNow
	})
end

return SduiBuyRobuxGiftCardTelemetryHandler
