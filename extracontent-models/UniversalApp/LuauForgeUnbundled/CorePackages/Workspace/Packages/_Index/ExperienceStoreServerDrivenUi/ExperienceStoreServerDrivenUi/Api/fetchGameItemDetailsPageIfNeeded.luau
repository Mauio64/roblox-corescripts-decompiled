local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/RobloxAppEnums").AppPage
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/DataHydration")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiSharedUtilities")
local sduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local GameItemType = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")
local getGameItemDetailsUrl = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Api/getGameItemDetailsUrl")
local getGameItemDetailsPageKey = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/getGameItemDetailsPageKey")
local reportMissingGameItemFields = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/reportMissingGameItemFields")

local FStringDebugGameItemDetailsMockPageIdentifier = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Flags/FStringDebugGameItemDetailsMockPageIdentifier")
local fFlagSduiToggleGamePassVote = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSduiToggleGamePassVote

local function markGamePassVoteUnavailableIfMissing(p2, p3)
	if p2.itemType ~= GameItemType.GamePass then
		return
	end

	local hydration_data = if p3 then p3.hydration_data else nil
	local gamePassVote = if hydration_data then hydration_data.gamePassVote else nil

	if gamePassVote == nil or gamePassVote[p2.itemId] == nil then
		DataHydration.Game.getGamePassVoteStore(false).markGamePassVoteUnavailable(p2.itemId)
	end
end

local function fetchGameItemDetailsPageIfNeeded(p2, loadTimer, p3)
	local game_item_details_page = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/ServiceContractsProto").apppageplatform.devstore.game_item_details_page

	local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
	local v6 = if FStringDebugGameItemDetailsMockPageIdentifier == "" then sduiResponseType.Protobuf else sduiResponseType.ProtobufJson
	return fetchIfNeeded({
		responseType = v6,
		url = getGameItemDetailsUrl(p2),
		surfaceKey = appPage.GameItemDetails,
		configKey = getGameItemDetailsPageKey(p2.itemType, p2.itemId),
		loadTimer = loadTimer,
		apiProto = game_item_details_page.GameItemDetailsPageResponse,
		onSuccess = function(p4, p5)
			reportMissingGameItemFields(p2, p5)

			if fFlagSduiToggleGamePassVote then
				local v7 = p2

				if v7.itemType ~= GameItemType.GamePass then
					return
				end

				local hydration_data = if p5 then p5.hydration_data else nil
				local gamePassVote = if hydration_data then hydration_data.gamePassVote else nil

				if gamePassVote == nil or gamePassVote[v7.itemId] == nil then
					DataHydration.Game.getGamePassVoteStore(false).markGamePassVoteUnavailable(v7.itemId)
				end
			end
		end
	}, p3)
end

return fetchGameItemDetailsPageIfNeeded
