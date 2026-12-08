local clearTryOns = require("@luauforge/bundled/eaN").Actions.ClearTryOns
local module = require("@luauforge/bundled/egV")

return function()
	return function(object)
		object:dispatch(module(object:getState().AvatarExperience.AvatarScene.OutfitTryOn))

		object:dispatch(clearTryOns())
	end
end
