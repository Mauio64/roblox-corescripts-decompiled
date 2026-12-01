local module = require("@luauforge/bundled/eam")

return function()
	return module.getCatalogCategoriesStore().getCategoriesMap(false) or {}
end
