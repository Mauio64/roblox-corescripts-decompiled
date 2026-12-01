local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/RobloxAppEnums").AppPage
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/DataHydration")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiCoreSystem")
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/UrlBuilder").UrlBuilder
local sduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local GameItemDetailsLegacySubscriptionCreatorMissingCounter = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Events/GameItemDetailsLegacySubscriptionCreatorMissingCounter")
local GameItemType = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")
local logCounter = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/logCounter")
local refreshStoreForGameItem = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/refreshStoreForGameItem")

local fFlagSduiSubscriptionCellPostPurchaseSync = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSduiSubscriptionCellPostPurchaseSync

local function getCreatorInfo(universeId)
	local data = DataHydration.Game.getGameInfoStore(false).getGameInfo(universeId).data(false)

	if data == nil or data.creatorType == nil or data.creatorId == nil then
		return nil
	end

	local formatted = `{data.creatorType}_{data.creatorId}`
	return DataHydration.Creator.getCreatorInfoStore(false).getCreatorInfo(formatted).data(false)
end

local function openSubscriptionPurchasePage(p2, p3): nil | string
	local itemId = p3.itemId

	local data = DataHydration.Game.getGameSubscriptionStore(false).getGameSubscriptionInfo(itemId).data(false)

	if data == nil then
		return "Subscription isn't hydrated"
	end

	if (tonumber(data.priceInRobux) or 0) <= 0 and (tonumber(data.priceTier) or 0) <= 0 then
		return "Subscription price isn't hydrated"
	end

	local creatorInfo = getCreatorInfo(p3.universeId)
	local creatorName = creatorInfo and creatorInfo.creatorName or ""

	if creatorName == "" then
		logCounter(GameItemDetailsLegacySubscriptionCreatorMissingCounter)
	end

	local imageAssetId = tonumber(data.imageAssetId)
	local isSubscribed = data.isSubscribed == true

	p2.dependencies.getNavigation().push(appPage.SubscriptionPurchase, {
		extraProps = {
			subscriptionPurchaseProductInfo = {
				name = data.name or "",
				description = data.description or "",
				iconImageAssetId = imageAssetId or 0,
				subscriptionPeriod = data.periodType or "",
				displayPrice = data.priceDisplay or "",
				priceInRobux = tonumber(data.priceInRobux),
				priceTier = tonumber(data.priceTier) or 0,
				subscriptionProviderName = creatorName,
				subscriptionProviderId = p3.universeId,
				isForSale = true,
				subscriptionTargetKey = itemId
			},
			thumbnailString = not imageAssetId and "" or `rbxthumb://type=Asset&id={imageAssetId}&w=420&h=420`,
			isSubScribed = isSubscribed,
			isSubscribed = isSubscribed,
			creatorName = creatorInfo and creatorInfo.creatorName,
			creatorVerified = creatorInfo and creatorInfo.isVerified,
			onPurchaseSuccess = fFlagSduiSubscriptionCellPostPurchaseSync and function()
				DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(itemId, {
					id = data.id,
					isSubscribed = true
				})
			end or nil
		}
	})

	return nil
end

local function openLink(p2, p3, data): nil | string
	local actionHandlerConfig = getSduiActionHandlerRegistry().getActionHandlerConfig(sduiActionType.Link)

	if actionHandlerConfig == nil or actionHandlerConfig.handler == nil then
		return "Link action isn't registered"
	end

	local v5 = if data.itemType == GameItemType.GamePass then urlBuilder.game.info.pass({
		passId = data.itemId
	}) else urlBuilder.economy.info.developerProduct({
		universeId = data.universeId,
		productId = data.itemId
	})

	actionHandlerConfig.handler({
		actionType = sduiActionType.Link,
		actionParams = {
			url = v5,
			onWebviewClose = function()
				refreshStoreForGameItem(data)
			end
		}
	}, p3, p2)

	return nil
end

local function navigateToLegacyGameItemPage(p2, p3, p4)
	if p4.itemType == GameItemType.Subscription then
		return openSubscriptionPurchasePage(p2, p4)
	end

	return openLink(p2, p3, p4)
end

return navigateToLegacyGameItemPage
