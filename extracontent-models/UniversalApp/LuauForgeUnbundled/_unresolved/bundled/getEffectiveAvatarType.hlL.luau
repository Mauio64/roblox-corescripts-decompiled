require("@luauforge/bundled/eaM")

local function getEffectiveAvatarType(p2)
	return p2.AvatarExperience.AvatarScene.OutfitTryOn.AvatarType
		or p2.AvatarExperience.AvatarEditor.Character.AvatarType
end

return getEffectiveAvatarType
