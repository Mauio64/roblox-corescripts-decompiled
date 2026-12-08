local module = require("@luauforge/deferred/eGc")
local activityTile = require("@luauforge/deferred/eGi").ActivityTile

local module2 = require("@luauforge/deferred/eGV")

local function BadgeAwardedTile(p2)
	local v5 = module2(p2)
	return module.createElement(activityTile, v5)
end

return BadgeAwardedTile
