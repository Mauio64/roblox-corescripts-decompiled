local module = require("@luauforge/bundled/huL")

local module2 = require("@luauforge/bundled/hvg")
local module3 = require("@luauforge/bundled/hvh")

local function GenerationResultActionsContainer(p2)
	local v5 = module3(p2)

	return module.createElement(module2, v5)
end

return GenerationResultActionsContainer
