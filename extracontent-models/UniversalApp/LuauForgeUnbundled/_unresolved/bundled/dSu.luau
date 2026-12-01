local module = require("@luauforge/bundled/dSq")

require("@luauforge/bundled/dSs")

return module.makeActionCreator("SetLastSelectedHeadShape", function(p2)
	return { headShape = p2 }
end)
