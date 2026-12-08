local module = require("@luauforge/bundled/eiP")
game:DefineFastFlag("AXEnableInventorySortsAndFilters2", false)

return function()
	return module() and game:GetFastFlag("AXEnableInventorySortsAndFilters2")
end
