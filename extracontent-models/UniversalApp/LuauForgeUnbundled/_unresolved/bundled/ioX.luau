local module = require("@luauforge/bundled/ioY")

local module2 = require("@luauforge/bundled/ioZ")
local module3 = require("@luauforge/bundled/ipk")

local fFlagLuaAppSduiGameTileFeedback = require("@luauforge/bundled/ipb").FFlagLuaAppSduiGameTileFeedback
local fFlagSduiPlayWithRewardRefactor = require("@luauforge/bundled/ipb").FFlagSduiPlayWithRewardRefactor

local function SduiAdsRegister(): nil
	module.useEffect(function()
		if fFlagLuaAppSduiGameTileFeedback or fFlagSduiPlayWithRewardRefactor then
			module2()
		end

		module3()
	end, {})

	return nil
end

return module.memo(SduiAdsRegister)
