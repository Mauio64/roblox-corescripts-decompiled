local numberLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").NumberLocalization

local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")

local function formatFileSize(p2)
	local v5 = p2 >= 1048576
	local v6 = p2 / (v5 and 1048576 or 1024)
	local v7 = { [1] = nil, if v5 then LocalizationStrings.FILE_SIZE_MB else LocalizationStrings.FILE_SIZE_KB }
	local localizeDecimal = numberLocalization.localizeDecimal

	local LocalizationService = game:GetService("LocalizationService")
	v7.number = localizeDecimal(v6, LocalizationService.RobloxLocaleId, 1)
	return v7
end

return formatFileSize
