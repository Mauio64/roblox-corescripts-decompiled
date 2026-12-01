local module = require("@luauforge/bundled/dSr")

local setOutfitTryOns = require("@luauforge/bundled/dWe").Actions.SetOutfitTryOns
local module2 = require("@luauforge/bundled/dVH")
local module3 = require("@luauforge/bundled/dWf")

return function(p2, p3)
	return function(object)
		local outfitTryOn = object:getState().AvatarExperience.AvatarScene.OutfitTryOn
		local tryOnItems = outfitTryOn.TryOnItems or {}

		if module.isEmpty(tryOnItems) then
			object:dispatch(module2(p2))
			return
		end

		local v5 = module3(tryOnItems, function()
			return { headShape = p2 }
		end)

		object:dispatch(setOutfitTryOns((module.Dictionary.join(outfitTryOn, {
			TryOnItems = v5
		}))))
	end
end
