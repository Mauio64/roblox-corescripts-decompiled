local module = require("@luauforge/deferred/evo")
local defaultAnalyticsService = module.Analytics.DefaultAnalyticsService
local analyticsFactory = module.Analytics.AnalyticsFactory

local TelemetryActionList = require("@game/CorePackages/Workspace/Packages/_Workspace/UserRelationshipModals/UserRelationshipModals/Analytics/TelemetryActionList")

return analyticsFactory.setUpAnalyticsFactory({
	eventLists = { Telemetry = TelemetryActionList },
	analyticsImpl = { Telemetry = defaultAnalyticsService.Telemetry }
})
