local module = require("@luauforge/bundled/dLP")
local module2 = require("@luauforge/bundled/dLV")
require("@luauforge/bundled/dLp")
local module3 = require("@luauforge/bundled/dLO")

return module.createReducer({}, {
	[module3.name] = function(p2, p3)
		return module2.Dictionary.join(p2, { [p3.universeId] = p3.communityLink })
	end
})
