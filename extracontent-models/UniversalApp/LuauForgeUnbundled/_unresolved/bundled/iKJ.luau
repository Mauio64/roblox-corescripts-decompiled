local module = require("@luauforge/bundled/iKK")
local module2 = require("@luauforge/bundled/iKZ")
return {
	ReadAloudManager = module,
	ConnectReadAloudToSettings = function()
		return module2(module)
	end
}
