local module = require("@luauforge/bundled/hci")
local module2 = require("@luauforge/bundled/fOW")

local function withNamedRefs(p2)
	return module2(p2, module.Consumer, "namedRefs")
end

return withNamedRefs
