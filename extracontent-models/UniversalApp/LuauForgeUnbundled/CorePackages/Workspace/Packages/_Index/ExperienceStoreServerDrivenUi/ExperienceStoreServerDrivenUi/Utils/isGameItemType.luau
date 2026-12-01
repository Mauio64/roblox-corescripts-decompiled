local GameItemType = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")

local function isGameItemType(p2): boolean
	return p2 == GameItemType.GamePass or p2 == GameItemType.DeveloperProduct or p2 == GameItemType.Subscription
end

return isGameItemType
