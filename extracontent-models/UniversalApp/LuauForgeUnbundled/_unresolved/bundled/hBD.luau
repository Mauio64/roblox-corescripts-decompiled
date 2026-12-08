local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hBE")
local module2 = require("@luauforge/bundled/hBF")

return function(p2)
	local v5 = module(p2)
	return React.createElement(module2, v5)
end
