local module = require("@luauforge/bundled/dYI")
game:DefineFastFlag("AXSlotBasedEditorPrimaryEntryPoint2", false)

return function()
	return module() and game:GetFastFlag("AXSlotBasedEditorPrimaryEntryPoint2")
end
