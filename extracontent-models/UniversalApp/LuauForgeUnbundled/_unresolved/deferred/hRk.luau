local module = require("@luauforge/bundled/epD")
local module2 = require("@luauforge/bundled/epE")

return function(p2)
	return function(object)
		object:dispatch(module2(module.DiscoverabilityUpsell, p2))
	end
end
