local module = require("@luauforge/bundled/ekH")

local module2 = require("@luauforge/bundled/ekG")

local function useCatalogSelectionReader()
	return module.useContext(module2.Context)
end

return useCatalogSelectionReader
