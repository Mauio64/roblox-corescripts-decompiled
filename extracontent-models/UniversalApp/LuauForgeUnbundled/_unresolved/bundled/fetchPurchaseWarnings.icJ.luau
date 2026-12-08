require("@luauforge/bundled/icK")

local module = require("@luauforge/bundled/icF")
require("@luauforge/bundled/icI")
local module2 = require("@luauforge/bundled/icL")

local function fetchPurchaseWarnings(p2, p3, p4)
	if not module then
		p3 = nil
	end

	return module2(p2, p3, p4)
end

return fetchPurchaseWarnings
