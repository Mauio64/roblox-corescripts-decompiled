local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")

require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local function getGameItemDetailsPageKey(p, p2: string)
	return `GameItemDetails_{p}_{p2}`
end

return getGameItemDetailsPageKey
