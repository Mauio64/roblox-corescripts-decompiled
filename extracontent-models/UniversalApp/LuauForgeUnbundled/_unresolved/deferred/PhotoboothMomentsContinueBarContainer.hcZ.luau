local module = require("@luauforge/deferred/hct")

local module2 = require("@luauforge/deferred/hda")
local module3 = require("@luauforge/deferred/hdb")

local function PhotoboothMomentsContinueBarContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return PhotoboothMomentsContinueBarContainer
