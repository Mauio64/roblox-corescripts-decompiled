local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/deferred/hnS")
local module2 = require("@luauforge/deferred/hnT")

local function SpawnEffectsPlusUpsell(p2)
	local v5 = module2(p2.LayoutOrder)

	if v5 then
		return React.createElement(module, v5)
	end

	return nil
end

return SpawnEffectsPlusUpsell
