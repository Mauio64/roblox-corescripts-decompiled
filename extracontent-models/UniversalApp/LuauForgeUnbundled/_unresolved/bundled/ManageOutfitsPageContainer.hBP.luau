local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hBQ")
local module2 = require("@luauforge/bundled/hBR")

local function ManageOutfitsPageContainer()
	local v5 = module2()
	return React.createElement(module, v5)
end

return ManageOutfitsPageContainer
