local AvatarExperienceFormValidation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/AvatarExperienceFormValidation")
local module2 = require("@luauforge/bundled/heY")

return (AvatarExperienceFormValidation.buildFormValidator({
	AvatarExperienceFormValidation.Validators.isNotNull,
	AvatarExperienceFormValidation.Validators.String.buildIsShorterThanOrEqualTo(module2.MAX_NAME_LENGTH),
	AvatarExperienceFormValidation.Validators.String.isNotWhitespace
}))
