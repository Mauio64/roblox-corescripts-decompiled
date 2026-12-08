require("@luauforge/bundled/eaM")

local module = require("@luauforge/bundled/hrt")

local function selectRangeIdForSelectedBodyParts(p2)
	return module(p2, p2.AvatarExperience.AvatarEditor.BodyColorPickerSettings.selectedBodyPartIndex)
end

return selectRangeIdForSelectedBodyParts
