local module = require("@luauforge/bundled/ilI")

local module2 = require("@luauforge/bundled/ilH")

local function useSupportOverlayMonolithDependencies()
	local v5 = module.useContext(module2)
	assert(
		v5,
		"useSupportOverlayMonolithDependencies must be used within a SupportOverlayMonolithDependenciesContext.Provider"
	)

	return v5
end

return useSupportOverlayMonolithDependencies
