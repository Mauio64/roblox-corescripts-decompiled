local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")

local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local function isGameItemType(p): boolean
	return p == GameItemType.GamePass or p == GameItemType.DeveloperProduct or p == GameItemType.Subscription
end

return isGameItemType
