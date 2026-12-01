local AXUnifiedEventFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/AXUnifiedEventFilter")
local UnifiedEventLogEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/UnifiedEventLogEnums")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Generated/UnifiedEventTypes")
local sendUnifiedEventLog = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/sendUnifiedEventLog")
local send = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/sendPassthroughUnifiedEventLog").send
local UnifiedEventLoggingUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Utils/UnifiedEventLoggingUtils")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceFlags")
local fFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local fFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local unifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceNavigation").Enums.UnifiedLoggingSurface
local discoveryTabCategory = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceNavigation").Enums.DiscoveryTabCategory
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/RobloxAppEnums").AppPage
local fFlagAppIaHomeCampaignSubTab = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/SharedFlags").FFlagAppIaHomeCampaignSubTab

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/SduiCoreSystem")
local sduiErrors = SduiCoreSystem.SduiErrors
local sduiLogger = SduiCoreSystem.SduiLogger
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors

local findCollectionItemInstances = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Sdui/findCollectionItemInstances")

local v5 = {}

local marketplaceUnifiedAction = UnifiedEventLogEnums.MarketplaceUnifiedAction
local marketplaceUnifiedItemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType

local function gridPosition(p2, p3)
	if p3 and not (p3 <= 0) then
		return math.ceil(p2 / p3), (p2 - 1) % p3 + 1
	end

	return 1, p2
end

local function SduiMarketplaceItemImpressionsHandler(p2, list, p3, p4, value, p5)
	if #list == 0 or #(p3 or v5) == 0 then
		sduiLogger.reportError(sduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions, {
			name = "SduiMarketplaceItemImpressionsHandler",
			message = `No entries to log: impressionIndexes={#list}, itemAnalyticsDatas={#(p3 or v5)}`
		}, p2.appPage)
		return 0
	end

	local v6 = { analyticsData = p4 }
	local analyticsFieldInAncestors = findAnalyticsFieldInAncestors("surface", v6)
	local analyticsFieldInAncestors2 = findAnalyticsFieldInAncestors("itemType", v6)
	local analyticsFieldInAncestors3 = findAnalyticsFieldInAncestors("universeId", v6)
	local analyticsFieldInAncestors4 = findAnalyticsFieldInAncestors("itemsPerRow", v6)
	local v7 = if analyticsFieldInAncestors3 ~= nil then tonumber(analyticsFieldInAncestors3) else nil
	local v8 = if analyticsFieldInAncestors4 ~= nil then tonumber(analyticsFieldInAncestors4) else nil
	local v9

	if analyticsFieldInAncestors ~= nil then
		v9 = unifiedLoggingSurface[analyticsFieldInAncestors]
	end

	local v10

	if analyticsFieldInAncestors2 ~= nil then
		v10 = marketplaceUnifiedItemType[analyticsFieldInAncestors2]
	end

	if not v9 then
		sduiLogger.reportError(
			sduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions,
			{
				name = "SduiMarketplaceItemImpressionsHandler",
				message = `Missing or unknown surface on analytics data: {tostring(analyticsFieldInAncestors)}`
			},
			p2.appPage
		)
		return 0
	end

	if not v10 then
		sduiLogger.reportError(
			sduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions,
			{
				name = "SduiMarketplaceItemImpressionsHandler",
				message = `Missing or unknown itemType on analytics data: {tostring(analyticsFieldInAncestors2)}`
			},
			p2.appPage
		)
		return 0
	end

	local campaign

	if fFlagAppIaHomeCampaignSubTab and p2.appPage == appPage.Campaign then
		campaign = discoveryTabCategory.CAMPAIGN
	end

	local v11 = findCollectionItemInstances(p5)
	local count = 0

	for k, item in list do
		local v12 = p3[item]

		if v12 == nil then
			continue
		end

		local v13 = (value or 0) + item
		local v14

		if v8 and not (v8 <= 0) then
			v14 = math.ceil(v13 / v8)
			v13 = (v13 - 1) % v8 + 1
		else
			v14 = 1
		end

		if fFlagAXUnifiedEventStrictPayloads then
			local v15 = v11[item]
			local v16 = if v15 then UnifiedEventLoggingUtils.getScreenSize(v15) else nil

			local v17 = if v15 then UnifiedEventLoggingUtils.getElementSizeAndPosition(v15) else nil

			local v18 = {
				action = marketplaceUnifiedAction.ITEM_IMPRESSION,
				surface = v9,
				category = if fFlagAppIaHomeCampaignSubTab then campaign else nil,
				itemType = v10,
				itemId = v12.id,
				universeId = v7,
				gridPositionRow = v14,
				gridPositionColumn = v13,
				screenSizeWidth = 0,
				screenSizeHeight = 0,
				elementSizeWidth = 0,
				elementSizeHeight = 0,
				elementCoordinatesX = 0,
				elementCoordinatesY = 0,
				elementRelativePositionX = 0,
				elementRelativePositionY = 0
			}

			local v20 = if v16 then v16.screenSizeWidth else nil
			v18.screenSizeWidth = v20
			local v21 = if v16 then v16.screenSizeHeight else nil
			v18.screenSizeHeight = v21
			local v22 = if v17 then v17.elementSizeWidth else nil
			v18.elementSizeWidth = v22
			local v23 = if v17 then v17.elementSizeHeight else nil
			v18.elementSizeHeight = v23

			local v24 = if v17 then v17.elementCoordinatesX else nil
			v18.elementCoordinatesX = v24

			local v25 = if v17 then v17.elementCoordinatesY else nil
			v18.elementCoordinatesY = v25

			local v26 = if v17 then v17.elementRelativePositionX else nil
			v18.elementRelativePositionX = v26

			local v27 = if v17 then v17.elementRelativePositionY else nil
			v18.elementRelativePositionY = v27

			local filtered = nil

			if fFlagAXUnifiedEventCounters then
				filtered = AXUnifiedEventFilter.filter(v18)
			else
				AXUnifiedEventFilter.filter(v18)
			end

			send(v18, nil, fFlagAXUnifiedEventCounters and { filterPassed = filtered } or nil)
		else
			local v15 = {
				action = marketplaceUnifiedAction.ITEM_IMPRESSION,
				surface = v9,
				category = if fFlagAppIaHomeCampaignSubTab then campaign else nil,
				itemType = v10,
				itemId = v12.id,
				universeId = v7,
				gridPositionRow = v14,
				gridPositionColumn = v13
			}

			local v17 = v11[item]

			if v17 then
				for k2, v18 in UnifiedEventLoggingUtils.getScreenSize(v17) do
					v15[k2] = v18
				end

				for k2, v18 in UnifiedEventLoggingUtils.getElementSizeAndPosition(v17) do
					v15[k2] = v18
				end
			end

			local filtered = nil

			if fFlagAXUnifiedEventCounters then
				filtered = AXUnifiedEventFilter.filter(v15)
			else
				AXUnifiedEventFilter.filter(v15)
			end

			sendUnifiedEventLog(v15, nil, fFlagAXUnifiedEventCounters and {
				filterPassed = filtered
			} or nil)
		end

		count += 1
	end

	if count == 0 then
		sduiLogger.reportError(
			sduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions,
			{
				name = "SduiMarketplaceItemImpressionsHandler",
				message = "No valid items found for impression indexes"
			},
			p2.appPage
		)
	end

	return count
end

return SduiMarketplaceItemImpressionsHandler
