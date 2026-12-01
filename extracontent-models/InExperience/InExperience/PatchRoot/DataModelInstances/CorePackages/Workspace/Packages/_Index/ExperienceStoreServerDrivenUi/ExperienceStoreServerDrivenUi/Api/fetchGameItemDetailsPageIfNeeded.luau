local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local DataHydration = require(parent.DataHydration)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local getGameItemDetailsUrl = require(ExperienceStoreServerDrivenUi.Api.getGameItemDetailsUrl)
local getGameItemDetailsPageKey = require(ExperienceStoreServerDrivenUi.Utils.getGameItemDetailsPageKey)
local reportMissingGameItemFields = require(ExperienceStoreServerDrivenUi.Utils.reportMissingGameItemFields)

local FStringDebugGameItemDetailsMockPageIdentifier = require(ExperienceStoreServerDrivenUi.Flags.FStringDebugGameItemDetailsMockPageIdentifier)
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiToggleGamePassVote = SharedFlags.FFlagSduiToggleGamePassVote

local function markGamePassVoteUnavailableIfMissing(p, p2) -- 1 equivalent call inferred from this helper
	if p.itemType ~= GameItemType.GamePass then
		return
	end

	local hydration_data

	if p2 then
		hydration_data = p2.hydration_data
	end

	local gamePassVote

	if hydration_data then
		gamePassVote = hydration_data.gamePassVote
	end

	if gamePassVote == nil or gamePassVote[p.itemId] == nil then
		DataHydration.Game.getGamePassVoteStore(false).markGamePassVoteUnavailable(p.itemId)
	end
end

local function fetchGameItemDetailsPageIfNeeded(p, loadTimer, flag: boolean?)
	local ServiceContractsProto = require(parent.ServiceContractsProto)
	local game_item_details_page = ServiceContractsProto.apppageplatform.devstore.game_item_details_page

	local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
	local responseType

	if FStringDebugGameItemDetailsMockPageIdentifier == "" then
		responseType = SduiResponseType.Protobuf
	else
		responseType = SduiResponseType.ProtobufJson
	end

	return fetchIfNeeded({
		responseType = responseType,
		url = getGameItemDetailsUrl(p),
		surfaceKey = AppPage.GameItemDetails,
		configKey = getGameItemDetailsPageKey(p.itemType, p.itemId),
		loadTimer = loadTimer,
		apiProto = game_item_details_page.GameItemDetailsPageResponse,
		onSuccess = function(_, p2)
			reportMissingGameItemFields(p, p2)

			if FFlagSduiToggleGamePassVote then
				markGamePassVoteUnavailableIfMissing(p, p2) -- inferred equivalent call
			end
		end
	}, flag)
end

return fetchGameItemDetailsPageIfNeeded
