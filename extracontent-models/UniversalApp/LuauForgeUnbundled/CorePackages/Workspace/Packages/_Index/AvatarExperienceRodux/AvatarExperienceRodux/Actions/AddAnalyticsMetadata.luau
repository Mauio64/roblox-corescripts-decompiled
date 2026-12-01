local makeActionCreator = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceRodux/Rodux").makeActionCreator
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceRodux/AvatarExperienceModel")

return makeActionCreator("AddAnalyticsMetadata", function(p2)
	return { metadata = p2 }
end)
