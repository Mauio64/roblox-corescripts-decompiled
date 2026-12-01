local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dWI")
require("@luauforge/bundled/dSk")

return Rodux.makeActionCreator("SetOutfitOrAsset", function(p2, p3)
	return { ids = p2, itemType = p3 }
end)
