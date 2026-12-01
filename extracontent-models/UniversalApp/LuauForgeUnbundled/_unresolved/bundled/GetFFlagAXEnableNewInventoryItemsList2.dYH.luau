local module = require("@luauforge/bundled/dYI")
game:DefineFastFlag("AXEnableNewInventoryItemsList2", false)

return function()
	return module() and game:GetFastFlag("AXEnableNewInventoryItemsList2")
end
