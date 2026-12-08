local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

require("@luauforge/bundled/egP")
require("@luauforge/bundled/ehd")
require("@luauforge/bundled/ehe")
require("@luauforge/bundled/ehc")
require("@luauforge/bundled/ehb")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

return Rodux.makeActionCreator("SetSortAndFilters", function(options)
	return options or {}
end)
