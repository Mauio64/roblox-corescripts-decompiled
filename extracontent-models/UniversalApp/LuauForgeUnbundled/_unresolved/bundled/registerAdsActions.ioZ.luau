local module = require("@luauforge/bundled/ipa")
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry
local sduiActionType = module.SduiActionType

local fFlagLuaAppSduiGameTileFeedback = require("@luauforge/bundled/ipb").FFlagLuaAppSduiGameTileFeedback
local fFlagSduiPlayWithRewardRefactor = require("@luauforge/bundled/ipb").FFlagSduiPlayWithRewardRefactor

local function registerAdsActions()
	local v5 = {
		[sduiActionType.OpenWhyThisAd] = fFlagLuaAppSduiGameTileFeedback and {
			lazyHandler = function()
				return require("@luauforge/bundled/ipc")
			end,
			skipUnifiedLogging = true
		} or nil,
		[sduiActionType.PlayWithRewardAd] = fFlagSduiPlayWithRewardRefactor and {
			lazyHandler = function()
				return require("@luauforge/bundled/ipg")
			end,
			skipUnifiedLogging = true
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerAdsActions
