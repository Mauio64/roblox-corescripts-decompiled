local parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService

local TelemetryActionList = require(script.Parent.TelemetryActionList)

return AnalyticsFactory.setUpAnalyticsFactory({
	eventLists = { Telemetry = TelemetryActionList },
	analyticsImpl = { Telemetry = DefaultAnalyticsService.Telemetry }
})().fireAnalyticsEvent
