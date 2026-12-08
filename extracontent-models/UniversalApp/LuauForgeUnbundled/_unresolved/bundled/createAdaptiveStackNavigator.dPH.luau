local createNavigator = require("@game/CorePackages/Workspace/Packages/RoactNavigation").createNavigator
require("@luauforge/bundled/dPz")

local module = require("@luauforge/bundled/dPI")
local module2 = require("@luauforge/bundled/dQj")

local function createAdaptiveStackNavigator(p2, p3)
	return createNavigator(module, module2(p2, p3), p3)
end

return createAdaptiveStackNavigator
