local module = require("@luauforge/bundled/huL")

local context = module.createContext(false)

return {
	Provider = context.Provider,
	useResponsiveEdgeSurface = function()
		return module.useContext(context)
	end
}
