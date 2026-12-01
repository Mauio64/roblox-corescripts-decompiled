local FFlagEditProfileImageR15UpgradePrompt = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagEditProfileImageR15UpgradePrompt")
local FFlagEditProfileImageV2ConsoleEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagEditProfileImageV2ConsoleEnabled")

local defineFastFlag = game:DefineFastFlag("EditProfileImageV2Enabled7", false)

local engineFeature = game:GetEngineFeature("AvatarEditorServiceApplyProfileConfigurationEnabled")
	and game:GetEngineFeature("ThumbnailCustomizationsInProfileConfigurationEnabled")

return (defineFastFlag or FFlagEditProfileImageV2ConsoleEnabled) and engineFeature and FFlagEditProfileImageR15UpgradePrompt
