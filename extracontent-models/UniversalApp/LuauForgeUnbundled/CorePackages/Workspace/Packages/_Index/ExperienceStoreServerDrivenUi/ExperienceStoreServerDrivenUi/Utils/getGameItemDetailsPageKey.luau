require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")

local function getGameItemDetailsPageKey(p2, p3)
	return `GameItemDetails_{p2}_{p3}`
end

return getGameItemDetailsPageKey
