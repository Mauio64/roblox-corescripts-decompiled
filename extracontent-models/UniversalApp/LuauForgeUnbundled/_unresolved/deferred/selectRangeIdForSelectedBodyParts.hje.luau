require("@luauforge/bundled/dSj")

local module = require("@luauforge/deferred/hjf")

local function selectRangeIdForSelectedBodyParts(p2)
	return module(p2, p2.AvatarExperience.AvatarEditor.BodyColorPickerSettings.selectedBodyPartIndex)
end

return selectRangeIdForSelectedBodyParts
