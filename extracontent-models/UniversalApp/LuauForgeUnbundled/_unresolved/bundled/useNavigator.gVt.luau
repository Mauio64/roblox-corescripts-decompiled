local module = require("@luauforge/bundled/gVj")

local module2 = require("@luauforge/bundled/gVu")

local function useNavigator()
	return module.useContext(module2)
end

return useNavigator
