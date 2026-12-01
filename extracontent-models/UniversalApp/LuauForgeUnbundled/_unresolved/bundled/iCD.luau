local module = require("@luauforge/bundled/iCE")
local module2 = require("@luauforge/bundled/iCT")
return {
	ReadAloudManager = module,
	ConnectReadAloudToSettings = function()
		return module2(module)
	end
}
