local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local module = require("@luauforge/deferred/fnO")
local module2 = require("@luauforge/deferred/hry")

local module3 = require("@luauforge/deferred/hab")
local module4 = require("@luauforge/deferred/hrE")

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
