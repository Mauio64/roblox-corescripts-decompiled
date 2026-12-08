local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

local module = require("@luauforge/deferred/ijS")
local module2 = require("@luauforge/deferred/ijU")

local function SearchTabsContainer(p2)
	local v5 = module2(p2)
	return React.createElement(module, v5)
end

return SearchTabsContainer
