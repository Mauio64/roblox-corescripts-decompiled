local module = require("@luauforge/bundled/fOB")
local module2 = require("@luauforge/bundled/fVi")

local function buildCreatorWebNavUrl(p2)
	return module.addQueryString(module.static.creatorHub(), module2(p2))
end

return buildCreatorWebNavUrl
