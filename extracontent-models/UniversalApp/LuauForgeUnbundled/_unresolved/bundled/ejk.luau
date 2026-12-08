local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)

require("@luauforge/bundled/egP")

require("@luauforge/bundled/eaN")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

return Rodux.makeActionCreator("UpdateAvatarEquips", function(p2)
	return { assets = p2.assets }
end)
