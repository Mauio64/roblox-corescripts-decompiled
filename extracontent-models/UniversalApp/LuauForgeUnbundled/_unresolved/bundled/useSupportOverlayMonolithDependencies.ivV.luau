local module = require("@luauforge/bundled/ivC")

local module2 = require("@luauforge/bundled/ivB")

local function useSupportOverlayMonolithDependencies()
	local v5 = module.useContext(module2)
	assert(
		v5,
		"useSupportOverlayMonolithDependencies must be used within a SupportOverlayMonolithDependenciesContext.Provider"
	)

	return v5
end

return useSupportOverlayMonolithDependencies
