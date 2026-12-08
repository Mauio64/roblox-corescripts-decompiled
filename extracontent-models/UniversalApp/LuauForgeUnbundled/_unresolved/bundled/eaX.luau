local module = require("@luauforge/bundled/eaT")

require("@luauforge/bundled/eaV")

return module.makeActionCreator("SetLastSelectedHeadShape", function(p2)
	return { headShape = p2 }
end)
