local module = require("@luauforge/bundled/gwp")

local module2 = require("@luauforge/bundled/gAn")

local function useIsLoginV2DialogLayout(): boolean
	return module.useContext(module2).showLoginModalization == true
end

return useIsLoginV2DialogLayout
