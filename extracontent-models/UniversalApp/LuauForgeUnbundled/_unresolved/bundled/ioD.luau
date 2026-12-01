local module = require("@luauforge/bundled/ioE")

local module2 = require("@luauforge/bundled/ioF")

local function SduiVerificationUpsellRegister(): nil
	module.useEffect(function()
		module2()
	end, {})

	return nil
end

return module.memo(SduiVerificationUpsellRegister)
