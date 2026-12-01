local FFlagEditProfileImageR15UpgradePrompt = require(script.Parent.FFlagEditProfileImageR15UpgradePrompt)
local FFlagEditProfileImageV2ConsoleEnabled = require(script.Parent.FFlagEditProfileImageV2ConsoleEnabled)

local defineFastFlag = game:DefineFastFlag("EditProfileImageV2Enabled7", false)

local engineFeature = game:GetEngineFeature("AvatarEditorServiceApplyProfileConfigurationEnabled")
	and game:GetEngineFeature("ThumbnailCustomizationsInProfileConfigurationEnabled")

return (defineFastFlag or FFlagEditProfileImageV2ConsoleEnabled)
	and engineFeature
	and FFlagEditProfileImageR15UpgradePrompt
