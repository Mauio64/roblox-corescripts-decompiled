local module = require("@luauforge/bundled/ipk")
local module2 = require("@luauforge/bundled/ipm")

require("@luauforge/bundled/iph")

local context = module.createContext(nil)

return table.freeze({
	useRoute = function()
		local v5 = module.useContext(context)

		if v5 == nil then
			error("useRoute must be used within a RouteContext")
		end

		return v5
	end,
	useFocused = function()
		local v5 = module.useContext(context)

		if v5 == nil then
			error("useRoute must be used within a RouteContext")
		end

		return module2.useSignalState(v5.focused)
	end,
	RouteContext = context
})
