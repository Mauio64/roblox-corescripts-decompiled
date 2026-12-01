local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local DataHydration = require(parent.DataHydration)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local GameItemDetailsLegacySubscriptionCreatorMissingCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsLegacySubscriptionCreatorMissingCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)
local refreshStoreForGameItem = require(ExperienceStoreServerDrivenUi.Utils.refreshStoreForGameItem)

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiSubscriptionCellPostPurchaseSync = SharedFlags.FFlagSduiSubscriptionCellPostPurchaseSync

local function getCreatorInfo(universeId: string)
	local data = DataHydration.Game.getGameInfoStore(false).getGameInfo(universeId).data(false)

	if data == nil or data.creatorType == nil or data.creatorId == nil then
		return nil
	end

	local formatted = `{data.creatorType}_{data.creatorId}`
	return DataHydration.Creator.getCreatorInfoStore(false).getCreatorInfo(formatted).data(false)
end

local function openSubscriptionPurchasePage(p, p2): nil | string
	local itemId = p2.itemId

	local data = DataHydration.Game.getGameSubscriptionStore(false).getGameSubscriptionInfo(itemId).data(false)

	if data == nil then
		return "Subscription isn't hydrated"
	end

	if (tonumber(data.priceInRobux) or 0) <= 0 and (tonumber(data.priceTier) or 0) <= 0 then
		return "Subscription price isn't hydrated"
	end

	local creatorInfo = getCreatorInfo(p2.universeId)
	local creatorName = creatorInfo and creatorInfo.creatorName or ""

	if creatorName == "" then
		logCounter(GameItemDetailsLegacySubscriptionCreatorMissingCounter)
	end

	local imageAssetId = tonumber(data.imageAssetId)
	local isSubscribed = data.isSubscribed == true

	p.dependencies.getNavigation().push(AppPage.SubscriptionPurchase, {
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
				subscriptionProviderId = p2.universeId,
				isForSale = true,
				subscriptionTargetKey = itemId
			},
			thumbnailString = not imageAssetId and "" or `rbxthumb://type=Asset&id={imageAssetId}&w=420&h=420`,
			isSubScribed = isSubscribed,
			isSubscribed = isSubscribed,
			creatorName = creatorInfo and creatorInfo.creatorName,
			creatorVerified = creatorInfo and creatorInfo.isVerified,
			onPurchaseSuccess = FFlagSduiSubscriptionCellPostPurchaseSync and function()
				DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(itemId, {
					id = data.id,
					isSubscribed = true
				})
			end or nil
		}
	})

	return nil
end

local function openLink(p, p2, data): nil | string
	local actionHandlerConfig = getSduiActionHandlerRegistry().getActionHandlerConfig(SduiActionType.Link)

	if actionHandlerConfig == nil or actionHandlerConfig.handler == nil then
		return "Link action isn't registered"
	end

	local url

	if data.itemType == GameItemType.GamePass then
		url = urlBuilder.game.info.pass({ passId = data.itemId })
	else
		url = urlBuilder.economy.info.developerProduct({
			universeId = data.universeId,
			productId = data.itemId
		})
	end

	actionHandlerConfig.handler({
		actionType = SduiActionType.Link,
		actionParams = {
			url = url,
			onWebviewClose = function()
				refreshStoreForGameItem(data)
			end
		}
	}, p2, p)

	return nil
end

local function navigateToLegacyGameItemPage(p, p2, p3)
	if p3.itemType == GameItemType.Subscription then
		return openSubscriptionPurchasePage(p, p3)
	end

	return openLink(p, p2, p3)
end

return navigateToLegacyGameItemPage
