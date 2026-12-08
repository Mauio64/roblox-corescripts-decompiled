local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/huG")
require("@luauforge/bundled/hwc")
local module2 = require("@luauforge/bundled/hwd")

local function BackgroundsPlusInventoryLayout(p2)
	local v5 = module2(p2)
	return React.createElement(module, v5)
end

return BackgroundsPlusInventoryLayout
