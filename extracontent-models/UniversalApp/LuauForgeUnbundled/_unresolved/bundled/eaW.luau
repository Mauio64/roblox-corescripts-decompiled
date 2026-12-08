local module = require("@luauforge/bundled/eaT")

require("@luauforge/bundled/eaV")

return module.makeActionCreator("SetAvailableHeadShapes", function(p2)
	return { headShapes = p2 }
end)
