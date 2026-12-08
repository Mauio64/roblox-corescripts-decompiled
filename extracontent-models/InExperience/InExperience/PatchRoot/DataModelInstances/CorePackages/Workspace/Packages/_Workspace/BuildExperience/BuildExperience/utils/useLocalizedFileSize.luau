local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local formatFileSize = require(BuildExperience.utils.formatFileSize)

local function useLocalizedFileSize(p: number)
	return useLocalization({ size = formatFileSize(p) }).size
end

return useLocalizedFileSize
