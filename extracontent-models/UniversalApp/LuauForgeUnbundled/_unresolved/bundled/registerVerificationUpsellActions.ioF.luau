local module = require("@luauforge/bundled/ioG")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry

local fFlagLuaAppSduiVerificationUpsellActions = require("@luauforge/bundled/ioH").FFlagLuaAppSduiVerificationUpsellActions

local function registerVerificationUpsellActions()
	if not fFlagLuaAppSduiVerificationUpsellActions then
		return
	end

	local v5 = {
		[sduiActionType.OpenPhoneUpsellModal] = {
			lazyHandler = function()
				return require("@luauforge/bundled/ioI")
			end,
			skipUnifiedLogging = false
		},
		[sduiActionType.OpenEmailUpsellModal] = {
			lazyHandler = function()
				return require("@luauforge/bundled/ioQ")
			end,
			skipUnifiedLogging = false
		},
		[sduiActionType.OpenFacialAgeEstimation] = {
			lazyHandler = function()
				return require("@luauforge/bundled/ioR")
			end,
			skipUnifiedLogging = false
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerVerificationUpsellActions
