require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/UnifiedEventEnums")
local UnifiedEventLogConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/UnifiedEventLogConstants")
local UnifiedEventLogEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/UnifiedEventLogEnums")
local sendUnifiedEventLog = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/sendUnifiedEventLog")
local UnifiedEventCounterAggregator = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Lib/UnifiedEventCounterAggregator")
local AXUnifiedEventFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/AXUnifiedEventFilter")
local fFlagAXUnifiedEventCounters = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceFlags").FFlagAXUnifiedEventCounters
local fFlagAXUnifiedEventStrictPayloads = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceFlags").FFlagAXUnifiedEventStrictPayloads

local avatarScreen = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceNavigation").Enums.AvatarScreen
local unifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceNavigation").Enums.UnifiedLoggingSurface
local discoveryTabCategory = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceNavigation").Enums.DiscoveryTabCategory
local NavigationRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/NavigationRodux")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/RobloxAppEnums")

local navigateDown = NavigationRodux.Thunks.NavigateDown
local appPage = RobloxAppEnums.AppPage

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors

local AnalyticsService = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/AnalyticsService")
local ImpressionEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Enums/ImpressionEnums")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/SharedFlags")
local fFlagAXEnableHomeTryOnComplexView = SharedFlags.FFlagAXEnableHomeTryOnComplexView
local fFlagAXFixHomeAvatarsUnifiedPurchase = SharedFlags.FFlagAXFixHomeAvatarsUnifiedPurchase
local fFlagAXDiscoveryItemPurchaseAttribution = SharedFlags.FFlagAXDiscoveryItemPurchaseAttribution
local fFlagAppIaHomeCampaignSubTab = SharedFlags.FFlagAppIaHomeCampaignSubTab
local fFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/RobloxAppNavigation").NavigationCommands else nil

local defineFastFlag = game:DefineFastFlag("AXFixHomepageTryOnScreenAnalytics", false)

local v5 = {
	[appPage.Home] = ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_HOMEPAGE,
	[appPage.SearchPage] = ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_SEARCH_RESULTS
}
local campaign = appPage.Campaign
local v6 = if fFlagAppIaHomeCampaignSubTab then ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_HOMEPAGE else nil
v5[campaign] = v6

local v7 = {
	[appPage.Home] = unifiedLoggingSurface.DISCOVERY_HOMEPAGE,
	[appPage.SearchPage] = unifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS
}
local campaign2 = appPage.Campaign
local v8 = if fFlagAppIaHomeCampaignSubTab then unifiedLoggingSurface.DISCOVERY_HOMEPAGE else nil
v7[campaign2] = v8

local function reportOpenMarketplaceTryOnPropError(p2, p3, propName)
	local v9 = { name = sduiActionType.OpenMarketplaceTryOn, message = p3 }

	if propName ~= nil then
		v9.propName = propName
	end

	p2.dependencies.logger.reportError(sduiErrorType.InvalidActionParams, v9, p2.appPage)
end

return function(p2, p3, p4)
	local actionParams = p2 and p2.actionParams or nil

	if actionParams == nil then
		local v9 = {
			name = sduiActionType.OpenMarketplaceTryOn,
			message = "Missing actionParams"
		}

		p4.dependencies.logger.reportError(sduiErrorType.InvalidActionParams, v9, p4.appPage)
	else
		assert(actionParams, "actionParams must exist")

		local v9 = actionParams.itemId
		local v10 = tostring(v9)

		if v9 == nil then
			local formatted = `Missing itemId: {v10}`
			local v11 = {
				name = sduiActionType.OpenMarketplaceTryOn,
				message = formatted
			}

			v11.propName = "itemId"

			p4.dependencies.logger.reportError(sduiErrorType.InvalidActionParams, v11, p4.appPage)
		else
			local itemType = tostring(actionParams.itemType)

			if itemType == "Asset" or itemType == "Bundle" or itemType == "Look" then
				local v11

				if itemType == "Asset" then
					v11 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
				elseif itemType == "Bundle" then
					v11 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
				elseif itemType == "Look" then
					v11 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
				else
					v11 = UnifiedEventLogEnums.MarketplaceUnifiedItemType.UNDEFINED_ITEM_TYPE
				end

				local itemSubTypeName = actionParams.itemSubTypeName

				if (itemType == "Asset" or itemType == "Bundle") and itemSubTypeName == nil then
					local formatted = `Missing itemSubTypeName: {nil}`
					local v12 = {
						name = sduiActionType.OpenMarketplaceTryOn,
						message = formatted
					}

					v12.propName = "itemSubTypeName"

					p4.dependencies.logger.reportError(sduiErrorType.InvalidActionParams, v12, p4.appPage)
				else
					local itemPrice

					if fFlagAXUnifiedEventCounters then
						itemPrice = tonumber(actionParams.itemPrice)
					else
						itemPrice = actionParams.itemPrice
					end

					if itemPrice == nil then
						local formatted = `Missing itemPrice: {nil}`
						local v12 = {
							name = sduiActionType.OpenMarketplaceTryOn,
							message = formatted
						}

						v12.propName = "itemPrice"

						p4.dependencies.logger.reportError(
							sduiErrorType.InvalidActionParams,
							v12,
							p4.appPage
						)
					end

					local v12 = itemType .. v10

					local v13 = v7[p4.appPage]
					local campaign3

					if fFlagAppIaHomeCampaignSubTab and p4.appPage == appPage.Campaign then
						campaign3 = discoveryTabCategory.CAMPAIGN
					end

					local v14 = fFlagAXFixHomeAvatarsUnifiedPurchase and {
						widgetId = findAnalyticsFieldInAncestors("widgetId", p3),
						widgetType = findAnalyticsFieldInAncestors("widgetType", p3),
						widgetItemIds = findAnalyticsFieldInAncestors("widgetItemIds", p3),
						requestId = findAnalyticsFieldInAncestors("requestId", p3),
						itemPosition = findAnalyticsFieldInAncestors("itemPosition", p3)
					} or nil

					local v15 = "TryOnScreen"

					local v16 = v5[p4.appPage]

					if v16 == nil then
						p4.dependencies.logger.reportError(
							sduiErrorType.InvalidActionParams,
							{
								name = sduiActionType.OpenMarketplaceTryOn,
								message = `Unsupported appPage for OpenMarketplaceTryOn action: {p4.appPage}`
							},
							p4.appPage
						)
					else
						local v17 = {
							actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
							group = "AvatarItemWidgetClick",
							surface = v16,
							item_id = v9,
							item_type = itemType
						}

						if not defineFastFlag and p4.appPage == appPage.Home then
							v17 = {
								actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
								group = "HomePageAvatarWidgetClick",
								surface = ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE,
								item_id = v9,
								item_type = itemType
							}
							v15 = "HomeTryOnScreen"
						end

						if not fFlagAppIaHomeCampaignSubTab or p4.appPage ~= appPage.Campaign then
							v17.event_sender_api = ImpressionEnums.MarketplaceEventSenderAPI.SEND_ROBLOX_TELEMETRY_EVENT
							AnalyticsService.EventStream:sendTelemetryEvent(v15, "marketplaceOrganicFELog", v17)
						end

						local v18

						if fFlagAXFixHomeAvatarsUnifiedPurchase then
							local v19

							if v14.widgetId == nil or v14.widgetType == nil or v14.widgetItemIds == nil then
								v19 = false
							else
								v19 = v14.requestId ~= nil
							end

							v18 = {
								action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
								surface = v13,
								itemId = 0,
								itemType = 0
							}

							if fFlagAXUnifiedEventStrictPayloads then
								v9 = v10
							end

							v18.itemId = v9
							v18.itemType = v11

							if v19 then
								local v20 = if fFlagAXUnifiedEventStrictPayloads then tostring(v14.widgetId) else v14.widgetId
								v18.widgetId = v20

								local v21 = if fFlagAXUnifiedEventStrictPayloads then tostring(v14.widgetType) else v14.widgetType
								v18.widgetType = v21

								local v22 = if fFlagAXUnifiedEventStrictPayloads then tostring(v14.widgetItemIds) else v14.widgetItemIds
								v18.widgetItemIds = v22

								local v23 = if fFlagAXUnifiedEventStrictPayloads then tostring(v14.requestId) else v14.requestId
								v18.requestId = v23

								v18.uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP
								v18.widgetItemPrice = itemPrice
							else
								v18.organicItemPrice = itemPrice
							end
						else
							v18 = {
								action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
								surface = unifiedLoggingSurface.DISCOVERY_HOMEPAGE,
								itemId = v9,
								itemType = v11,
								widgetId = "DiscoveryHomepageAvatarWidget:1234",
								widgetType = "DiscoveryHomepageAvatarWidget",
								uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP,
								widgetItemPrice = itemPrice
							}
						end

						v18.category = campaign3

						if fFlagAXDiscoveryItemPurchaseAttribution then
							sendUnifiedEventLog(v18)
						else
							if fFlagAXUnifiedEventCounters then
								UnifiedEventCounterAggregator.record(v18, AXUnifiedEventFilter.filter(v18, {
									skipReporting = true
								}))
							end

							AnalyticsService.EventStream:sendTelemetryEvent(
								UnifiedEventLogConstants.EVENT_NAME,
								UnifiedEventLogConstants.EVENT_NAME,
								v18
							)
						end
					end

					local v17 = {
						name = appPage.AvatarExperienceWrapper,
						detail = v12,
						extraProps = 0
					}

					local v18 = { routeName = avatarScreen.TryOnItem, params = 0 }

					if itemType == "Look" then
						itemSubTypeName = nil
					end

					local v19 = {
						itemId = v10,
						itemType = itemType,
						itemSubTypeName = itemSubTypeName,
						mountAsFullView = false,
						mountAnimation = true,
						showRobuxBalance = true,
						showDropDownTopBar = true,
						fromSurface = v13,
						fromCategory = campaign3,
						detail = v12,
						hideTab = true,
						simpleView = p4.appPage == appPage.Home and not fFlagAXEnableHomeTryOnComplexView,
						shouldNavigateDown = true,
						avatarUnifiedAttribution = 0
					}

					if not fFlagAXFixHomeAvatarsUnifiedPurchase then
						v14 = nil
					end

					v19.avatarUnifiedAttribution = v14
					v18.params = v19
					v17.extraProps = v18

					if fFlagSignalsNavP3Dispatch then
						navigationCommands.down(navigationCommands.fromLegacyPage(v17))
					else
						p4.dependencies.dispatch(navigateDown(v17))
					end
				end
			else
				local formatted = `Invalid itemType: {itemType}`
				local v11 = {
					name = sduiActionType.OpenMarketplaceTryOn,
					message = formatted
				}

				v11.propName = "itemType"

				p4.dependencies.logger.reportError(sduiErrorType.InvalidActionParams, v11, p4.appPage)
			end
		end
	end
end
