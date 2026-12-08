local module = require("@luauforge/bundled/dOK")
local module2 = require("@luauforge/bundled/dOP")

return function()
	return module.combineReducers({ ExperienceCommunityLinks = module2 })
end
