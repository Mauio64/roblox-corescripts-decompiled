local module = require("@luauforge/bundled/hdu")

local module2 = require("@luauforge/bundled/hdF")

local function useNavigator()
	return module.useContext(module2)
end

return useNavigator
