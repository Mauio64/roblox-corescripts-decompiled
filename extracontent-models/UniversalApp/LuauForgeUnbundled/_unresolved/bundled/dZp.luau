local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dWI")

return Rodux.makeActionCreator("SetOrder", function(p2)
	return { assetIdToOrderAndAssetTypeId = p2 }
end)
