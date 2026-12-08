local module = require("@luauforge/bundled/iNM")
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry
local sduiActionType = module.SduiActionType

local fFlagLuaAppSduiGameTileFeedback = require("@luauforge/bundled/iNN").FFlagLuaAppSduiGameTileFeedback
local fFlagSduiPlayWithRewardRefactor = require("@luauforge/bundled/iNN").FFlagSduiPlayWithRewardRefactor

local function registerAdsActions()
	local v5 = {
		[sduiActionType.OpenWhyThisAd] = fFlagLuaAppSduiGameTileFeedback and {
			lazyHandler = function()
				return require("@luauforge/bundled/iNO")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.PlayWithRewardAd] = fFlagSduiPlayWithRewardRefactor and {
			lazyHandler = function()
				return require("@luauforge/bundled/iNS")
			end,
			skipUnifiedLogging = true
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerAdsActions
