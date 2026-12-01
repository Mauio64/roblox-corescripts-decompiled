local module = require("@luauforge/bundled/dYI")
game:DefineFastFlag("AXEnableRecommendationTypeAllInCustomize2", false)

return function()
	return module() and game:GetFastFlag("AXEnableRecommendationTypeAllInCustomize2")
end
