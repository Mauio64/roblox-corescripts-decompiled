local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hBz")
local module2 = require("@luauforge/bundled/hBH")

local function UpdateOutfitPageContainer()
	local v5 = module2()
	return React.createElement(module, v5)
end

return UpdateOutfitPageContainer
