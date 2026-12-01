local module = require("@luauforge/deferred/eqD")

local module2 = require("@luauforge/deferred/euc")
local module3 = require("@luauforge/deferred/eud")

local function Sections(p2)
	local v5 = module3(p2)

	return module.createElement(module2, v5)
end

return Sections
