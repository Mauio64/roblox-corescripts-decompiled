local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
local module = require("@luauforge/bundled/dGO")
require("@luauforge/bundled/dWI")

return Rodux.makeActionCreator("SetAssetInfoFromInventoryFetch", function(p2)
	module.isType(p2, "table", "SetAssetInfoFromInventoryFetch action expects assets to be a table")

	return { assets = p2 }
end)
