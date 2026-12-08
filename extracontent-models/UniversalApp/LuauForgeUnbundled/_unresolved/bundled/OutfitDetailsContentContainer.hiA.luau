local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hiB")
local module2 = require("@luauforge/bundled/hiC")

local function OutfitDetailsContentContainer(p2)
	local v5 = module2(p2)
	return React.createElement(module, v5)
end

return OutfitDetailsContentContainer
