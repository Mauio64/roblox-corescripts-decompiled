require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/HttpClient")

require("@luauforge/bundled/hTm")
local module = require("@luauforge/bundled/hTp")

local function fetchPurchaseWarnings(p2, p3)
	return module(p2, p3)
end

return fetchPurchaseWarnings
