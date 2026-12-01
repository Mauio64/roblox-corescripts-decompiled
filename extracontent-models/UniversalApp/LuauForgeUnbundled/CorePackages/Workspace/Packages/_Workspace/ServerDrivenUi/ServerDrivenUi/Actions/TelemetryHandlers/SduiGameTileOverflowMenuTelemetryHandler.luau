local DiscoveryAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/DiscoveryAnalytics")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local omniRecommendationsContentType = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/DiscoveryTypes").OmniRecommendationsContentType
local fFlagSduiGameTileDirectAction = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiGameTileDirectAction

local fFlagLuaAppEnableFlexibleFeatureTileVariants = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppEnableFlexibleFeatureTileVariants

local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local gameTileOverflowMenuAction = DiscoveryAnalytics.Events.gameTileOverflowMenuAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

local function SduiGameTileOverflowMenuTelemetryHandler(p2, p3, p4)
	local actionTelemetryFieldValue = getActionTelemetryFieldValue(p2, p3, "menuItemId")

	if typeof(actionTelemetryFieldValue) ~= "string" or actionTelemetryFieldValue == "" then
		return
	end

	local actionTelemetryFieldValue2 = getActionTelemetryFieldValue(p2, p3, "universeId")
	local actionTelemetryFieldValue3 = getActionTelemetryFieldValue(p2, p3, "collectionId")
	local v5

	if fFlagLuaAppEnableFlexibleFeatureTileVariants then
		v5 = getActionTelemetryFieldValue(p2, p3, "contentType")
	end

	local actionTelemetryFieldValue4 = getActionTelemetryFieldValue(
		p2,
		p3,
		"availableMenuItemIds",
		actionTelemetryFieldValue
	)
	local v6

	if fFlagSduiGameTileDirectAction then
		v6 = findAnalyticsFieldInAncestors("isDirectAction", p3)
	end

	local appPage = p4.appPage or "Unknown"

	local v8 = {
		universeId = fFlagLuaAppEnableFlexibleFeatureTileVariants and v5 == omniRecommendationsContentType.AdLink and (actionTelemetryFieldValue2 or "") or actionTelemetryFieldValue2,
		sortId = actionTelemetryFieldValue3,
		actionType = "GameTileOverflowMenuItemActivated",
		menuItem = actionTelemetryFieldValue,
		availableMenuItems = 0,
		isDirectAction = 0,
		contentType = 0
	}

	if typeof(actionTelemetryFieldValue4) ~= "string" then
		actionTelemetryFieldValue4 = nil
	end

	v8.availableMenuItems = actionTelemetryFieldValue4

	if typeof(v6) ~= "boolean" then
		v6 = nil
	end

	v8.isDirectAction = v6

	if not fFlagLuaAppEnableFlexibleFeatureTileVariants or typeof(v5) ~= "string" then
		v5 = nil
	end

	v8.contentType = v5
	gameTileOverflowMenuAction(v8, appPage)
end

return SduiGameTileOverflowMenuTelemetryHandler
