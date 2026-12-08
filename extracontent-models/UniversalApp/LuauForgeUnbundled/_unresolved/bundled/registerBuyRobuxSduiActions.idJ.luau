local module = require("@luauforge/bundled/ibZ")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry

local function registerBuyRobuxSduiActions()
	local v5 = {
		[sduiActionType.PurchaseBuyRobuxProduct] = {
			lazyHandler = function()
				return require("@luauforge/bundled/idK")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.PurchaseBuyRobuxSubscription] = {
			lazyHandler = function()
				return require("@luauforge/bundled/idX")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.OpenRobloxPlusSheet] = {
			lazyHandler = function()
				return require("@luauforge/bundled/ieb")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.OpenSendRobux] = {
			lazyHandler = function()
				return require("@luauforge/bundled/iec")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.ReviewTransfer] = {
			lazyHandler = function()
				return require("@luauforge/bundled/ied")
			end,
			skipUnifiedLogging = true
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerBuyRobuxSduiActions
