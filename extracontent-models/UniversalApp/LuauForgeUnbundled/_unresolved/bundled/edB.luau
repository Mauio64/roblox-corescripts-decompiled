local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

require("@luauforge/bundled/dWI")
require("@luauforge/bundled/dWW")
require("@luauforge/bundled/dWX")
require("@luauforge/bundled/dWV")
require("@luauforge/bundled/dWU")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

return Rodux.makeActionCreator("SetSortAndFilters", function(options)
	return options or {}
end)
