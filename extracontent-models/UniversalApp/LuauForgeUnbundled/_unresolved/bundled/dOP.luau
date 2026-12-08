local module = require("@luauforge/bundled/dOK")
local module2 = require("@luauforge/bundled/dOQ")
require("@luauforge/bundled/dOk")
local module3 = require("@luauforge/bundled/dOJ")

return module.createReducer({}, {
	[module3.name] = function(p2, p3)
		return module2.Dictionary.join(p2, { [p3.universeId] = p3.communityLink })
	end
})
