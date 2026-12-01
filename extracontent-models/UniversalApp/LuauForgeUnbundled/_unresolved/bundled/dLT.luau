local module = require("@luauforge/bundled/dLP")
local module2 = require("@luauforge/bundled/dLU")

return function()
	return module.combineReducers({ ExperienceCommunityLinks = module2 })
end
