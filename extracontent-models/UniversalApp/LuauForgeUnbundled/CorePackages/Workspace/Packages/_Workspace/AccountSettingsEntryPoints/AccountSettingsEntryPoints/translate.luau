local LocalizationService = game:GetService("LocalizationService")

local function translate(p2)
	return require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/InExperienceLocales").Localization.new(LocalizationService.RobloxLocaleId):Format(p2)
end

return translate
