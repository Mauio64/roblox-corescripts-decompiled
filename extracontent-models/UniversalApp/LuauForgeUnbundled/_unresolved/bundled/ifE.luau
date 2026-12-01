local module = require("@luauforge/bundled/ifD")
local module2 = require("@luauforge/bundled/ifF")

require("@luauforge/bundled/ifA")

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
