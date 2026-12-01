local module = require("@luauforge/bundled/eaA")

local module2 = require("@luauforge/bundled/eaz")

local function useCatalogSelectionReader()
	return module.useContext(module2.Context)
end

return useCatalogSelectionReader
