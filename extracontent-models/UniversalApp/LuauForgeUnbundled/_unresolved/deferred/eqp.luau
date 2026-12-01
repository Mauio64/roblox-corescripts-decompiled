local CorePackages = game:GetService("CorePackages")

local Cryo = require(CorePackages.Packages.Cryo)

local module = require("@luauforge/bundled/eqq")
local module2 = require("@luauforge/bundled/epD")
local module3 = require("@luauforge/bundled/epE")
require("@luauforge/bundled/eqr")

return function(p2)
	return function(object)
		object:dispatch(module3(module2.PlayerContextualMenu, Cryo.Dictionary.join({
			joinExperience = function(p3, p4)
				module:ByUser({ id = p3 }, p4)
			end
		}, p2)))
	end
end
