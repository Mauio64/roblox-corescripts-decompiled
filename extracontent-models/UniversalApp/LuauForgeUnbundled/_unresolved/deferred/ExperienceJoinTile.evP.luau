local module = require("@luauforge/deferred/evK")
local activityTile = require("@luauforge/deferred/evQ").ActivityTile

local module2 = require("@luauforge/deferred/evV")

local function ExperienceJoinTile(p2)
	local v5 = module2(p2)
	return module.createElement(activityTile, v5)
end

return ExperienceJoinTile
