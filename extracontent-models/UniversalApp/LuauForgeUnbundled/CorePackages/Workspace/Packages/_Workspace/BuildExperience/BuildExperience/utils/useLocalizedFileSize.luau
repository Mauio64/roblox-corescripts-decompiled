local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization

local formatFileSize = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/formatFileSize")

local function useLocalizedFileSize(p2)
	return useLocalization({ size = formatFileSize(p2) }).size
end

return useLocalizedFileSize
