local CorePackages = game:GetService("CorePackages")

local Cryo = require(CorePackages.Packages.Cryo)

local module = require("@luauforge/bundled/eAz")
local module2 = require("@luauforge/bundled/ezM")
local module3 = require("@luauforge/bundled/ezN")
require("@luauforge/bundled/eAA")

return function(p2)
	return function(object)
		object:dispatch(module3(module2.PlayerContextualMenu, Cryo.Dictionary.join({
			joinExperience = function(p3, p4)
				module:ByUser({ id = p3 }, p4)
			end
		}, p2)))
	end
end
