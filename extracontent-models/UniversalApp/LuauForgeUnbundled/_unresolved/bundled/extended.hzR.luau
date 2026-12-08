local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local module = require("@luauforge/bundled/fwa")
local module2 = require("@luauforge/bundled/hzS")

local module3 = require("@luauforge/bundled/him")
local module4 = require("@luauforge/bundled/hzY")

local v5 = if module4 then module3(module2) else nil

local extended = React.PureComponent:extend("ProfileTabPage")

function extended.render(p2)
	if module4 then
		return React.createElement(v5, p2.props)
	end

	return React.createElement(module2, p2.props)
end

extended.router = module.router

return extended
