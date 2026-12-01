local module = require("@luauforge/deferred/gTX")
local module2 = require("@luauforge/bundled/fJn")

local function withNamedRefs(p2)
	return module2(p2, module.Consumer, "namedRefs")
end

return withNamedRefs
