local SocialLuaAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/UserRelationshipModals/SocialLuaAnalytics")
local analyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local defaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService

local module2 = require("@luauforge/deferred/eqP")
local module3 = require("@luauforge/deferred/eqS")

return analyticsFactory.setUpAnalyticsFactory({
	eventLists = { EventStream = module2, Telemetry = module3 },
	analyticsImpl = {
		EventStream = defaultAnalyticsService.EventStream,
		Telemetry = defaultAnalyticsService.Telemetry
	}
})
