local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
require("@luauforge/bundled/dWU")

return Rodux.makeActionCreator("SetUnavailableItemFilter", function(p2)
	return { unavailableItemFilter = p2 }
end)
