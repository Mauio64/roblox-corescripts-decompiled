local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local parent = AvatarExperienceAnalytics.Parent

require(parent.UnifiedEventEnums)
local UnifiedEventLogConstants = require(AvatarExperienceAnalytics.UnifiedEventLogConstants)
local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local sendUnifiedEventLog = require(AvatarExperienceAnalytics.sendUnifiedEventLog)
local UnifiedEventCounterAggregator = require(AvatarExperienceAnalytics.Lib.UnifiedEventCounterAggregator)
local AXUnifiedEventFilter = require(AvatarExperienceAnalytics.AXUnifiedEventFilter)
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local AvatarExperienceFlags2 = require(parent.AvatarExperienceFlags)
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags2.FFlagAXUnifiedEventStrictPayloads

local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local AvatarExperienceNavigation2 = require(parent.AvatarExperienceNavigation)
local UnifiedLoggingSurface = AvatarExperienceNavigation2.Enums.UnifiedLoggingSurface
local AvatarExperienceNavigation3 = require(parent.AvatarExperienceNavigation)
local DiscoveryTabCategory = AvatarExperienceNavigation3.Enums.DiscoveryTabCategory
local NavigationRodux = require(parent.NavigationRodux)
local RobloxAppEnums = require(parent.RobloxAppEnums)

local NavigateDown = NavigationRodux.Thunks.NavigateDown
local AppPage = RobloxAppEnums.AppPage

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors

local AnalyticsService = require(AvatarExperienceAnalytics.AnalyticsService)
local ImpressionEnums = require(AvatarExperienceAnalytics.Enums.ImpressionEnums)

local SharedFlags = require(parent.SharedFlags)
local FFlagAXEnableHomeTryOnComplexView = SharedFlags.FFlagAXEnableHomeTryOnComplexView
local FFlagAXFixHomeAvatarsUnifiedPurchase = SharedFlags.FFlagAXFixHomeAvatarsUnifiedPurchase
local FFlagAXDiscoveryItemPurchaseAttribution = SharedFlags.FFlagAXDiscoveryItemPurchaseAttribution
local FFlagAppIaHomeCampaignSubTab = SharedFlags.FFlagAppIaHomeCampaignSubTab
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if FFlagSignalsNavP3Dispatch then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local defineFastFlag = game:DefineFastFlag("AXFixHomepageTryOnScreenAnalytics", false)

local v = {
	[AppPage.Home] = ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_HOMEPAGE,
	[AppPage.SearchPage] = ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_SEARCH_RESULTS
}
local Campaign = AppPage.Campaign
local v2

if FFlagAppIaHomeCampaignSubTab then
	v2 = ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_HOMEPAGE
end

v[Campaign] = v2

local v3 = {
	[AppPage.Home] = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE,
	[AppPage.SearchPage] = UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS
}
local campaign = AppPage.Campaign
local v4

if FFlagAppIaHomeCampaignSubTab then
	v4 = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE
end

v3[campaign] = v4

local function reportOpenMarketplaceTryOnPropError(p, message: string, propName: string?) -- 4 equivalent calls inferred from this helper
	local v5 = { name = SduiActionType.OpenMarketplaceTryOn, message = message }

	if propName ~= nil then
		v5.propName = propName
	end

	p.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, v5, p.appPage)
end

return function(p, p2, p3)
	local actionParams = p and p.actionParams or nil

	if actionParams == nil then
		local v5 = { name = SduiActionType.OpenMarketplaceTryOn, message = "Missing actionParams" }

		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, v5, p3.appPage)
	else
		assert(actionParams, "actionParams must exist")

		local v5 = actionParams.itemId
		local itemId = tostring(v5)

		if v5 == nil then
			reportOpenMarketplaceTryOnPropError(p3, `Missing itemId: {itemId}`, "itemId") -- inferred equivalent call
		else
			local itemType = tostring(actionParams.itemType)

			if itemType == "Asset" or itemType == "Bundle" or itemType == "Look" then
				local itemType2

				if itemType == "Asset" then
					itemType2 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
				elseif itemType == "Bundle" then
					itemType2 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
				elseif itemType == "Look" then
					itemType2 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
				else
					itemType2 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.UNDEFINED_ITEM_TYPE
				end

				local itemSubTypeName = actionParams.itemSubTypeName

				if (itemType == "Asset" or itemType == "Bundle") and itemSubTypeName == nil then
					reportOpenMarketplaceTryOnPropError(p3, `Missing itemSubTypeName: {nil}`, "itemSubTypeName") -- inferred equivalent call
				else
					local itemPrice

					if FFlagAXUnifiedEventCounters then
						itemPrice = tonumber(actionParams.itemPrice)
					else
						itemPrice = actionParams.itemPrice
					end

					if itemPrice == nil then
						reportOpenMarketplaceTryOnPropError(p3, `Missing itemPrice: {nil}`, "itemPrice") -- inferred equivalent call
					end

					local detail = itemType .. itemId

					local v6 = v3[p3.appPage]
					local campaign2

					if FFlagAppIaHomeCampaignSubTab and p3.appPage == AppPage.Campaign then
						campaign2 = DiscoveryTabCategory.CAMPAIGN
					end

					local avatarUnifiedAttribution = FFlagAXFixHomeAvatarsUnifiedPurchase and {
						widgetId = findAnalyticsFieldInAncestors("widgetId", p2),
						widgetType = findAnalyticsFieldInAncestors("widgetType", p2),
						widgetItemIds = findAnalyticsFieldInAncestors("widgetItemIds", p2),
						requestId = findAnalyticsFieldInAncestors("requestId", p2),
						itemPosition = findAnalyticsFieldInAncestors("itemPosition", p2)
					} or nil

					local v7 = "TryOnScreen"

					local surface = v[p3.appPage]

					if surface == nil then
						p3.dependencies.logger.reportError(
							SduiErrorType.InvalidActionParams,
							{
								name = SduiActionType.OpenMarketplaceTryOn,
								message = `Unsupported appPage for OpenMarketplaceTryOn action: {p3.appPage}`
							},
							p3.appPage
						)
					else
						local v8 = {
							actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
							group = "AvatarItemWidgetClick",
							surface = surface,
							item_id = v5,
							item_type = itemType
						}

						if not defineFastFlag and p3.appPage == AppPage.Home then
							v8 = {
								actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
								group = "HomePageAvatarWidgetClick",
								surface = ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE,
								item_id = v5,
								item_type = itemType
							}
							v7 = "HomeTryOnScreen"
						end

						if not FFlagAppIaHomeCampaignSubTab or p3.appPage ~= AppPage.Campaign then
							v8.event_sender_api = ImpressionEnums.MarketplaceEventSenderAPI.SEND_ROBLOX_TELEMETRY_EVENT
							AnalyticsService.EventStream:sendTelemetryEvent(v7, "marketplaceOrganicFELog", v8)
						end

						local v9

						if FFlagAXFixHomeAvatarsUnifiedPurchase then
							local v10

							if
								avatarUnifiedAttribution.widgetId == nil
								or avatarUnifiedAttribution.widgetType == nil
								or avatarUnifiedAttribution.widgetItemIds == nil
							then
								v10 = false
							else
								v10 = avatarUnifiedAttribution.requestId ~= nil
							end

							v9 = {
								action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
								surface = v6,
								itemId = 0,
								itemType = 0
							}

							if FFlagAXUnifiedEventStrictPayloads then
								v5 = itemId
							end

							v9.itemId = v5
							v9.itemType = itemType2

							if v10 then
								local widgetId

								if FFlagAXUnifiedEventStrictPayloads then
									widgetId = tostring(avatarUnifiedAttribution.widgetId)
								else
									widgetId = avatarUnifiedAttribution.widgetId
								end

								v9.widgetId = widgetId
								local widgetType

								if FFlagAXUnifiedEventStrictPayloads then
									widgetType = tostring(avatarUnifiedAttribution.widgetType)
								else
									widgetType = avatarUnifiedAttribution.widgetType
								end

								v9.widgetType = widgetType
								local widgetItemIds

								if FFlagAXUnifiedEventStrictPayloads then
									widgetItemIds = tostring(avatarUnifiedAttribution.widgetItemIds)
								else
									widgetItemIds = avatarUnifiedAttribution.widgetItemIds
								end

								v9.widgetItemIds = widgetItemIds
								local requestId

								if FFlagAXUnifiedEventStrictPayloads then
									requestId = tostring(avatarUnifiedAttribution.requestId)
								else
									requestId = avatarUnifiedAttribution.requestId
								end

								v9.requestId = requestId

								v9.uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP
								v9.widgetItemPrice = itemPrice
							else
								v9.organicItemPrice = itemPrice
							end
						else
							v9 = {
								action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
								surface = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE,
								itemId = v5,
								itemType = itemType2,
								widgetId = "DiscoveryHomepageAvatarWidget:1234",
								widgetType = "DiscoveryHomepageAvatarWidget",
								uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP,
								widgetItemPrice = itemPrice
							}
						end

						v9.category = campaign2

						if FFlagAXDiscoveryItemPurchaseAttribution then
							sendUnifiedEventLog(v9)
						else
							if FFlagAXUnifiedEventCounters then
								UnifiedEventCounterAggregator.record(
									v9,
									AXUnifiedEventFilter.filter(v9, { skipReporting = true })
								)
							end

							AnalyticsService.EventStream:sendTelemetryEvent(
								UnifiedEventLogConstants.EVENT_NAME,
								UnifiedEventLogConstants.EVENT_NAME,
								v9
							)
						end
					end

					local v8 = {
						name = AppPage.AvatarExperienceWrapper,
						detail = detail,
						extraProps = 0
					}

					local extraProps = { routeName = AvatarScreen.TryOnItem, params = 0 }

					if itemType == "Look" then
						itemSubTypeName = nil
					end

					local params = {
						itemId = itemId,
						itemType = itemType,
						itemSubTypeName = itemSubTypeName,
						mountAsFullView = false,
						mountAnimation = true,
						showRobuxBalance = true,
						showDropDownTopBar = true,
						fromSurface = v6,
						fromCategory = campaign2,
						detail = detail,
						hideTab = true,
						simpleView = p3.appPage == AppPage.Home and not FFlagAXEnableHomeTryOnComplexView,
						shouldNavigateDown = true,
						avatarUnifiedAttribution = 0
					}

					if not FFlagAXFixHomeAvatarsUnifiedPurchase then
						avatarUnifiedAttribution = nil
					end

					params.avatarUnifiedAttribution = avatarUnifiedAttribution
					extraProps.params = params
					v8.extraProps = extraProps

					if FFlagSignalsNavP3Dispatch then
						navigationCommands.down(navigationCommands.fromLegacyPage(v8))
					else
						p3.dependencies.dispatch(NavigateDown(v8))
					end
				end
			else
				reportOpenMarketplaceTryOnPropError(p3, `Invalid itemType: {itemType}`, "itemType") -- inferred equivalent call
			end
		end
	end
end
