local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hCF")

local module2 = require("@luauforge/bundled/hCG")

local function AvatarSwitcherPageContainer()
	local v5 = module()
	return React.createElement(module2, v5)
end

return (require("@luauforge/bundled/him")(AvatarSwitcherPageContainer))
