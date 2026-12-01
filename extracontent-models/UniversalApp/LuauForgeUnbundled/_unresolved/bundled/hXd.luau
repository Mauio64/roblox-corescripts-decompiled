local module = require("@luauforge/bundled/gnq")
local module2 = require("@luauforge/bundled/goJ")
local module3 = require("@luauforge/bundled/goz")

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

local multiPageSignupContainer = require("@luauforge/bundled/hXe").Components.MultiPageSignupContainer

return function()
	return React.createElement(multiPageSignupContainer, {
		monoDeps = { LaunchApp = module, ResetAppState = module2, Logout = module3 }
	})
end
