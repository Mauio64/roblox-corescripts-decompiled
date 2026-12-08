local module = require("@luauforge/bundled/eiP")
game:DefineFastFlag("AXEnableRecommendationTypeAllInCustomize2", false)

return function()
	return module() and game:GetFastFlag("AXEnableRecommendationTypeAllInCustomize2")
end
