local CorePackages = game:GetService("CorePackages")
local packages = CorePackages.Packages
local React = require(packages.React)

local module = require("@luauforge/bundled/hhP")
local module2 = require("@luauforge/bundled/hhQ")

local function ActionBarWithContextualTextContainer(p2)
	local v5 = module2(p2)
	return React.createElement(module, v5)
end

return ActionBarWithContextualTextContainer
