local module = require("@luauforge/deferred/gQQ")

local module2 = require("@luauforge/deferred/gRM")
local module3 = require("@luauforge/deferred/gRN")

local function EvidenceImageContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return module.memo(EvidenceImageContainer)
