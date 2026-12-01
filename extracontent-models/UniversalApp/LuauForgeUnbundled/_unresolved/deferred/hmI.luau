local module = require("@luauforge/deferred/hmx")

local context = module.createContext(false)

return {
	Provider = context.Provider,
	useResponsiveEdgeSurface = function()
		return module.useContext(context)
	end
}
