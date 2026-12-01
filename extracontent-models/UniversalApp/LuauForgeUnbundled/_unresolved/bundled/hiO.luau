local clearTryOns = require("@luauforge/bundled/dSk").Actions.ClearTryOns
local module = require("@luauforge/bundled/dWO")

return function()
	return function(object)
		object:dispatch(module(object:getState().AvatarExperience.AvatarScene.OutfitTryOn))

		object:dispatch(clearTryOns())
	end
end
