local module = require("@luauforge/bundled/iOs")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry

local fFlagLuaAppSduiVerificationUpsellActions = require("@luauforge/bundled/iOt").FFlagLuaAppSduiVerificationUpsellActions

local function registerVerificationUpsellActions()
	if not fFlagLuaAppSduiVerificationUpsellActions then
		return
	end

	local v5 = {
		[sduiActionType.OpenPhoneUpsellModal] = {
			lazyHandler = function()
				return require("@luauforge/bundled/iOu")
			end,
			skipUnifiedLogging = false
		},
		[sduiActionType.OpenEmailUpsellModal] = {
			lazyHandler = function()
				return require("@luauforge/bundled/iOC")
			end,
			skipUnifiedLogging = false
		},
		[sduiActionType.OpenFacialAgeEstimation] = {
			lazyHandler = function()
				return require("@luauforge/bundled/iOD")
			end,
			skipUnifiedLogging = false
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerVerificationUpsellActions
