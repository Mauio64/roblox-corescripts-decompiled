local module = require("@luauforge/bundled/eiP")
game:DefineFastFlag("AXEnableClearAllConfirmationPrompt2", false)

return module() and game:GetFastFlag("AXEnableClearAllConfirmationPrompt2")
