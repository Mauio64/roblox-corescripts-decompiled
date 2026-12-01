local module = require("@luauforge/deferred/hmx")

local module2 = require("@luauforge/deferred/hmA")
local module3 = require("@luauforge/deferred/hmC")

local function PlusCreateTileContainer(p2)
	local v5 = module3(p2)

	return module.createElement(module2, v5)
end

return PlusCreateTileContainer
