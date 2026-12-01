local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/ecJ")

local function useWrapZeroArgActionHandler(p2)
	return module.useMemo(function()
		return module2(p2)
	end, { p2 })
end

return useWrapZeroArgActionHandler
