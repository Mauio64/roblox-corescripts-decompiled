local module = require("@luauforge/bundled/hSE")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry

local function registerBuyRobuxSduiActions()
	local v5 = {
		[sduiActionType.PurchaseBuyRobuxProduct] = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUm")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.PurchaseBuyRobuxSubscription] = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUz")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.OpenRobloxPlusSheet] = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUD")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.OpenSendRobux] = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUE")
			end,
			skipUnifiedLogging = true
		},
		[sduiActionType.ReviewTransfer] = {
			lazyHandler = function()
				return require("@luauforge/bundled/hUF")
			end,
			skipUnifiedLogging = true
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerBuyRobuxSduiActions
