local getSduiTelemetryHandlerNameRegistry = require("@luauforge/bundled/ibZ").getSduiTelemetryHandlerNameRegistry

local function registerBuyRobuxSduiTelemetryHandlers()
	getSduiTelemetryHandlerNameRegistry().registerTelemetryHandlers({
		BuyRobuxPurchaseFlow = {
			lazyHandler = function()
				return require("@luauforge/bundled/ief")
			end
		},
		BuyRobuxGiftCard = {
			lazyHandler = function()
				return require("@luauforge/bundled/ieh")
			end
		},
		BuyRobuxCounter = {
			lazyHandler = function()
				return require("@luauforge/bundled/iei")
			end
		}
	})
end

return registerBuyRobuxSduiTelemetryHandlers
