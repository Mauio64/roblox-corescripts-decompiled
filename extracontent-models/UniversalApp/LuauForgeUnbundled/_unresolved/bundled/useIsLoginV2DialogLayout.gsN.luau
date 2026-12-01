local module = require("@luauforge/bundled/gpo")

local module2 = require("@luauforge/bundled/gsL")

local function useIsLoginV2DialogLayout(): boolean
	return module.useContext(module2).showLoginModalization == true
end

return useIsLoginV2DialogLayout
