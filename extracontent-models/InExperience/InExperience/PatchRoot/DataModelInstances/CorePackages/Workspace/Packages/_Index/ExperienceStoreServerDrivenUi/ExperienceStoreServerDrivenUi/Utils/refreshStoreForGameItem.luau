local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local DataHydration = require(parent.DataHydration)

local GameItemDetailsStoreRefreshSkippedCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsStoreRefreshSkippedCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)

local Players = game:GetService("Players")

local function refreshStoreForGameItem(p)
	if p.itemType == GameItemType.GamePass then
		DataHydration.Game.getGamePassStore(false).fetchPassesForUniverse(p.universeId)
	elseif p.itemType == GameItemType.DeveloperProduct then
		local data = DataHydration.Game.getGameInfoStore(false).getGameInfo(p.universeId).data(false)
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
