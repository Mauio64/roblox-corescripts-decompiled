local module = require("@luauforge/bundled/dSq")

require("@luauforge/bundled/dSs")

return module.makeActionCreator("SetAvailableHeadShapes", function(p2)
	return { headShapes = p2 }
end)
