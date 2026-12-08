require("@luauforge/bundled/egQ")

require("@luauforge/bundled/eaM")

local function selectLastSelectedHeadShape(p2)
	return p2.AvatarExperience.AvatarScene.OutfitTryOn.LastTryOnClassicHeadShape
end

return selectLastSelectedHeadShape
