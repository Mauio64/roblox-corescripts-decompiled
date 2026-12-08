local module = require("@luauforge/deferred/eFG")
local defaultAnalyticsService = module.Analytics.DefaultAnalyticsService
local analyticsFactory = module.Analytics.AnalyticsFactory

local TelemetryActionList = require("@game/CorePackages/Workspace/Packages/_Workspace/UserRelationshipModals/UserRelationshipModals/Analytics/TelemetryActionList")

return analyticsFactory.setUpAnalyticsFactory({
	eventLists = { Telemetry = TelemetryActionList },
	analyticsImpl = { Telemetry = defaultAnalyticsService.Telemetry }
})
