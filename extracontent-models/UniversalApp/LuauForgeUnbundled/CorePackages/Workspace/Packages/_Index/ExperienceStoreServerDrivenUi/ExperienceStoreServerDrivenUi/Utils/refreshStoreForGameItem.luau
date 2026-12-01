local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/DataHydration")

local GameItemDetailsStoreRefreshSkippedCounter = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Events/GameItemDetailsStoreRefreshSkippedCounter")
local GameItemType = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")
local logCounter = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/logCounter")

local Players = game:GetService("Players")

local function refreshStoreForGameItem(p2)
	if p2.itemType == GameItemType.GamePass then
		DataHydration.Game.getGamePassStore(false).fetchPassesForUniverse(p2.universeId)
	elseif p2.itemType == GameItemType.DeveloperProduct then
		local data = DataHydration.Game.getGameInfoStore(false).getGameInfo(p2.universeId).data(false)
		local rootPlaceId = data and data.rootPlaceId
		local localPlayer = Players.LocalPlayer

		if rootPlaceId == nil then
			if data ~= nil then
				logCounter(GameItemDetailsStoreRefreshSkippedCounter)
			end
		elseif localPlayer == nil then
			return
		else
			DataHydration.Game.getGameDeveloperProductStore(false).fetchStatuses(
				tostring(localPlayer.UserId),
				(tostring(rootPlaceId))
			)
		end
	end
end

return refreshStoreForGameItem
