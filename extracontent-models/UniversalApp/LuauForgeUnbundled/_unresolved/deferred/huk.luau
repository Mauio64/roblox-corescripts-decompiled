local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/deferred/hul")

local module2 = require("@luauforge/deferred/hum")

local function AvatarSwitcherPageContainer()
	local v5 = module()
	return React.createElement(module2, v5)
end

return (require("@luauforge/deferred/hab")(AvatarSwitcherPageContainer))
