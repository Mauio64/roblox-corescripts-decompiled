local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Localization = require(parent.Localization)
local NumberLocalization = Localization.NumberLocalization

local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local function formatFileSize(p: number)
	local v = p >= 1048576
	local v2 = p / (v and 1048576 or 1024)
	local v3

	if v then
		v3 = LocalizationStrings.FILE_SIZE_MB
	else
		v3 = LocalizationStrings.FILE_SIZE_KB
	end

	local localizeDecimal = NumberLocalization.localizeDecimal

	local LocalizationService = game:GetService("LocalizationService")
	return {
		v3,
		number = localizeDecimal(v2, LocalizationService.RobloxLocaleId, 1)
	}
end

return formatFileSize
