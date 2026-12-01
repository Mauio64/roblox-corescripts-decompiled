local module = require("@luauforge/bundled/eaA")

local module2 = require("@luauforge/bundled/eaD")

local module3 = require("@luauforge/bundled/ebX")

local function SduiAvatarExperienceRegister(): nil
	module.useEffect(function()
		module2()
		module3()
	end, {})
	return nil
end

return module.memo(SduiAvatarExperienceRegister)
