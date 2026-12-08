local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hwg")
local module2 = require("@luauforge/bundled/hwh")

local function SpawnEffectsPlusUpsell(p2)
	local v5 = module2(p2.LayoutOrder)

	if v5 then
		return React.createElement(module, v5)
	end

	return nil
end

return SpawnEffectsPlusUpsell
