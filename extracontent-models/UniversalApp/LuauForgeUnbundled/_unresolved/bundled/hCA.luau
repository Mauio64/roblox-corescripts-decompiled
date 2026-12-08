local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hCB")
local module2 = require("@luauforge/bundled/hCC")

local function InventorySortsAndFiltersContainer(p2)
	local v5 = module2(p2)
	return React.createElement(module, v5)
end

return React.memo(InventorySortsAndFiltersContainer)
