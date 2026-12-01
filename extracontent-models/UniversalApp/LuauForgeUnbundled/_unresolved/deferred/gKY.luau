local module = require("@luauforge/bundled/epD")
local module2 = require("@luauforge/bundled/epE")

return function(p2, p3)
	return function(object)
		object:dispatch(module2(module.ExperienceGuidelinesExplained, {
			universeId = p2,
			hideCloseButton = p3
		}))
	end
end
