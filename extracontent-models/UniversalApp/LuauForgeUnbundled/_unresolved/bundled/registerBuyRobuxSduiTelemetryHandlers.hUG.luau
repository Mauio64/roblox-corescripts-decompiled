local getSduiTelemetryHandlerNameRegistry = require("@luauforge/bundled/hSE").getSduiTelemetryHandlerNameRegistry

local function registerBuyRobuxSduiTelemetryHandlers()
	getSduiTelemetryHandlerNameRegistry().registerTelemetryHandlers({
		BuyRobuxPurchaseFlow = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUH")
			end
		},
		BuyRobuxGiftCard = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUJ")
			end
		},
		BuyRobuxCounter = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUK")
			end
		}
	})
end

return registerBuyRobuxSduiTelemetryHandlers
