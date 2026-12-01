local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local DiscoveryTypes = require(parent.DiscoveryTypes)
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiGameTileDirectAction = SharedFlags.FFlagSduiGameTileDirectAction

local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppEnableFlexibleFeatureTileVariants = SharedFlags2.FFlagLuaAppEnableFlexibleFeatureTileVariants

local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local gameTileOverflowMenuAction = DiscoveryAnalytics.Events.gameTileOverflowMenuAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

local function SduiGameTileOverflowMenuTelemetryHandler(p, p2, p3)
	local actionTelemetryFieldValue = getActionTelemetryFieldValue(p, p2, "menuItemId")

	if typeof(actionTelemetryFieldValue) ~= "string" or actionTelemetryFieldValue == "" then
		return
	end

	local actionTelemetryFieldValue2 = getActionTelemetryFieldValue(p, p2, "universeId")
	local actionTelemetryFieldValue3 = getActionTelemetryFieldValue(p, p2, "collectionId")
	local contentType

	if FFlagLuaAppEnableFlexibleFeatureTileVariants then
		contentType = getActionTelemetryFieldValue(p, p2, "contentType")
	end

	local actionTelemetryFieldValue4 = getActionTelemetryFieldValue(
		p,
		p2,
		"availableMenuItemIds",
		actionTelemetryFieldValue
	)
	local isDirectAction

	if FFlagSduiGameTileDirectAction then
		isDirectAction = findAnalyticsFieldInAncestors("isDirectAction", p2)
	end

	local appPage = p3.appPage or "Unknown"

	local v = {
		universeId = FFlagLuaAppEnableFlexibleFeatureTileVariants and contentType == OmniRecommendationsContentType.AdLink and (actionTelemetryFieldValue2 or "") or actionTelemetryFieldValue2,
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

	v.availableMenuItems = actionTelemetryFieldValue4

	if typeof(isDirectAction) ~= "boolean" then
		isDirectAction = nil
	end

	v.isDirectAction = isDirectAction

	if not FFlagLuaAppEnableFlexibleFeatureTileVariants or typeof(contentType) ~= "string" then
		contentType = nil
	end

	v.contentType = contentType
	gameTileOverflowMenuAction(v, appPage)
end

return SduiGameTileOverflowMenuTelemetryHandler
