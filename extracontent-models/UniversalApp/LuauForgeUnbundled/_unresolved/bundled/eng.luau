local module = require("@luauforge/bundled/ekt")

return function()
	return module.getCatalogCategoriesStore().getCategoriesMap(false) or {}
end
