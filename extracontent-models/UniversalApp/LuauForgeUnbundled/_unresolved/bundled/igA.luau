local module = require("@luauforge/bundled/guq")
local module2 = require("@luauforge/bundled/gvJ")
local module3 = require("@luauforge/bundled/gvz")

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

local multiPageSignupContainer = require("@luauforge/bundled/igB").Components.MultiPageSignupContainer

return function()
	return React.createElement(multiPageSignupContainer, {
		monoDeps = { LaunchApp = module, ResetAppState = module2, Logout = module3 }
	})
end
