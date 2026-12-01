local module = require("@luauforge/bundled/inW")

local module2 = require("@luauforge/bundled/inX")

local function SduiGroupsRegister(): nil
	module.useEffect(function()
		module2()
	end, {})
	return nil
end

return module.memo(SduiGroupsRegister)
