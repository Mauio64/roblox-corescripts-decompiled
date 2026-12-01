local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local FFlagBuildExperiencePreviewsTab = require(BuildExperience.Flags.FFlagBuildExperiencePreviewsTab)

local SharedFlags = require(parent.SharedFlags)
return SharedFlags.FFlagBuildInspirationTab and FFlagBuildExperiencePreviewsTab
