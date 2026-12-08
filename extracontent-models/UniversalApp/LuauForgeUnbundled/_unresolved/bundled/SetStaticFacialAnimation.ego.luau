local module = require("@luauforge/bundled/eaU")
local module2 = require("@luauforge/bundled/efP")
local module3 = require("@luauforge/bundled/egm")
local setOutfitTryOns = require("@luauforge/bundled/egl").Actions.SetOutfitTryOns

local function SetStaticFacialAnimation(p2, p3)
	return function(object)
		local outfitTryOn = object:getState().AvatarExperience.AvatarScene.OutfitTryOn
		local tryOnItems = outfitTryOn.TryOnItems or {}

		if module.isEmpty(tryOnItems) then
			object:dispatch(module2(p2))
			return
		end

		local v5 = module3(tryOnItems, function()
			return { staticFacialAnimation = p2 }
		end)

		object:dispatch(setOutfitTryOns((module.Dictionary.join(outfitTryOn, {
			TryOnItems = v5
		}))))
	end
end

return SetStaticFacialAnimation
